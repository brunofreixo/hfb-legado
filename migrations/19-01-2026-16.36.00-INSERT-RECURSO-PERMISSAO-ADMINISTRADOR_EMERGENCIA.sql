INSERT INTO recurso_permissao (codigo_perfil, codigo_recurso)
  SELECT pe_emer.codigo, rp.codigo_recurso
  FROM recurso_permissao rp
  JOIN perfil pe_admin ON pe_admin.codigo = rp.codigo_perfil AND pe_admin.nome = "ADMINISTRADOR"
  JOIN perfil pe_emer ON pe_emer.nome = "ADMINISTRADOR EMERGENCIA";