UPDATE atendimento_fila_metadados
SET workflow_config = JSON_OBJECT(
  'iniciar', JSON_OBJECT('page', 'atendimento-cadastro-paciente.asp', 'type', 'modal'),
  'encerrar', JSON_OBJECT()
)
WHERE codigo = 1;

UPDATE atendimento_fila_metadados
SET workflow_config = JSON_OBJECT(
  'iniciar', JSON_OBJECT('page', 'movimentacao-incluir.asp?pid=', 'type', 'redirect'),
  'encerrar', JSON_OBJECT()
)
WHERE codigo = 2;

UPDATE atendimento_fila_metadados
SET workflow_config = JSON_OBJECT(
  'iniciar', JSON_OBJECT('page', 'movimentacao-andamento.asp?pid=', 'type', 'redirect'),
  'encerrar', JSON_OBJECT('page', 'movimentacao-desfecho.asp?pid=', 'type', 'redirect')
)
WHERE codigo = 3;

UPDATE atendimento_fila_metadados
SET workflow_config = JSON_OBJECT(
  'iniciar', JSON_OBJECT('page', 'movimentacao-andamento.asp?pid=', 'type', 'redirect'),
  'encerrar', JSON_OBJECT('page', 'movimentacao-desfecho.asp?pid=', 'type', 'redirect')
)
WHERE codigo = 4;

UPDATE atendimento_fila_metadados
SET workflow_config = JSON_OBJECT(
  'iniciar', JSON_OBJECT('page', 'movimentacao-incluir.asp?pid=', 'type', 'redirect'),
  'encerrar', JSON_OBJECT()
)
WHERE codigo = 5;

UPDATE atendimento_fila_metadados
SET workflow_config = JSON_OBJECT(
  'iniciar', JSON_OBJECT('page', 'paciente-incluir-formulario.asp', 'type', 'modal'),
  'encerrar', JSON_OBJECT()
)
WHERE codigo = 6;