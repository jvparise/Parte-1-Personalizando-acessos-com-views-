CREATE SCHEMA IF NOT EXISTS company;
USE company;

-- Tabela departamento
CREATE TABLE IF NOT EXISTS department (
    Dname VARCHAR(15) NOT NULL,
    Dnumber INT NOT NULL PRIMARY KEY,
    Mgr_ssn CHAR(9),
    Mgr_start_date DATE
);

-- Tabela empregados
CREATE TABLE IF NOT EXISTS employee (
    Fname VARCHAR(15) NOT NULL,
    Lname VARCHAR(15) NOT NULL,
    Ssn CHAR(9) PRIMARY KEY,
    Address VARCHAR(50),
    Dno INT,
    FOREIGN KEY (Dno) REFERENCES department(Dnumber)
);