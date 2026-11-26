# Grimório AI

Aplicação web de biblioteca pessoal com busca de livros na internet e assistente literário integrado por inteligência artificial (**Cronista**).

## Funcionalidades

- Cadastro e login de usuários com senha criptografada (`bcryptjs`) e controle de sessão (`express-session`)
- Busca de livros pela Google Books API com capa, título e autor
- Geração automática de resumos pelo **Cronista** ao salvar um livro na estante
- Biblioteca com filtro por título/autor, status de leitura (`Quero Ler`, `Lendo`, `Lido`) e avaliação por estrelas
- Ferramentas interativas do **Cronista** (API da Groq)
  - Recomendação de próximas leituras com base nos livros salvos
  - Análise detalhada com spoilers
  - Perguntas livres sobre cada livro
  - Geração de novo resumo na tela de edição
- Alternância entre modo claro e modo escuro salva no navegador (`localStorage`)
- Painel administrativo com registro de logs das ações do sistema e chamadas à IA

## Tecnologias utilizadas

- **Backend:** Node.js, Express, Express-Handlebars, Express-Session, bcryptjs, dotenv
- **Banco de Dados:** MySQL (`mysql2`)
- **Frontend:** HTML, CSS, JavaScript, Bootstrap 5
- **APIs:** Google Books API e Groq API

## Como rodar o projeto

### 1. Configurar o banco de dados (XAMPP / MySQL)
1. Inicie os serviços **Apache** e **MySQL** no XAMPP.
2. Abra o **phpMyAdmin** e crie um banco de dados chamado `teste34`.
3. Importe o arquivo `teste34.sql` localizado na raiz do projeto.

### 2. Instalar as dependências
Abra o **Prompt de Comando (CMD)** na pasta do projeto e execute:

```cmd
npm install
```

### 3. Configurar as variáveis de ambiente (para ativar o Cronista)
Crie um arquivo chamado `.env` na raiz do projeto seguindo o modelo de `.env.example`:

```env
GROQ_API_KEY=cole_a_chave_groq_aqui
SESSION_SECRET=qualquer_frase_secreta_aqui
```

### 4. Iniciar o servidor
Ainda no **CMD**, execute:

```cmd
npm start
```

Depois, acesse no navegador: `http://localhost:3000`

## Acesso ao Painel Admin

Novos cadastros entram automaticamente com `tipo = 'usuario'`. Para testar o painel de logs, altere o campo `tipo` do usuário para `admin` na tabela `usuarios` do banco `teste34` e faça login novamente.