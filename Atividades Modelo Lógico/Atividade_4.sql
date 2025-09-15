CREATE TABLE IF NOT EXISTS `Jogador` (
	`id_jogador` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(50) NOT NULL,
	`sobrenome` varchar(100) NOT NULL,
	`id_equipe` int NOT NULL,
	PRIMARY KEY (`id_jogador`)
);

CREATE TABLE IF NOT EXISTS `Equipe` (
	`id_equipe` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome_equipe` varbinary(50) NOT NULL,
	`qnt_jogadores` int NOT NULL,
	PRIMARY KEY (`id_equipe`)
);

ALTER TABLE `Jogador` ADD CONSTRAINT `Jogador_fk3` FOREIGN KEY (`id_equipe`) REFERENCES `Equipe`(`id_equipe`);
