ALTER TABLE hfbmovimentacao.atendimento 
ADD CONSTRAINT atendimento_cod_at_cod_pa_fila_status 
UNIQUE KEY (cod_atendimento,cod_paciente,cod_fila_atual,status_na_fila);