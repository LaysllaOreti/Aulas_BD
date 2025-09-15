CREATE TABLE IF NOT EXISTS `Diretor` (
	`id_diretor` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(50) NOT NULL,
	`sobrenome` varchar(100) NOT NULL,
	`cpf` char(11) NOT NULL,
	PRIMARY KEY (`id_diretor`)
);

CREATE TABLE IF NOT EXISTS `Departamento` (
	`id_departamento` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(50) NOT NULL,
	`id_diretor` int NOT NULL,
	PRIMARY KEY (`id_departamento`)
);


ALTER TABLE `Departamento` ADD CONSTRAINT `Departamento_fk2` FOREIGN KEY (`id_diretor`) REFERENCES `Diretor`(`id_diretor`);