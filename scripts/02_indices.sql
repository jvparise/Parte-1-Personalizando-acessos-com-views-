USE company;

-- Índice para JOIN entre employee e department
CREATE INDEX idx_employee_dno ON employee(Dno);

-- Índice para consultas por cidade
CREATE INDEX idx_employee_address ON employee(Address);

-- Índice para listagem por nome de departamento
CREATE INDEX idx_department_name ON department(Dname);