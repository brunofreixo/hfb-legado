CREATE TABLE Atendimento_movimentacoes (
    codigo_atendimento VARCHAR(255) UNIQUE NOT NULL,
    codigo_movimentacao INT UNIQUE NOT NULL,
    PRIMARY KEY (codigo_atendimento, codigo_movimentacao)
);