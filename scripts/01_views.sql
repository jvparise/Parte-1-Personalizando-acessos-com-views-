USE company;

-- 1) Número de empregados por departamento e localidade
CREATE OR REPLACE VIEW vw_empregados_por_departamento_localidade AS
SELECT d.Dname, e.Address, COUNT(e.Ssn) AS total_empregados
FROM department d
JOIN employee e ON d.Dnumber = e.Dno
GROUP BY d.Dname, e.Address;

-- 2) Lista de departamentos e seus gerentes
CREATE OR REPLACE VIEW vw_departamentos_gerentes AS
SELECT d.Dname, e.Fname, e.Lname
FROM department d
JOIN employee e ON d.Mgr_ssn = e.Ssn;

-- 3) Projetos com maior número de empregados
CREATE OR REPLACE VIEW vw_projetos_com_empregados AS
SELECT p.Pname, COUNT(w.Essn) AS total_empregados
FROM project p
JOIN works_on w ON p.Pnumber = w.Pno
GROUP BY p.Pname
ORDER BY total_empregados DESC;

-- 4) Lista de projetos, departamentos e gerentes
CREATE OR REPLACE VIEW vw_projetos_departamentos_gerentes AS
SELECT p.Pname, d.Dname, e.Fname AS gerente_nome
FROM project p
JOIN department d ON p.Dnum = d.Dnumber
JOIN employee e ON d.Mgr_ssn = e.Ssn;

-- 5) Empregados que possuem dependentes e se são gerentes
CREATE OR REPLACE VIEW vw_empregados_dependentes_gerentes AS
SELECT e.Fname, e.Lname, 
       CASE WHEN dep.Essn IS NOT NULL THEN 'Possui Dependente' ELSE 'Não Possui' END AS tem_dependente,
       CASE WHEN e.Ssn IN (SELECT Mgr_ssn FROM department) THEN 'Gerente' ELSE 'Não Gerente' END AS cargo
FROM employee e
LEFT JOIN dependent dep ON e.Ssn = dep.Essn;