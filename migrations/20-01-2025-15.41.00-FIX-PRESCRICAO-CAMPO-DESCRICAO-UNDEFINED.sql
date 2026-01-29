-- Esta migration corrige registros da tabela movimentacao_prescricao_med
-- cujo campo descricao foi persistido incorretamente como 'undefined'.
--
-- A origem do problema foi uma alteração na query de recuperação da última
-- prescrição, feita durante ajustes de serialização JSON (escape / quebras
-- de linha), que deixou de retornar o campo descricao.
--
-- A ausência do campo fez com que o front-end tratasse o valor como undefined,
-- que acabou sendo persistido no banco e propagado para prescrições posteriores.
--
-- Para cada movimentação (cod_movimentacao) e medicamento (cod_medicamento),
-- esta migration identifica o primeiro registro histórico válido e replica
-- sua descrição para os registros posteriores inválidos.


START TRANSACTION;

  SELECT COUNT(*) AS antes
  FROM movimentacao_prescricao_med
  WHERE
    descricao IS NULL
    OR TRIM(LOWER(descricao)) = 'undefined';

  UPDATE movimentacao_prescricao_med alvo
  JOIN movimentacao_prescricao mp_alvo
    ON mp_alvo.codigo = alvo.cod_prescricao
  JOIN (
    SELECT
      mp.cod_movimentacao,
      mpm.cod_medicamento,
      MIN(mpm.cod_prescricao) AS cod_prescricao_origem
    FROM movimentacao_prescricao mp
    JOIN movimentacao_prescricao_med mpm
      ON mp.codigo = mpm.cod_prescricao
    WHERE mpm.descricao IS NOT NULL
      AND TRIM(LOWER(mpm.descricao)) <> 'undefined'
    GROUP BY
      mp.cod_movimentacao,
      mpm.cod_medicamento
  ) origem
    ON origem.cod_movimentacao = mp_alvo.cod_movimentacao
  AND origem.cod_medicamento = alvo.cod_medicamento
  JOIN movimentacao_prescricao_med fonte
    ON fonte.cod_prescricao = origem.cod_prescricao_origem
  AND fonte.cod_medicamento = origem.cod_medicamento
  SET alvo.descricao = fonte.descricao
  WHERE
    alvo.descricao IS NULL
    OR TRIM(LOWER(alvo.descricao)) = 'undefined';

  SELECT COUNT(*) AS depois
  FROM movimentacao_prescricao_med
  WHERE
    descricao IS NULL
    OR TRIM(LOWER(descricao)) = 'undefined';


COMMIT;