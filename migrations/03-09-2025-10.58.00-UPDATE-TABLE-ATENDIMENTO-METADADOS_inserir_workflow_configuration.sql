UPDATE atendimento_fila_metadados
SET workflow_config = JSON_OBJECT(
  'iniciar', JSON_OBJECT('page', 'atendimento-cadastro-paciente.asp', 'type', 'modal'),
  'encerrar', JSON_OBJECT()
)
WHERE id = 1;

UPDATE setores
SET workflow_config = JSON_OBJECT(
  'iniciar', JSON_OBJECT('page', 'movimentacao-incluir.asp?pid=', 'type', 'redirect'),
  'encerrar', JSON_OBJECT()
)
WHERE id = 2;

UPDATE setores
SET workflow_config = JSON_OBJECT(
  'iniciar', JSON_OBJECT('page', 'movimentacao-andamento.asp?pid=', 'type', 'redirect'),
  'encerrar', JSON_OBJECT('page', 'movimentacao-desfecho.asp?pid=', 'type', 'redirect')
)
WHERE id = 3;

UPDATE setores
SET workflow_config = JSON_OBJECT(
  'iniciar', JSON_OBJECT('page', 'movimentacao-andamento.asp?pid=', 'type', 'redirect'),
  'encerrar', JSON_OBJECT('page', 'movimentacao-desfecho.asp?pid=', 'type', 'redirect')
)
WHERE id = 4;

UPDATE setores
SET workflow_config = JSON_OBJECT(
  'iniciar', JSON_OBJECT('page', 'movimentacao-incluir.asp?pid=', 'type', 'redirect'),
  'encerrar', JSON_OBJECT()
)
WHERE id = 5;

UPDATE setores
SET workflow_config = JSON_OBJECT(
  'iniciar', JSON_OBJECT('page', 'paciente-incluir-formulario.asp', 'type', 'modal'),
  'encerrar', JSON_OBJECT()
)
WHERE id = 6;
