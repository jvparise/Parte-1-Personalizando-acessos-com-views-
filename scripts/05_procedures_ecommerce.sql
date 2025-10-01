CREATE SCHEMA IF NOT EXISTS ecommerce;
USE ecommerce;

CREATE TABLE IF NOT EXISTS cliente (
    id INT PRIMARY KEY,
    nome VARCHAR(50),
    email VARCHAR(50)
);

DELIMITER $$

CREATE PROCEDURE sp_manage_cliente (
    IN p_action INT,
    IN p_id INT,
    IN p_nome VARCHAR(50),
    IN p_email VARCHAR(50)
)
BEGIN
    CASE p_action
        WHEN 1 THEN
            SELECT * FROM cliente;
        WHEN 2 THEN
            INSERT INTO cliente(id, nome, email)
            VALUES (p_id, p_nome, p_email);
        WHEN 3 THEN
            UPDATE cliente
            SET nome = p_nome, email = p_email
            WHERE id = p_id;
        WHEN 4 THEN
            DELETE FROM cliente WHERE id = p_id;
    END CASE;
END $$

DELIMITER ;