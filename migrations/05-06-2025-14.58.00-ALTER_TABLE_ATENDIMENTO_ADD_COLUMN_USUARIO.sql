ALTER TABLE atendimento
ADD COLUMN cod_usuario_atendente INT,
ADD CONSTRAINT fk_usuario FOREIGN KEY (cod_usuario_atendente) REFERENCES usuarios(codigo);