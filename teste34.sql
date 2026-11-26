-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 26/11/2026 às 05:29
-- Versão do servidor: 10.11.16-MariaDB
-- Versão do PHP: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `teste34`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `livros`
--

CREATE TABLE `livros` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `autor` varchar(255) DEFAULT NULL,
  `resumo` text DEFAULT NULL,
  `capa_url` varchar(500) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Quero Ler',
  `nota` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `livros`
--

INSERT INTO `livros` (`id`, `titulo`, `autor`, `resumo`, `capa_url`, `status`, `nota`) VALUES
(13, 'Vidas secas - Edição Oficial', 'Graciliano Ramos', '*Vidas Secas*, obra-prima de Graciliano Ramos, retrata a trajetória árdua e cíclica de uma família de retirantes no sertão nordestino. Composta pelo vaqueiro Fabiano, sua esposa Sinhá Vitória, os dois filhos pequenos e a leal cachorra Baleia, a família vaga castigada pela estiagem até encontrar abrigo temporário em uma fazenda abandonada. A narrativa expõe a miséria extrema e a desumanização das personagens, cuja comunicação precária e quase rudimentar reflete a brutalidade do meio em que vivem e a constante luta pela sobrevivência física e existencial.\r\n\r\nAo longo de capítulos episódicos, o romance evidencia não apenas a opressão climática, mas também a exploração social sofrida por Fabiano nas mãos do patrão e dos abusos do poder policial. O ponto alto da sensibilidade da obra culmina no trágico sacrifício da cachorra Baleia, figura dotada de intensa humanidade. Quando uma nova seca se abate sobre a terra, a família é forçada a reiniciar a fuga pelo sertão, fechando o ciclo da miséria e caminhando rumo ao desconhecido, movida apenas pela frágil esperança de um futuro mais digno na cidade.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_5CWnkPZyWYrfwaKLEXRKKSm2vJRZYyvXsAP5mKs0vg&s=10', 'Quero Ler', 0),
(28, 'O Senhor dos Anéis', 'J.R.R. Tolkien', '**Resumo de “O Senhor dos Anéis” (J.R.R. Tolkien)**  \r\n\r\nEm um mundo fictício chamado Terra‑Média, o hobbit Frodo Bolseiro recebe de seu tio, Bilbo, um anel mágico que, quando usado, concede invisibilidade. No entanto, o anel é na verdade o Um Anel, criado pelo Senhor das Trevas Sauron para dominar toda a Terra‑Média. Frodo, junto com a Irmandade — um grupo diverso de hobbits, elfos, anões, humanos e um mago — parte em uma jornada épica para destruir o anel, jogando-o nas chamas da Montanha da Perdição onde foi forjado. Ao longo do caminho, eles enfrentam traições, batalhas, e a crescente influência corruptora do anel.\r\n\r\nA obra explora temas de amizade, coragem, sacrifício e a luta entre o bem e o mal. A Irmandade se fragmenta, mas os heróis restantes continuam sua missão, culminando em um confronto final em Minas Tirith e na Montanha da Perdição. Frodo, embora consiga destruir o anel, sofre profundamente com as cicatrizes emocionais da missão. O fim da saga mostra a queda de Sauron, a libertação da Terra‑Média e o retorno de Frodo e seus amigos à vida pacífica, mas marcado por memórias que jamais desaparecerão.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQSEDEwiGpOpEfwj4jCt9aIdcYiWjhUEwLXcD2vmxZCZg&s=10', 'Lido', 5),
(29, 'Kindred', 'Octavia Butler', '**Kindred**, de Octavia E. G. Butler, narra a história de Dana, uma jovem afro‑descendente de Baltimore que, ao ser inesperadamente puxada para o passado, se vê repetidamente transportada para a época da escravidão nos Estados Unidos. Cada viagem a uma fazenda em Maryland a obriga a confrontar a brutal realidade da opressão racial, enquanto tenta salvar seu tio, Rufus, e, em seguida, seu próprio pai, que era seu antepassado. O livro explora de forma intensa a dinâmica de poder, a complexidade das relações familiares e a luta pela sobrevivência em meio a circunstâncias que desafiam a identidade e a moralidade.\n\nAo longo da narrativa, Dana percebe que cada retorno ao passado não é apenas uma fuga de sua vida moderna, mas um mecanismo de sobrevivência que a força a confrontar suas próprias raízes e a história de seu povo. O enredo mistura elementos de ficção científica, como a viagem no tempo, com uma crítica social aguda, revelando como o passado molda o presente. Butler usa a trama para questionar a percepção de liberdade, a persistência do racismo e a necessidade de reconhecer as cicatrizes históricas que ainda permeiam a sociedade contemporânea.', '', 'Quero Ler', 0),
(32, 'O Último Desejo', 'Andrzej Sapkowski', '**O Último Desejo** reúne uma série de contos que introduzem o mundo de Andrzej Sapkowski e o próprio Geralt de Rívia, o bruxo mais temido de todos os tempos. Cada história apresenta um novo desafio: de bruxas sedutoras a criaturas sobrenaturais, passando por dilemas éticos que colocam em xeque as convenções do bem e do mal. O tom sombrio e a narrativa ágil revelam a complexidade da vida de Geralt, que, apesar de sua habilidade de matar, luta constantemente com a própria humanidade.\n\nO livro destaca a tensão entre destino e livre-arbítrio, mostrando que as escolhas de Geralt têm consequências que reverberam em todo o continente. Através de personagens memoráveis e de uma atmosfera rica em mitologia polonesa, Sapkowski cria uma base sólida para a saga que viria a se tornar um fenômeno mundial, explorando temas como preconceito, poder e a natureza ambígua do heroísmo.', 'https://books.google.com/books/content?id=nOEHU-Y_UHsC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api', 'Quero Ler', 0),
(33, 'O Senhor dos Anéis: A Sociedade do Anel', 'J.R.R. Tolkien', '**Resumo de “O Senhor dos Anéis: A Sociedade do Anel” (J.R.R. Tolkien)**  \r\n\r\nO livro inicia com a descoberta de um anel único, forjado pelo Senhor das Trevas, Sauron, e seu poder de controlar os outros anéis de poder. Quando o hobbit Frodo Bolseiro recebe o anel de seu tio Bilbo, ele percebe que o objeto é perigoso e deve ser destruído. Junto com a Sociedade, composta por hobbits, um mago, um anão, um elfo, um humano e o próprio Frodo, a jornada começa em Rohan, atravessa os Mistérios de Minas Tirith e culmina em um confronto decisivo em Osgiliath.  \r\n\r\nAo longo do caminho, a Sociedade enfrenta traições, batalhas épicas e tentações que testam sua coragem e lealdade. A narrativa combina aventura, mitologia e temas de amizade e sacrifício, estabelecendo o tom épico e a profundidade emocional que caracterizam a trilogia. O final de “A Sociedade do Anel” deixa a jornada em aberto, preparando o leitor para os eventos subsequentes em “As Duas Torres” e “O Retorno do Rei”.', 'https://books.google.com/books/content?id=R7KuDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api', 'Lido', 5),
(37, 'O Hobbit', 'J.R.R. Tolkien', 'Bilbo Baggins, um hobbit pacato e amante da tranquilidade, é arrastado para uma aventura inesperada quando o mago Gandalf e treze anões chegam à sua porta. Eles o convencem a se juntar a um grupo de aventureiros em busca de um tesouro perdido, guardado pelo dragão Smaug. Ao longo de sua jornada, Bilbo enfrenta desafios que testam sua coragem e astúcia, descobrindo que dentro dele há mais força e sagacidade do que ele jamais imaginou.\n\nÀ medida que atravessa florestas sombrias, cavernas misteriosas e encontros com seres fantásticos, Bilbo aprende a valorizar a amizade, a coragem e a importância de cada pequeno ato de bondade. O encontro final com Smaug e a batalha que se segue mostram que, mesmo o mais inesperado dos heróis pode mudar o rumo de um mundo inteiro, provando que o coração valente e a mente aberta são as maiores armas contra a escuridão.', 'https://books.google.com/books/content?id=2LeZDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api', 'Quero Ler', 0),
(38, 'O nome do vento', 'Patrick Rothfuss', 'Kvothe, um jovem de talento extraordinário, narra a sua própria história desde as primeiras lições de música e magia até a vida como um lendário bardo. O romance segue sua trajetória na Academia, onde ele aprende a arte da \"Nomes\" e enfrenta rivalidades e segredos que o forçam a usar sua inteligência e habilidades para sobreviver. Em cada página, o leitor acompanha a busca por respostas sobre a misteriosa morte de seus pais e a verdadeira natureza do poder que ele carrega.\n\nÀ medida que a narrativa avança, Kvothe se torna uma figura icônica, cantando histórias que ecoam em tavernas e fortalezas. O livro explora temas de memória, identidade e a busca pelo conhecimento, enquanto o protagonista lida com as consequências de seus atos e a dor de perder o que ama. A escrita de Patrick Rothfuss mistura fantasia épica com uma prosa lírica que faz o leitor se perder nas notas de cada canto e no som de cada palavra, revelando a complexidade de um mundo onde a história pode ser tanto um tesouro quanto um fardo.', 'https://books.google.com/books/content?id=7-9zwIWkAlEC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api', 'Quero Ler', 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `logs`
--

CREATE TABLE `logs` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `usuario_nome` varchar(100) NOT NULL,
  `acao` varchar(50) NOT NULL,
  `detalhes` varchar(255) NOT NULL,
  `data_hora` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `logs`
--

INSERT INTO `logs` (`id`, `usuario_id`, `usuario_nome`, `acao`, `detalhes`, `data_hora`) VALUES
(1, 1, 'Matheus O Fera', 'CADASTRO_USUARIO', 'Nova conta criada (mhsilvaferreira534@gmail.com)', '2026-11-25 02:50:47'),
(2, 1, 'Matheus O Fera', 'LOGIN', 'Usuário entrou no sistema', '2026-11-25 02:50:55'),
(3, 1, 'Matheus O Fera', 'LOGIN', 'Usuário entrou no sistema', '2026-11-25 02:55:36'),
(4, 1, 'Matheus O Fera', 'LOGIN', 'Usuário entrou no sistema', '2026-11-25 02:57:05'),
(5, 1, 'Matheus O Fera', 'LOGOUT', 'Usuário saiu do sistema', '2026-11-25 03:01:06'),
(6, 1, 'Matheus O Fera', 'LOGIN', 'Usuário entrou no sistema', '2026-11-25 03:01:13'),
(7, 1, 'Matheus O Fera', 'LOGIN', 'Usuário entrou no sistema', '2026-11-25 03:14:17'),
(8, 1, 'Matheus O Fera', 'EDICAO_LIVRO', 'Editou \"O Senhor dos Anéis\" (Status: Quero Ler, Nota: 5)', '2026-11-25 03:14:47'),
(9, 1, 'Matheus O Fera', 'EDICAO_LIVRO', 'Editou \"O Senhor dos Anéis\" (Status: Lido, Nota: 5)', '2026-11-25 03:14:54'),
(10, 1, 'Matheus O Fera', 'EXCLUSAO_LIVRO', 'Removeu o livro de ID 30', '2026-11-25 03:15:20'),
(11, 1, 'Matheus O Fera', 'LOGIN', 'Usuário entrou no sistema', '2026-11-25 19:58:08'),
(12, 1, 'Matheus O Fera', 'LOGOUT', 'Usuário saiu do sistema', '2026-11-25 20:00:33'),
(13, 1, 'Matheus O Fera', 'LOGIN', 'Usuário entrou no sistema', '2026-11-26 01:26:00'),
(14, 1, 'Matheus O Fera', 'CADASTRO_LIVRO', 'Adicionou o livro \"O nome do vento\"', '2026-11-26 01:26:31'),
(15, 1, 'Matheus O Fera', 'LOGIN', 'Usuário entrou no sistema', '2026-11-26 02:25:08'),
(16, 1, 'Matheus O Fera', 'LOGIN', 'Usuário entrou no sistema', '2026-11-26 02:50:30'),
(17, 1, 'Matheus O Fera', 'LOGIN', 'Usuário entrou no sistema', '2026-11-26 02:58:04'),
(18, 1, 'Matheus O Fera', 'IA_SPOILERS', 'Gerou versão com spoilers de \"O Hobbit\"', '2026-11-26 02:58:13'),
(19, 1, 'Matheus O Fera', 'LOGIN', 'Usuário entrou no sistema', '2026-11-26 03:12:05'),
(20, 1, 'Matheus O Fera', 'LOGIN', 'Usuário entrou no sistema', '2026-11-26 03:22:26'),
(21, 1, 'Matheus O Fera', 'IA_SPOILERS', 'Gerou versão com spoilers de \"O Hobbit\"', '2026-11-26 03:22:34'),
(22, 1, 'Matheus O Fera', 'IA_PERGUNTA', 'Perguntou à IA sobre \"O Hobbit\"', '2026-11-26 03:26:30'),
(23, 1, 'Matheus O Fera', 'IA_RECOMENDACAO', 'Solicitou recomendações de leitura pela IA', '2026-11-26 03:44:57');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `tipo` varchar(20) NOT NULL DEFAULT 'usuario'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `senha`, `tipo`) VALUES
(1, 'Matheus O Fera', 'mhsilvaferreira534@gmail.com', '$2b$10$JGMfLLgp4iOQbv1co8JTP.xLmvALsZiT7Fl83ZkBqlTVxxGjzIr/u', 'admin');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `livros`
--
ALTER TABLE `livros`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `livros`
--
ALTER TABLE `livros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT de tabela `logs`
--
ALTER TABLE `logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
