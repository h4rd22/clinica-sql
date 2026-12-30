SET LINESIZE 100
SET TAB OFF
SET FEEDBACK OFF
COLUMN especialidade FORMAT A20
COLUMN medico FORMAT A20
COLUMN paciente FORMAT A20
COLUMN cidade FORMAT A20
COLUMN data_consulta FORMAT A15

PROMPT 1. Especialidades e seus médicos, inclusive as que estão sem médico
SELECT e.nome AS especialidade, m.nome AS medico
FROM especialidades e
LEFT JOIN medicos m ON m.id_especialidade = e.id_especialidade
ORDER BY e.nome, m.nome;

PROMPT
PROMPT 2. Valor de cada consulta realizada
SELECT c.id_consulta, p.nome AS paciente, SUM(i.quantidade * i.preco_unit) AS total
FROM consultas c
INNER JOIN pacientes p ON p.id_paciente = c.id_paciente
INNER JOIN itens_consulta i ON i.id_consulta = c.id_consulta
WHERE c.status = 'realizada'
GROUP BY c.id_consulta, p.nome
ORDER BY total DESC, c.id_consulta;

PROMPT
PROMPT 3. Consultas por cidade, contando as cidades sem nenhuma
SELECT p.cidade, COUNT(c.id_consulta) AS qtd_consultas
FROM pacientes p
LEFT JOIN consultas c ON c.id_paciente = p.id_paciente
GROUP BY p.cidade
ORDER BY qtd_consultas DESC, p.cidade;

PROMPT
PROMPT 4. Pacientes que gastaram mais de R$ 300 em 2025
SELECT p.nome AS paciente, SUM(i.quantidade * i.preco_unit) AS total_gasto
FROM pacientes p
INNER JOIN consultas c ON c.id_paciente = p.id_paciente
INNER JOIN itens_consulta i ON i.id_consulta = c.id_consulta
WHERE c.status = 'realizada'
  AND EXTRACT(YEAR FROM c.data_consulta) = 2025
GROUP BY p.id_paciente, p.nome
HAVING SUM(i.quantidade * i.preco_unit) > 300
ORDER BY total_gasto DESC, p.nome;

PROMPT
PROMPT 5. Consultas realizadas que ainda não foram pagas
SELECT c.id_consulta, p.nome AS paciente, TO_CHAR(c.data_consulta, 'DD/MM/YYYY') AS data_consulta
FROM consultas c
INNER JOIN pacientes p ON p.id_paciente = c.id_paciente
LEFT JOIN pagamentos g ON g.id_consulta = c.id_consulta
WHERE c.status = 'realizada'
  AND g.id_pagamento IS NULL
ORDER BY c.data_consulta;
