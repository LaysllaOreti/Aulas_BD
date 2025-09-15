CREATE TABLE IF NOT EXISTS `Autor` (
	`id_autor` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(50) NOT NULL,
	`sobrenome` varchar(100) NOT NULL,
	`foto` blob NOT NULL,
	`biografia` text NOT NULL,
	PRIMARY KEY (`id_autor`)
);

CREATE TABLE IF NOT EXISTS `Livro` (
	`id_livro` int AUTO_INCREMENT NOT NULL UNIQUE,
	`titulo` varchar(50) NOT NULL,
	`qnt_pagina` int NOT NULL,
	`descricao` text NOT NULL,
	`isbn` char(13) NOT NULL,
	`data_publicacao` date NOT NULL,
	PRIMARY KEY (`id_livro`)
);

CREATE TABLE IF NOT EXISTS `Autor_Livro` (
	`id_autor_livro` int AUTO_INCREMENT NOT NULL UNIQUE,
	`id_autor` int NOT NULL,
	`id_livro` int NOT NULL,
	PRIMARY KEY (`id_autor_livro`)
);



ALTER TABLE `Autor_Livro` ADD CONSTRAINT `Autor_Livro_fk1` FOREIGN KEY (`id_autor`) REFERENCES `Autor`(`id_autor`);

ALTER TABLE `Autor_Livro` ADD CONSTRAINT `Autor_Livro_fk2` FOREIGN KEY (`id_livro`) REFERENCES `Livro`(`id_livro`);