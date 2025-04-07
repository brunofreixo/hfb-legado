CREATE TABLE atendimento_fila_metadados (
  codigo INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(255) NOT NULL,
  peso INT NOT NULL,
  codigo_fila_pai INT DEFAULT NULL,
  codigo_unidade_destino INT NOT NULL,
  perfil_de_atendimento INT NOT NULL,
  FOREIGN KEY (codigo_fila_pai) REFERENCES atendimento_fila_metadados(codigo),
  FOREIGN KEY (codigo_unidade_destino) REFERENCES unidades(codigo),
  FOREIGN KEY (perfil_de_atendimento) REFERENCES perfil(codigo)
);

-- 0 | recepcao | 5 | NULL | 0 (Recepcao)            | 1 (recepcionistas)
-- 1 | fila_AR  | 0 | NULL | 1 (Avaliação de Risco)  | 2 (enfermeiros)
-- 2 | fila_AT  | 1 | NULL | 2 (Atendimento)         | 3 (médicos)