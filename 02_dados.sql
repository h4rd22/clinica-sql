-- Pessoas e valores inventados.
INSERT INTO pacientes VALUES
    (1, 'Helena Prado', 'São Paulo', DATE '1988-04-12'),
    (2, 'Otávio Lemos', 'São Paulo', DATE '1975-09-30'),
    (3, 'Yasmin Rocha', 'Campinas', DATE '2001-01-22'),
    (4, 'Caio Ferraz', 'Santos', DATE '1993-07-05'),
    (5, 'Dalva Nunes', 'Campinas', DATE '1959-11-18'),
    (6, 'Ivo Sampaio', 'Sorocaba', DATE '1982-02-27');

INSERT INTO especialidades VALUES
    (1, 'Cardiologia'), (2, 'Clínica Geral'), (3, 'Dermatologia'), (4, 'Ortopedia');

INSERT INTO medicos VALUES
    (1, 'Renata Couto', 1), (2, 'Fábio Teles', 2), (3, 'Lívia Moura', 2), (4, 'Sérgio Pinho', 4);

INSERT INTO procedimentos VALUES
    (1, 'Consulta', 200.00), (2, 'Eletrocardiograma', 120.00), (3, 'Raio-X', 90.00), (4, 'Curativo', 40.00);

INSERT INTO consultas VALUES
    (1, 1, 1, DATE '2024-11-20', 'realizada'),
    (2, 1, 2, DATE '2025-02-10', 'realizada'),
    (3, 2, 1, DATE '2025-02-18', 'realizada'),
    (4, 3, 4, DATE '2025-03-07', 'realizada'),
    (5, 4, 3, DATE '2025-03-21', 'cancelada'),
    (6, 5, 1, DATE '2025-04-02', 'realizada'),
    (7, 1, 4, DATE '2025-04-15', 'realizada'),
    (8, 5, 2, DATE '2025-05-09', 'realizada'),
    (9, 2, 2, DATE '2025-06-30', 'agendada');

INSERT INTO itens_consulta VALUES
    (1, 1, 1, 180.00), (1, 2, 1, 110.00),
    (2, 1, 1, 200.00),
    (3, 1, 1, 200.00), (3, 2, 1, 120.00),
    (4, 1, 1, 200.00), (4, 3, 2, 90.00),
    (5, 1, 1, 200.00),
    (6, 1, 1, 200.00), (6, 2, 2, 120.00),
    (7, 1, 1, 200.00), (7, 3, 1, 90.00), (7, 4, 2, 40.00),
    (8, 1, 1, 200.00),
    (9, 1, 1, 200.00);

INSERT INTO pagamentos VALUES
    (1, 1, 'cartao', 290.00, DATE '2024-11-20'),
    (2, 2, 'pix', 200.00, DATE '2025-02-10'),
    (3, 3, 'cartao', 160.00, DATE '2025-02-18'),
    (4, 3, 'cartao', 160.00, DATE '2025-03-18'),
    (5, 4, 'pix', 380.00, DATE '2025-03-07'),
    (6, 6, 'dinheiro', 440.00, DATE '2025-04-02'),
    (7, 7, 'pix', 370.00, DATE '2025-04-15');
