-- Criando usuários
CREATE USER 'gerente'@'localhost' IDENTIFIED BY '1234';
CREATE USER 'employee'@'localhost' IDENTIFIED BY '1234';

-- Concedendo permissões
GRANT SELECT ON company.vw_empregados_por_departamento_localidade TO 'gerente'@'localhost';
GRANT SELECT ON company.vw_departamentos_gerentes TO 'gerente'@'localhost';
GRANT SELECT ON company.vw_projetos_com_empregados TO 'gerente'@'localhost';
GRANT SELECT ON company.vw_projetos_departamentos_gerentes TO 'gerente'@'localhost';
GRANT SELECT ON company.vw_empregados_dependentes_gerentes TO 'gerente'@'localhost';

-- Funcionário só pode ver sua própria lista simplificada (sem gerentes)
GRANT SELECT ON company.vw_empregados_por_departamento_localidade TO 'employee'@'localhost';

FLUSH PRIVILEGES;