CREATE SCHEMA IF NOT EXISTS ecommerce;
USE ecommerce;

-- Tabela cliente
CREATE TABLE IF NOT EXISTS cliente (
    id INT PRIMARY KEY,
    nome VARCHAR(50),
    email VARCHAR(50),
    salario DECIMAL(10,2) DEFAULT 0
);

-- Tabela para backup de clientes deletados
CREATE TABLE IF NOT EXISTS deleted_users (
    id INT,
    nome VARCHAR(50),
    email VARCHAR(50),
    data_remocao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Trigger Before Delete
DELIMITER $$
CREATE TRIGGER trg_before_delete_cliente
BEFORE DELETE ON cliente
FOR EACH ROW
BEGIN
    INSERT INTO deleted_users(id, nome, email)
    VALUES (OLD.id, OLD.nome, OLD.email);
END $$
DELIMITER ;

-- Tabela log de atualizações
CREATE TABLE IF NOT EXISTS log_salarios (
    id INT,
    nome VARCHAR(50),
    salario_antigo DECIMAL(10,2),
    salario_novo DECIMAL(10,2),
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Trigger Before Update
DELIMITER $$
CREATE TRIGGER trg_before_update_cliente
BEFORE UPDATE ON cliente
FOR EACH ROW
BEGIN
    IF OLD.salario <> NEW.salario THEN
        INSERT INTO log_salarios(id, nome, salario_antigo, salario_novo)
        VALUES (OLD.id, OLD.nome, OLD.salario, NEW.salario);
    END IF;
END $$
DELIMITER ;