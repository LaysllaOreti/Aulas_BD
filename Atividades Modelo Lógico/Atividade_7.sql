CREATE TABLE IF NOT EXISTS `Cliente` (
	`id_cliente` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(50) NOT NULL,
	`sobrenome` varchar(100) NOT NULL,
	`rg` char(12) NOT NULL,
	`telefone` int NOT NULL,
	`endereco` varchar(255) NOT NULL,
	PRIMARY KEY (`id_cliente`)
);

CREATE TABLE IF NOT EXISTS `Produto` (
	`id_produto` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(100) NOT NULL,
	`tipo` varchar(50) NOT NULL,
	`preco` decimal(10,0) NOT NULL,
	`qnt_estoque` int NOT NULL,
	PRIMARY KEY (`id_produto`)
);

CREATE TABLE IF NOT EXISTS `Compra` (
	`id_compra` int AUTO_INCREMENT NOT NULL UNIQUE,
	`data_compra` date NOT NULL,
	`valor_compra` decimal(10,0) NOT NULL,
	`id_cliente` int NOT NULL,
	`id_produto` int NOT NULL,
	PRIMARY KEY (`id_compra`)
);



ALTER TABLE `Compra` ADD CONSTRAINT `Compra_fk3` FOREIGN KEY (`id_cliente`) REFERENCES `Cliente`(`id_cliente`);

ALTER TABLE `Compra` ADD CONSTRAINT `Compra_fk4` FOREIGN KEY (`id_produto`) REFERENCES `Produto`(`id_produto`);