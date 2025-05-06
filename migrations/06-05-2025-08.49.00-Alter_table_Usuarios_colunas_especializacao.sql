ALTER TABLE hfbmovimentacao.usuarios ADD especializacao INT NULL;
ALTER TABLE hfbmovimentacao.usuarios ADD codigo_especializacao varchar(45) NULL;
ALTER TABLE hfbmovimentacao.usuarios ADD CONSTRAINT usuarios_especializacoes_FK FOREIGN KEY (especializacao) REFERENCES hfbmovimentacao.especializacoes(codigo);
