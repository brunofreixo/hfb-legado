ALTER TABLE hfbmovimentacao.usuarios ADD CODIGO_ESPECIALIZACAO INT NULL;
ALTER TABLE hfbmovimentacao.usuarios ADD REGISTRO_CONSELHO varchar(45) NULL;
ALTER TABLE hfbmovimentacao.usuarios ADD CONSTRAINT usuarios_especializacoes_FK FOREIGN KEY (CODIGO_ESPECIALIZACAO) REFERENCES hfbmovimentacao.conselho(codigo);
