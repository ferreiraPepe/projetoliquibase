-- liquibase formatted sql

-- changeset pepe:1
ALTER TABLE cliente
ADD CONSTRAINT pk_cliente
PRIMARY KEY (id);

-- changeset pepe:2 
ALTER TABLE pedido 
ADD CONSTRAINT pk_pedido
PRIMARY KEY (numero);

ALTER TABLE pedido
ADD CONSTRAINT fk_pedido_cliente
FOREIGN KEY (id_cliente) REFERENCES cliente (id);