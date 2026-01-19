INSERT INTO perfil_permissao (codigo_perfil, permissoes)
  SELECT p.codigo, pp.permissoes
  FROM perfil p
  CROSS JOIN perfil_permissao pp
  WHERE p.nome = "ADMINISTRADOR EMERGENCIA"
    AND pp.codigo_perfil = (SELECT codigo FROM perfil WHERE nome = "Administrador");