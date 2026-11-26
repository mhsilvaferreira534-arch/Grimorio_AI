require('dotenv').config();
const express = require('express');
const exphbs = require('express-handlebars');
const mysql = require('mysql2');
const path = require('path');
const session = require('express-session');
const bcrypt = require('bcryptjs');
const app = express();

app.use(express.urlencoded({ extended: true }));
app.use(express.json());
app.use(session({
    secret: process.env.SESSION_SECRET || 'chave-padrao-local',
    resave: false,
    saveUninitialized: false
}));

app.use((req, res, next) => {
    res.locals.usuario = req.session.usuario || null;
    next();
});
app.engine('handlebars', exphbs.engine({
    helpers: {
        igual: (a, b) => a == b,
        corStatus: (status) => {
            if (status === 'Lido') return 'bg-success';
            if (status === 'Lendo') return 'bg-warning text-dark';
            return 'bg-secondary';
        },
        estrelas: (nota) => {
            const n = Number(nota) || 0;
            if (n === 0) return 'Sem nota';
            return '★'.repeat(n) + '☆'.repeat(5 - n);
        },
        formatarData: (data) => {
            if (!data) return '';
            return new Date(data).toLocaleString('pt-BR');
        },
        corAcao: (acao) => {
            if (acao === 'LOGIN') return 'bg-primary';
            if (acao === 'LOGOUT') return 'bg-secondary';
            if (acao === 'CADASTRO_LIVRO' || acao === 'CADASTRO_USUARIO') return 'bg-success';
            if (acao === 'EDICAO_LIVRO') return 'bg-warning text-dark';
            if (acao === 'EXCLUSAO_LIVRO') return 'bg-danger';
            return 'bg-info text-dark';
        }
    }
}));

app.set('view engine', 'handlebars');
app.set('views', path.join(__dirname, 'views'));
app.use(express.static('public'));

function verificarLogin(req, res, next) {
    if (!req.session.usuario) {
        return res.redirect('/login');
    }
    next();
}

function verificarAdmin(req, res, next) {
    if (!req.session.usuario || req.session.usuario.tipo !== 'admin') {
        return res.status(403).send('Acesso negado. Apenas administradores podem ver esta página.');
    }
    next();
}

function registrarLog(usuario, acao, detalhes) {
    const sql = "INSERT INTO logs (usuario_id, usuario_nome, acao, detalhes) VALUES (?, ?, ?, ?)";
    const usuarioId = usuario ? usuario.id : null;
    const usuarioNome = usuario ? usuario.nome : 'Visitante';

    conn.query(sql, [usuarioId, usuarioNome, acao, detalhes], function (err) {
        if (err) console.log("Erro ao gravar log:", err);
    });
}

async function chamarGroq(prompt, systemPrompt = "Você é um especialista em literatura fiel às obras. Responda sempre em português do Brasil em texto simples, sem asteriscos ou Markdown. Nunca invente personagens, acontecimentos ou finais: se não conhecer o enredo real do livro com segurança, avise claramente.") {
    const API_KEY_GROQ = process.env.GROQ_API_KEY;
    const url = "https://api.groq.com/openai/v1/chat/completions";

    const resposta = await fetch(url, {
        method: "POST",
        headers: {
            "Content-Type": "application/json",
            "Authorization": `Bearer ${API_KEY_GROQ}`
        },
        body: JSON.stringify({
            model: "openai/gpt-oss-120b",
            messages: [
                { role: "system", content: systemPrompt },
                { role: "user", content: prompt }
            ],
            temperature: 0.3
        })
    });

    const dados = await resposta.json();
    if (!resposta.ok) {
        throw new Error(dados.error?.message || "Erro na API do Groq");
    }

    return dados.choices[0].message.content;
}

app.get('/cadastro', (req, res) => {
    res.render('layouts/cadastro');
});

app.post('/cadastro', async (req, res) => {
    const { nome, email, senha } = req.body;

    try {
        const senhaCriptografada = await bcrypt.hash(senha, 10);
        const sql = "INSERT INTO usuarios (nome, email, senha) VALUES (?, ?, ?)";

        conn.query(sql, [nome, email, senhaCriptografada], function (err, result) {
            if (err) {
                if (err.code === 'ER_DUP_ENTRY') {
                    return res.render('layouts/cadastro', { erro: 'Este e-mail já está cadastrado.' });
                }
                console.log("Erro ao cadastrar usuário:", err);
                return res.render('layouts/cadastro', { erro: 'Erro ao criar conta. Tente novamente.' });
            }

            registrarLog({ id: result.insertId, nome }, 'CADASTRO_USUARIO', `Nova conta criada (${email})`);
            res.redirect('/login');
        });
    } catch (error) {
        console.log("Erro ao criptografar senha:", error);
        res.render('layouts/cadastro', { erro: 'Erro interno no servidor.' });
    }
});

app.get('/login', (req, res) => {
    res.render('layouts/login');
});

