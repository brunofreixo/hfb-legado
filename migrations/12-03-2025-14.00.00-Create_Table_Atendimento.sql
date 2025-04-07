-- Tabela que armazena todos os registros de cada MOVIMENTAÇÃO que um paciente nas FILAS.
CREATE TABLE atendimento (
    codigo INT AUTO_INCREMENT PRIMARY KEY,
    cod_atendimento VARCHAR(255), -- codigo do atendimento/atendimento
    cod_paciente INT NOT NULL,
    data VARCHAR(10) NOT NULL, -- dd-MM-YYYY
    hora VARCHAR(8) NOT NULL, -- HH:mm:ss
    cod_fila_atual INT NOT NULL,
    status_na_fila INT NOT NULL DEFAULT 1,
    FOREIGN KEY (cod_fila_atual) REFERENCES atendimento_fila_metadados(codigo),
    FOREIGN KEY (status_na_fila) REFERENCES atendimento_status(codigo)
);

-- 0 | xpto | 12 | 18-03-2025 | 08:56:00 | 0 | Aguardando            | -- Insert feito quando o paciente chegou no hospital e gerou uma senha no totem
-- 1 | xpto | 12 | 18-03-2025 | 08:59:00 | 0 | Em Atendimento        | -- Insert feito quando a recepcionista chamou a senha xpto
-- 2 | xpto | 12 | 18-03-2025 | 09:10:00 | 0 | Concluido             | -- Insert feito quando a recepcionista concluiu o cadastro do paciente
-- 3 | xpto | 12 | 18-03-2025 | 09:16:00 | 1 | Aguardando            | -- Insert feito quando a recepcionista concluiu o cadastro do paciente, automaticamente lançando ele para a próxima fila
-- 4 | xpto | 12 | 18-03-2025 | 09:34:00 | 1 | Em Atendimento        | -- Insert feito quando o enfermeiro chamou o paciente 
-- 5 | xpto | 12 | 18-03-2025 | 09:36:00 | 1 | Concluido             | -- Insert feito quando o enfermeiro concluiu o atendimento
-- 6 | xpto | 12 | 18-03-2025 | 09:50:00 | 2 | Aguardando            | -- Insert feito quando o enfermeiro concluiu o atendimento, automaticamente lançando ele para a próxima fila