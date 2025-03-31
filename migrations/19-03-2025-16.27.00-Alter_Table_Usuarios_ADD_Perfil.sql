
ALTER TABLE usuarios ADD COLUMN codigo_perfil INT;
ALTER TABLE usuarios ADD FOREIGN KEY (codigo_perfil) REFERENCES perfil(codigo);