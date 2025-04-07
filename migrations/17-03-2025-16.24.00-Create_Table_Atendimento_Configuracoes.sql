CREATE TABLE atendimento_configuracoes (
  codigo INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  nome_atendimento VARCHAR(255) NOT NULL,
  cod_fila INT NOT NULL,
  FOREIGN KEY (cod_fila) REFERENCES atendimento_fila_metadados(codigo),
);

-- 0 | Recepcao | 0 | Pode Inserir apenas.
-- 1 | AR       | 1 | Pode mover para outra fila apenas.
-- 2 | AT       | 2 | Pode mover para "Ta indo embora" ou outra unidade