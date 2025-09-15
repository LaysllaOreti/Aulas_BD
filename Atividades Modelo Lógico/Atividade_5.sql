CREATE TABLE IF NOT EXISTS `Cliente` (
	`id_cliente` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(50) NOT NULL,
	`email` varchar(100) NOT NULL,
	`telefone` char(11) NOT NULL,
	PRIMARY KEY (`id_cliente`)
);

CREATE TABLE IF NOT EXISTS `Encomenda` (
	`id_encomenda` int AUTO_INCREMENT NOT NULL UNIQUE,
	`data_encomenda` date NOT NULL,
	`valor_compra` decimal(10,0) NOT NULL,
	`id_cliente` int NOT NULL,
	PRIMARY KEY (`id_encomenda`)
);


ALTER TABLE `Encomenda` ADD CONSTRAINT `Encomenda_fk3` FOREIGN KEY (`id_cliente`) REFERENCES `Cliente`(`id_cliente`);