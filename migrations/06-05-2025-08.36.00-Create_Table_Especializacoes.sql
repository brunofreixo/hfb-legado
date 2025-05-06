CREATE TABLE hfbmovimentacao.especializacoes (
	codigo INT auto_increment NOT NULL,
	sigla varchar(10) NOT NULL,
	nome varchar(255) NOT NULL,
	CONSTRAINT especializacoes_pk PRIMARY KEY (codigo)
)