CREATE TABLE IF NOT EXISTS `Médico` (
	`id_medico` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(50) NOT NULL,
	`sobrenome` varchar(100) NOT NULL,
	`crm` char(11) NOT NULL,
	`telefone` char(11) NOT NULL,
	`especialidade` varchar(30) NOT NULL,
	PRIMARY KEY (`id_medico`)
);

CREATE TABLE IF NOT EXISTS `Bebê` (
	`id_bebe` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(50) NOT NULL,
	`sobrenome` varchar(100) NOT NULL,
	`data_nascimento` date NOT NULL,
	`peso` decimal(10,0) NOT NULL,
	`altura` longblob NOT NULL,
	`id_mae` int NOT NULL,
	`id_medico` int NOT NULL,
	PRIMARY KEY (`id_bebe`)
);

CREATE TABLE IF NOT EXISTS `1757943482` (

);

CREATE TABLE IF NOT EXISTS `Mãe` (
	`id_mae` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(50) NOT NULL,
	`sobrenome` varchar(100) NOT NULL,
	`endereco` varchar(255) NOT NULL,
	`telefone` char(11) NOT NULL,
	`data_nascimento` longblob NOT NULL,
	PRIMARY KEY (`id_mae`)
);


ALTER TABLE `Bebê` ADD CONSTRAINT `Bebê_fk6` FOREIGN KEY (`id_mae`) REFERENCES `Mãe`(`id_mae`);

ALTER TABLE `Bebê` ADD CONSTRAINT `Bebê_fk7` FOREIGN KEY (`id_medico`) REFERENCES `Médico`(`id_medico`);

