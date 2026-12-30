CREATE TABLE pacientes (
    id_paciente INTEGER PRIMARY KEY,
    nome        VARCHAR(80) NOT NULL,
    cidade      VARCHAR(60) NOT NULL,
    data_nasc   DATE NOT NULL
);

CREATE TABLE especialidades (
    id_especialidade INTEGER PRIMARY KEY,
    nome             VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE medicos (
    id_medico        INTEGER PRIMARY KEY,
    nome             VARCHAR(80) NOT NULL,
    id_especialidade INTEGER NOT NULL REFERENCES especialidades
);

CREATE TABLE procedimentos (
    id_procedimento INTEGER PRIMARY KEY,
    nome            VARCHAR(80) NOT NULL,
    preco           NUMERIC(10, 2) NOT NULL CHECK (preco > 0)
);

CREATE TABLE consultas (
    id_consulta   INTEGER PRIMARY KEY,
    id_paciente   INTEGER NOT NULL REFERENCES pacientes,
    id_medico     INTEGER NOT NULL REFERENCES medicos,
    data_consulta DATE NOT NULL,
    status        VARCHAR(10) NOT NULL CHECK (status IN ('agendada', 'realizada', 'cancelada'))
);

-- preco_unit guarda o preço do dia: se a tabela de procedimentos mudar, o histórico não muda
CREATE TABLE itens_consulta (
    id_consulta     INTEGER REFERENCES consultas,
    id_procedimento INTEGER REFERENCES procedimentos,
    quantidade      INTEGER NOT NULL CHECK (quantidade > 0),
    preco_unit      NUMERIC(10, 2) NOT NULL CHECK (preco_unit > 0),
    PRIMARY KEY (id_consulta, id_procedimento)
);

CREATE TABLE pagamentos (
    id_pagamento INTEGER PRIMARY KEY,
    id_consulta  INTEGER NOT NULL REFERENCES consultas,
    forma        VARCHAR(10) NOT NULL CHECK (forma IN ('pix', 'cartao', 'dinheiro')),
    valor        NUMERIC(10, 2) NOT NULL CHECK (valor > 0),
    data_pagto   DATE NOT NULL
);