app.post('/login', (req, res) => {
    const { email, senha } = req.body;
    const sql = "SELECT * FROM usuarios WHERE email = ?";

    conn.query(sql, [email], async function (err, data) {
        if (err || data.length === 0) {
            return res.render('layouts/login', { erro: 'E-mail ou senha inválidos.' });
        }

        const usuario = data[0];
        const senhaCorreta = await bcrypt.compare(senha, usuario.senha);

        if (!senhaCorreta) {
            return res.render('layouts/login', { erro: 'E-mail ou senha inválidos.' });
        }

        req.session.usuario = {
            id: usuario.id,
            nome: usuario.nome,
            email: usuario.email,
            tipo: usuario.tipo
        };

        registrarLog(req.session.usuario, 'LOGIN', 'Usuário entrou no sistema');
        res.redirect('/');
    });
});

app.get('/logout', (req, res) => {
    if (req.session.usuario) {
        registrarLog(req.session.usuario, 'LOGOUT', 'Usuário saiu do sistema');
    }

    req.session.destroy(() => {
        res.redirect('/login');
    });
});
app.get('/', verificarLogin, (req, res) => {
    res.render('layouts/home');
});
app.post('/livros/insert', verificarLogin, async (req, res) => {
    const { titulo, autor, capa_url } = req.body;
    let resumo = "Resumo indisponível no momento.";

    const prompt = `Escreva uma sinopse curta e original de 2 parágrafos sobre o livro "${titulo}", de ${autor}, em texto simples sem usar asteriscos ou formatação Markdown.`;
    const API_KEY_GROQ = process.env.GROQ_API_KEY;

    try {
        const url = "https://api.groq.com/openai/v1/chat/completions";
        const resposta = await fetch(url, {
            method: "POST",
            headers: {
                "Content-Type": "application/json",
                "Authorization": `Bearer ${API_KEY_GROQ}`
            },
            body: JSON.stringify({
                model: "openai/gpt-oss-120b",
                messages: [
                    { role: "system", content: "Você é um assistente especialista em resumos de literatura. Responda sempre em português do Brasil." },
                    { role: "user", content: prompt }
                ],
                temperature: 0.3
            })
        });

        const dados = await resposta.json();
        if (resposta.ok) {
            resumo = dados.choices[0].message.content;
            console.log("Resumo gerado com sucesso usando a Groq!");
        } else {
            console.log("Erro da API da Groq:", dados.error?.message || dados);
        }
    } catch (error) {
        console.log("Erro de conexão com o Groq:", error);
    }
    const sql = `INSERT INTO livros (titulo, autor, resumo, capa_url) VALUES (?, ?, ?, ?)`;
    conn.query(sql, [titulo, autor, resumo, capa_url || ''], function (err) {
        if (err) console.log("Erro ao salvar no banco:", err);
        else {
            registrarLog(req.session.usuario, 'CADASTRO_LIVRO', `Adicionou o livro "${titulo}"`);
        }
        res.redirect('/livros');
    });
});

app.get('/livros', verificarLogin, (req, res) => {
    const sql = "SELECT * FROM livros";
    conn.query(sql, function (err, data) {
        if (err) console.log("Erro ao buscar livros:", err);
        res.render('layouts/teste', { livros: data });
    });
});

app.post('/livros/delete', verificarLogin, (req, res) => {
    const id = req.body.id;
    const sql = "DELETE FROM livros WHERE id = ?";
    conn.query(sql, [id], function (err) {
        if (err) console.log("Erro ao excluir livro:", err);
        else {
            registrarLog(req.session.usuario, 'EXCLUSAO_LIVRO', `Removeu o livro de ID ${id}`);
        }
        res.redirect('/livros');
    });
});

app.get('/livros/edit/:id', verificarLogin, (req, res) => {
    const id = req.params.id;
    const sql = "SELECT * FROM livros WHERE id = ?";
    conn.query(sql, [id], function (err, data) {
        if (err) {
            console.log("Erro ao buscar livro para edição:", err);
            return res.redirect('/livros');
        }
        const livro = data[0];
        res.render('layouts/edit', { livro });
    });
});

app.post('/livros/update', verificarLogin, (req, res) => {
    const { id, titulo, autor, capa_url, resumo, status, nota } = req.body;
    const sql = "UPDATE livros SET titulo = ?, autor = ?, capa_url = ?, resumo = ?, status = ?, nota = ? WHERE id = ?";
    conn.query(sql, [titulo, autor, capa_url || '', resumo, status, nota, id], function (err) {
        if (err) console.log("Erro ao atualizar livro:", err);
        else {
            registrarLog(req.session.usuario, 'EDICAO_LIVRO', `Editou "${titulo}" (Status: ${status}, Nota: ${nota})`);
        }
        res.redirect('/livros');
    });
});

