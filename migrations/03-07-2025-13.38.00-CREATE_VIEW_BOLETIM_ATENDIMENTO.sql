CREATE OR REPLACE VIEW vw_dados_atendimentos AS
SELECT
    b.COD_PACIENTE,
    p.NOME,
    p.PRONTUARIO,
    b.BOLETIM,
    b.ATIVO,
    b.DATA AS DATA_CADASTRO,
    b.HORA AS HORA_CADASTRO,

    m.CODIGO AS COD_MOVIMENTACAO,
    m.DATA_ENTRADA AS DATA_MOVIMENTACAO,
    m.HORA_ENTRADA AS HORA_MOVIMENTACAO,
    m.CLASSIFICACAO,
    m.data_saida as DATA_DESFECHO,
    m.hora_saida as HORA_DESFECHO,
    m.data_fim as DATA_FIM,
    m.hora_fim as HORA_FIM,

    e.DATA_EVOLUCAO,
    e.HORA_EVOLUCAO,
    p2.DATA_PROCEDIMENTO,
    p2.HORA_PROCEDIMENTO,

    CASE
      WHEN STR_TO_DATE(CONCAT(e.DATA_EVOLUCAO, ' ', e.HORA_EVOLUCAO), '%d/%m/%Y %H:%i') IS NULL THEN
        STR_TO_DATE(CONCAT(p2.DATA_PROCEDIMENTO, ' ', p2.HORA_PROCEDIMENTO), '%d/%m/%Y %H:%i')
      WHEN STR_TO_DATE(CONCAT(p2.DATA_PROCEDIMENTO, ' ', p2.HORA_PROCEDIMENTO), '%d/%m/%Y %H:%i') IS NULL THEN
        STR_TO_DATE(CONCAT(e.DATA_EVOLUCAO, ' ', e.HORA_EVOLUCAO), '%d/%m/%Y %H:%i')
      ELSE
        LEAST(
          STR_TO_DATE(CONCAT(e.DATA_EVOLUCAO, ' ', e.HORA_EVOLUCAO), '%d/%m/%Y %H:%i'),
          STR_TO_DATE(CONCAT(p2.DATA_PROCEDIMENTO, ' ', p2.HORA_PROCEDIMENTO), '%d/%m/%Y %H:%i')
        )
    END AS PRIMEIRA_DATA_ATENDIMENTO

FROM movimentacao_boletim b
LEFT JOIN pacientes p
    ON p.CODIGO = b.COD_PACIENTE
LEFT JOIN movimentacoes m
    ON m.BOLETIM = b.BOLETIM
   AND m.COD_PACIENTE = b.COD_PACIENTE
LEFT JOIN (
    SELECT
      COD_MOVIMENTACAO,
      DATE_FORMAT(menor_datetime, '%d/%m/%Y') AS DATA_EVOLUCAO,
      DATE_FORMAT(menor_datetime, '%H:%i') AS HORA_EVOLUCAO
    FROM (
      SELECT
        COD_MOVIMENTACAO,
        MIN(STR_TO_DATE(CONCAT(DATA, ' ', HORA), '%d/%m/%Y %H:%i')) AS menor_datetime
      FROM movimentacao_evolucao
      GROUP BY COD_MOVIMENTACAO
    ) AS sub
) e ON e.COD_MOVIMENTACAO = m.CODIGO
LEFT JOIN (
    SELECT
      COD_MOVIMENTACAO,
      DATE_FORMAT(menor_datetime, '%d/%m/%Y') AS DATA_PROCEDIMENTO,
      DATE_FORMAT(menor_datetime, '%H:%i') AS HORA_PROCEDIMENTO
    FROM (
      SELECT
        COD_MOVIMENTACAO,
        MIN(STR_TO_DATE(CONCAT(DATA_SOLICITACAO, ' ', HORA_SOLICITACAO), '%d/%m/%Y %H:%i')) AS menor_datetime
      FROM movimentacao_procedimentos
      GROUP BY COD_MOVIMENTACAO
    ) AS sub
) p2 ON p2.COD_MOVIMENTACAO = m.CODIGO;
