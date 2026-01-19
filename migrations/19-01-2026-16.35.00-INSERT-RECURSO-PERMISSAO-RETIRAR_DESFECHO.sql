INSERT INTO recurso_permissao (codigo_perfil, codigo_recurso)
  SELECT p.codigo, r.codigo
  FROM perfil p
  CROSS JOIN recursos r
  WHERE p.nome = "ADMINISTRADOR EMERGENCIA"
    AND r.pagina = "aside.asp"
    AND r.recurso = "exibir-remocao-de-desfecho";