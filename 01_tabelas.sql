CREATE TABLE pacientes (
    id_paciente NUMBER PRIMARY KEY,
    nome        VARCHAR2(80) NOT NULL,
    cidade      VARCHAR2(60) NOT NULL,
    data_nasc   DATE NOT NULL
);

CREATE TABLE especialidades (
    id_especialidade NUMBER PRIMARY KEY,
    nome             VARCHAR2(60) NOT NULL UNIQUE
);

CREATE TABLE medicos (
    id_medico        NUMBER PRIMARY KEY,
    nome             VARCHAR2(80) NOT NULL,
    id_especialidade NUMBER NOT NULL REFERENCES especialidades
);

CREATE TABLE procedimentos (
    id_procedimento NUMBER PRIMARY KEY,
    nome            VARCHAR2(80) NOT NULL,
    preco           NUMBER(10, 2) NOT NULL CHECK (preco > 0)
);

CREATE TABLE consultas (
    id_consulta   NUMBER PRIMARY KEY,
    id_paciente   NUMBER NOT NULL REFERENCES pacientes,
    id_medico     NUMBER NOT NULL REFERENCES medicos,
    data_consulta DATE NOT NULL,
    status        VARCHAR2(10) NOT NULL CHECK (status IN ('agendada', 'realizada', 'cancelada'))
);

-- preco_unit guarda o preço do dia: se a tabela de procedimentos mudar, o histórico não muda
CREATE TABLE itens_consulta (
    id_consulta     NUMBER REFERENCES consultas,
    id_procedimento NUMBER REFERENCES procedimentos,
    quantidade      NUMBER NOT NULL CHECK (quantidade > 0),
    preco_unit      NUMBER(10, 2) NOT NULL CHECK (preco_unit > 0),
    PRIMARY KEY (id_consulta, id_procedimento)
);

CREATE TABLE pagamentos (
    id_pagamento NUMBER PRIMARY KEY,
    id_consulta  NUMBER NOT NULL REFERENCES consultas,
    forma        VARCHAR2(10) NOT NULL CHECK (forma IN ('pix', 'cartao', 'dinheiro')),
    valor        NUMBER(10, 2) NOT NULL CHECK (valor > 0),
    data_pagto   DATE NOT NULL
);
