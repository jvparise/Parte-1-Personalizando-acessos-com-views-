USE company;

-- 1) Departamento com maior número de pessoas
SELECT d.Dname, COUNT(e.Ssn) AS total_empregados
FROM department d
JOIN employee e ON d.Dnumber = e.Dno
GROUP BY d.Dname
ORDER BY total_empregados DESC
LIMIT 1;

-- 2) Departamentos por cidade
SELECT d.Dname, e.Address
FROM department d
JOIN employee e ON d.Dnumber = e.Dno
GROUP BY d.Dname, e.Address
ORDER BY e.Address;

-- 3) Relação de empregados por departamento
SELECT d.Dname, e.Fname, e.Lname
FROM department d
JOIN employee e ON d.Dnumber = e.Dno
ORDER BY d.Dname;