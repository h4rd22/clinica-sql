-- Pessoas e valores inventados.

INSERT INTO pacientes VALUES (1, 'Helena Prado', 'São Paulo', DATE '1988-04-12');
INSERT INTO pacientes VALUES (2, 'Otávio Lemos', 'São Paulo', DATE '1975-09-30');
INSERT INTO pacientes VALUES (3, 'Yasmin Rocha', 'Campinas', DATE '2001-01-22');
INSERT INTO pacientes VALUES (4, 'Caio Ferraz', 'Santos', DATE '1993-07-05');
INSERT INTO pacientes VALUES (5, 'Dalva Nunes', 'Campinas', DATE '1959-11-18');
INSERT INTO pacientes VALUES (6, 'Ivo Sampaio', 'Sorocaba', DATE '1982-02-27');

INSERT INTO especialidades VALUES (1, 'Cardiologia');
INSERT INTO especialidades VALUES (2, 'Clínica Geral');
INSERT INTO especialidades VALUES (3, 'Dermatologia');
INSERT INTO especialidades VALUES (4, 'Ortopedia');

INSERT INTO medicos VALUES (1, 'Renata Couto', 1);
INSERT INTO medicos VALUES (2, 'Fábio Teles', 2);
INSERT INTO medicos VALUES (3, 'Lívia Moura', 2);
INSERT INTO medicos VALUES (4, 'Sérgio Pinho', 4);

INSERT INTO procedimentos VALUES (1, 'Consulta', 200.00);
INSERT INTO procedimentos VALUES (2, 'Eletrocardiograma', 120.00);
INSERT INTO procedimentos VALUES (3, 'Raio-X', 90.00);
INSERT INTO procedimentos VALUES (4, 'Curativo', 40.00);

INSERT INTO consultas VALUES (1, 1, 1, DATE '2024-11-20', 'realizada');
INSERT INTO consultas VALUES (2, 1, 2, DATE '2025-02-10', 'realizada');
INSERT INTO consultas VALUES (3, 2, 1, DATE '2025-02-18', 'realizada');
INSERT INTO consultas VALUES (4, 3, 4, DATE '2025-03-07', 'realizada');
INSERT INTO consultas VALUES (5, 4, 3, DATE '2025-03-21', 'cancelada');
INSERT INTO consultas VALUES (6, 5, 1, DATE '2025-04-02', 'realizada');
INSERT INTO consultas VALUES (7, 1, 4, DATE '2025-04-15', 'realizada');
INSERT INTO consultas VALUES (8, 5, 2, DATE '2025-05-09', 'realizada');
INSERT INTO consultas VALUES (9, 2, 2, DATE '2025-06-30', 'agendada');

INSERT INTO itens_consulta VALUES (1, 1, 1, 180.00);
INSERT INTO itens_consulta VALUES (1, 2, 1, 110.00);
INSERT INTO itens_consulta VALUES (2, 1, 1, 200.00);
INSERT INTO itens_consulta VALUES (3, 1, 1, 200.00);
INSERT INTO itens_consulta VALUES (3, 2, 1, 120.00);
INSERT INTO itens_consulta VALUES (4, 1, 1, 200.00);
INSERT INTO itens_consulta VALUES (4, 3, 2, 90.00);
INSERT INTO itens_consulta VALUES (5, 1, 1, 200.00);
INSERT INTO itens_consulta VALUES (6, 1, 1, 200.00);
INSERT INTO itens_consulta VALUES (6, 2, 2, 120.00);
INSERT INTO itens_consulta VALUES (7, 1, 1, 200.00);
INSERT INTO itens_consulta VALUES (7, 3, 1, 90.00);
INSERT INTO itens_consulta VALUES (7, 4, 2, 40.00);
INSERT INTO itens_consulta VALUES (8, 1, 1, 200.00);
INSERT INTO itens_consulta VALUES (9, 1, 1, 200.00);

INSERT INTO pagamentos VALUES (1, 1, 'cartao', 290.00, DATE '2024-11-20');
INSERT INTO pagamentos VALUES (2, 2, 'pix', 200.00, DATE '2025-02-10');
INSERT INTO pagamentos VALUES (3, 3, 'cartao', 160.00, DATE '2025-02-18');
INSERT INTO pagamentos VALUES (4, 3, 'cartao', 160.00, DATE '2025-03-18');
INSERT INTO pagamentos VALUES (5, 4, 'pix', 380.00, DATE '2025-03-07');
INSERT INTO pagamentos VALUES (6, 6, 'dinheiro', 440.00, DATE '2025-04-02');
INSERT INTO pagamentos VALUES (7, 7, 'pix', 370.00, DATE '2025-04-15');

COMMIT;
