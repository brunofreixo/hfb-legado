INSERT INTO Usuarios (nome, usuario, senha, codigo_perfil)
SELECT 'Administrador', 'admin', 'fcbc4392753d3f5245ec82de9aaa8ad8', 1
WHERE NOT EXISTS (
    SELECT 1 FROM Usuarios WHERE usuario = 'admin'
);