app.get('/admin/logs', verificarLogin, verificarAdmin, (req, res) => {
    const sql = "SELECT * FROM logs ORDER BY data_hora DESC";
    conn.query(sql, function (err, data) {
        if (err) console.log("Erro ao buscar logs:", err);
        res.render('layouts/admin_logs', { logs: data });
    });
});

app.post('/ia/recomendar', verificarLogin, (req, res) => {
    const sql = "SELECT titulo, autor, status, nota FROM livros";
    conn.query(sql, async function (err, livros) {
        if (err) {
            console.log("Erro para buscar livros para recomendações:", err);
            return res.status(500).json({ erro: "Erro ao consultar sua biblioteca." });
        }

        if (!livros || livros.length === 0) {
            return res.status(400).json({ erro: "Adicione pelo menos um livro na biblioteca antes de pedir recomendações." });
        }

        const favoritos = livros.filter(l => Number(l.nota) >= 4 || l.status === 'Lido');
        const base = favoritos.length > 0 ? favoritos : livros;

        const listaBase = base.map(l => `"${l.titulo}" de ${l.autor} (Status: ${l.status}, Nota: ${l.nota || 'sem nota'})`).join('; ');
        const jaNaEstante = livros.map(l => l.titulo).join(', ');

        const prompt = `Com base nestes livros da minha estante: ${listaBase}. Recomende exatamente 3 livros diferentes que eu ainda não tenho (NÃO repita nenhum destes: ${jaNaEstante}). Para cada sugestão, informe Título, Autor e um motivo curto de 2 frases explicando por que combina com o meu gosto. Responda em texto simples sem asteriscos ou Markdown.`;

        try {
            const resposta = await chamarGroq(prompt);
            registrarLog(req.session.usuario, 'IA_RECOMENDACAO', 'Solicitou recomendações de leitura pela IA');
            res.json({ resposta });
        } catch (error) {
            console.log("Erro na recomendação IA:", error);
            res.status(500).json({ erro: "Não foi possível gerar recomendações agora." });
        }
    });
});

app.post('/ia/spoilers', verificarLogin, async (req, res) => {
    const { titulo, autor } = req.body;
    const prompt = `Faça uma análise detalhada COM SPOILERS do livro "${titulo}", de ${autor}, contando os principais acontecimentos, reviravoltas e o final da história em 3 parágrafos. Use texto simples, sem asteriscos ou Markdown.`;

    try {
        const resposta = await chamarGroq(prompt);
        registrarLog(req.session.usuario, 'IA_SPOILERS', `Gerou versão com spoilers de "${titulo}"`.slice(0, 250));
        res.json({ resposta });
    } catch (error) {
        console.log("Erro nos spoilers IA:", error);
        res.status(500).json({ erro: "Não foi possível gerar o resumo com spoilers." });
    }
});

app.post('/ia/perguntar', verificarLogin, async (req, res) => {
    const { titulo, autor, pergunta } = req.body;

    if (!pergunta || !pergunta.trim()) {
        return res.status(400).json({ erro: "Digite uma pergunta antes de enviar." });
    }

    const prompt = `Sobre o livro "${titulo}", de ${autor}, responda de forma clara e direta à seguinte pergunta do leitor: "${pergunta}". Evite spoilers do final, a menos que a pergunta peça explicitamente. Use texto simples sem asteriscos ou Markdown.`;

    try {
        const resposta = await chamarGroq(prompt);
        registrarLog(req.session.usuario, 'IA_PERGUNTA', `Perguntou à IA sobre "${titulo}"`.slice(0, 250));
        res.json({ resposta });
    } catch (error) {
        console.log("Erro na pergunta IA:", error);
        res.status(500).json({ erro: "Não foi possível responder sua pergunta agora." });
    }
});

app.post('/ia/novo-resumo', verificarLogin, async (req, res) => {
    const { titulo, autor } = req.body;
    const prompt = `Escreva uma nova sinopse original e diferente de 2 parágrafos sobre o livro "${titulo}", de ${autor}, focando na atmosfera e no conflito central sem dar spoilers do final. Use texto simples sem asteriscos ou Markdown.`;

    try {
        const resposta = await chamarGroq(prompt);
        registrarLog(req.session.usuario, 'IA_NOVO_RESUMO', `Gerou um novo resumo para "${titulo}"`.slice(0, 250));
        res.json({ resposta });
    } catch (error) {
        console.log("Erro ao gerar novo resumo IA:", error);
        res.status(500).json({ erro: "Não foi possível gerar um novo resumo agora." });
    }
});

const conn = mysql.createPool({
    host: 'localhost',
    user: 'root',
    password: '',
    database: 'teste34',
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0
});

conn.getConnection(function (err, connection) {
    if (err) {
        console.log("Erro de base de dados:", err);
    } else {
        console.log('Conectado ao MySQL de forma estável!');
        connection.release();
        app.listen(3000, () => console.log('Servidor rodando em http://localhost:3000'));
    }
});