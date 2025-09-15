CREATE TABLE IF NOT EXISTS `Aluno` (
	`id_aluno` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(50) NOT NULL,
	`sobrenome` varchar(100) NOT NULL,
	`cpf` char(11) NOT NULL,
	PRIMARY KEY (`id_aluno`)
);

CREATE TABLE IF NOT EXISTS `Trabalho` (
	`id_trabalho` int AUTO_INCREMENT NOT NULL UNIQUE,
	`descricao` text NOT NULL,
	`data_entrega` date NOT NULL,
	PRIMARY KEY (`id_trabalho`)
);

CREATE TABLE IF NOT EXISTS `Aluno_Trabalho` (
	`id_aluno_trabalho` int AUTO_INCREMENT NOT NULL UNIQUE,
	`id_aluno` int NOT NULL,
	`id_trabalho` int NOT NULL,
	PRIMARY KEY (`id_aluno_trabalho`)
);



ALTER TABLE `Aluno_Trabalho` ADD CONSTRAINT `Aluno_Trabalho_fk1` FOREIGN KEY (`id_aluno`) REFERENCES `Aluno`(`id_aluno`);

ALTER TABLE `Aluno_Trabalho` ADD CONSTRAINT `Aluno_Trabalho_fk2` FOREIGN KEY (`id_trabalho`) REFERENCES `Trabalho`(`id_trabalho`);