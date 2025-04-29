ALTER TABLE atendimento_fila_metadados
ADD COLUMN filas_destino VARCHAR(255) DEFAULT NULL
COMMENT 'IDs das filas destino separados por vírgula (ex: "2,5,8")';