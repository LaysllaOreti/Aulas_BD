CREATE TABLE IF NOT EXISTS `Categoria` (
	`id_categoria` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(50) NOT NULL,
	PRIMARY KEY (`id_categoria`)
);

CREATE TABLE IF NOT EXISTS `Produto` (
	`id_produto` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(100) NOT NULL,
	`preco` decimal(10,0) NOT NULL,
	`id_categoria` int NOT NULL,
	PRIMARY KEY (`id_produto`)
);

CREATE TABLE IF NOT EXISTS `Cliente` (
	`id_cliente` int AUTO_INCREMENT NOT NULL UNIQUE,
	`nome` varchar(50) NOT NULL,
	`sobrenome` varchar(100) NOT NULL,
	`endereco` varchar(255) NOT NULL,
	`telefone` char(11) NOT NULL,
	`status` enum NOT NULL,
	`limite_credito` int NOT NULL,
	PRIMARY KEY (`id_cliente`)
);

CREATE TABLE IF NOT EXISTS `Pedido` (
	`id_pedido` int AUTO_INCREMENT NOT NULL UNIQUE,
	`data_pedido` date NOT NULL,
	`id_cliente` int NOT NULL,
	PRIMARY KEY (`id_pedido`)
);

CREATE TABLE IF NOT EXISTS `Pedido_Produto` (
	`id_pedido_produto` int AUTO_INCREMENT NOT NULL UNIQUE,
	`id_pedido` int NOT NULL,
	`id_produto` int NOT NULL,
	`quantidade` int NOT NULL,
	PRIMARY KEY (`id_pedido_produto`)
);


ALTER TABLE `Produto` ADD CONSTRAINT `Produto_fk3` FOREIGN KEY (`id_categoria`) REFERENCES `Categoria`(`id_categoria`);

ALTER TABLE `Pedido` ADD CONSTRAINT `Pedido_fk2` FOREIGN KEY (`id_cliente`) REFERENCES `Cliente`(`id_cliente`);
ALTER TABLE `Pedido_Produto` ADD CONSTRAINT `Pedido_Produto_fk1` FOREIGN KEY (`id_pedido`) REFERENCES `Pedido`(`id_pedido`);

ALTER TABLE `Pedido_Produto` ADD CONSTRAINT `Pedido_Produto_fk2` FOREIGN KEY (`id_produto`) REFERENCES `Produto`(`id_produto`);