CREATE SCHEMA IF NOT EXISTS universidade;
USE universidade;

CREATE TABLE IF NOT EXISTS student (
    id INT PRIMARY KEY,
    nome VARCHAR(50),
    curso VARCHAR(50)
);

DELIMITER $$

CREATE PROCEDURE sp_manage_student (
    IN p_action INT,
    IN p_id INT,
    IN p_nome VARCHAR(50),
    IN p_curso VARCHAR(50)
)
BEGIN
    CASE p_action
        WHEN 1 THEN
            SELECT * FROM student;
        WHEN 2 THEN
            INSERT INTO student(id, nome, curso)
            VALUES (p_id, p_nome, p_curso);
        WHEN 3 THEN
            UPDATE student
            SET nome = p_nome, curso = p_curso
            WHERE id = p_id;
        WHEN 4 THEN
            DELETE FROM student WHERE id = p_id;
    END CASE;
END $$

DELIMITER ;