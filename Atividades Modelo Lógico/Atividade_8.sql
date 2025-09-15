CREATE TABLE IF NOT EXISTS `Professor` (
	`id_professor` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(50) NOT NULL,
	`sobrenome` varchar(100) NOT NULL,
	`especialidade` varchar(100) NOT NULL,
	PRIMARY KEY (`id_professor`)
);

CREATE TABLE IF NOT EXISTS `Sala` (
	`id_sala` int AUTO_INCREMENT NOT NULL UNIQUE,
	`numero_sala` int NOT NULL,
	`capacidade_alunos` int NOT NULL,
	PRIMARY KEY (`id_sala`)
);

CREATE TABLE IF NOT EXISTS `Turma` (
	`id_turma` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(100) NOT NULL,
	`horario` time NOT NULL,
	`id_sala` int NOT NULL,
	PRIMARY KEY (`id_turma`)
);

CREATE TABLE IF NOT EXISTS `Turma_Professor` (
	`id_turma_professor` int AUTO_INCREMENT NOT NULL UNIQUE,
	`id_turma` int NOT NULL,
	`id_professor` int NOT NULL,
	PRIMARY KEY (`id_turma_professor`)
);



ALTER TABLE `Turma` ADD CONSTRAINT `Turma_fk3` FOREIGN KEY (`id_sala`) REFERENCES `Sala`(`id_sala`);
ALTER TABLE `Turma_Professor` ADD CONSTRAINT `Turma_Professor_fk1` FOREIGN KEY (`id_turma`) REFERENCES `Turma`(`id_turma`);

ALTER TABLE `Turma_Professor` ADD CONSTRAINT `Turma_Professor_fk2` FOREIGN KEY (`id_professor`) REFERENCES `Professor`(`id_professor`);