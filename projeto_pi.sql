-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 10/11/2026 às 14:04
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `projeto_pi`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `comentarios_perguntas`
--

CREATE TABLE `comentarios_perguntas` (
  `id` int(11) NOT NULL,
  `usuario` int(11) NOT NULL,
  `texto` text NOT NULL,
  `pergunta_pai` int(11) NOT NULL,
  `data_criacao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `comentarios_perguntas`
--

INSERT INTO `comentarios_perguntas` (`id`, `usuario`, `texto`, `pergunta_pai`, `data_criacao`) VALUES
(24, 20, 'olá', 1, '2026-10-20 08:12:58');

-- --------------------------------------------------------

--
-- Estrutura para tabela `comentarios_usuarios`
--

CREATE TABLE `comentarios_usuarios` (
  `id` int(11) NOT NULL,
  `usuario` int(11) NOT NULL,
  `texto` text NOT NULL,
  `comentario_pai` int(11) DEFAULT NULL,
  `data_criacao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `perguntas`
--

CREATE TABLE `perguntas` (
  `id_pergunta` int(11) NOT NULL,
  `texto_pergunta` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `perguntas`
--

INSERT INTO `perguntas` (`id_pergunta`, `texto_pergunta`) VALUES
(1, 'Você já presenciou alguma situação que considera trabalho infantil? Como foi?'),
(4, 'Por que algumas pessoas defendem que trabalhar desde cedo ensina responsabilidade, enquanto outras consideram isso prejudicial?'),
(5, 'De que forma a população pode contribuir para a proteção de crianças e adolescentes?');

-- --------------------------------------------------------

--
-- Estrutura para tabela `relatos`
--

CREATE TABLE `relatos` (
  `id_relato` int(11) NOT NULL,
  `texto_relato` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `relatos`
--

INSERT INTO `relatos` (`id_relato`, `texto_relato`) VALUES
(1, ''),
(2, '');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id_user` int(11) NOT NULL,
  `nome_user` varchar(225) NOT NULL,
  `email` varchar(225) NOT NULL,
  `senha` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id_user`, `nome_user`, `email`, `senha`) VALUES
(20, 'dudaordahy', 'dudasciortino@gmail.com', 'Duda'),
(21, 'Maria Helena Cafarate Larroza', 'malenaa2905@gmail.com', '#AMOPIZZAXDa29');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `comentarios_perguntas`
--
ALTER TABLE `comentarios_perguntas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pergunta_pai` (`pergunta_pai`),
  ADD KEY `usuario` (`usuario`);

--
-- Índices de tabela `comentarios_usuarios`
--
ALTER TABLE `comentarios_usuarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comentario_pai` (`comentario_pai`),
  ADD KEY `usuario` (`usuario`);

--
-- Índices de tabela `perguntas`
--
ALTER TABLE `perguntas`
  ADD PRIMARY KEY (`id_pergunta`);

--
-- Índices de tabela `relatos`
--
ALTER TABLE `relatos`
  ADD PRIMARY KEY (`id_relato`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `comentarios_perguntas`
--
ALTER TABLE `comentarios_perguntas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de tabela `comentarios_usuarios`
--
ALTER TABLE `comentarios_usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `perguntas`
--
ALTER TABLE `perguntas`
  MODIFY `id_pergunta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `relatos`
--
ALTER TABLE `relatos`
  MODIFY `id_relato` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `comentarios_perguntas`
--
ALTER TABLE `comentarios_perguntas`
  ADD CONSTRAINT `comentarios_perguntas_ibfk_2` FOREIGN KEY (`usuario`) REFERENCES `usuarios` (`id_user`),
  ADD CONSTRAINT `fk_resposta_pergunta` FOREIGN KEY (`pergunta_pai`) REFERENCES `perguntas` (`id_pergunta`);

--
-- Restrições para tabelas `comentarios_usuarios`
--
ALTER TABLE `comentarios_usuarios`
  ADD CONSTRAINT `comentarios_usuarios_ibfk_1` FOREIGN KEY (`comentario_pai`) REFERENCES `comentarios_usuarios` (`id`),
  ADD CONSTRAINT `comentarios_usuarios_ibfk_2` FOREIGN KEY (`usuario`) REFERENCES `usuarios` (`id_user`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
