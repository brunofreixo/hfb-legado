INSERT INTO Usuarios (nome, usuario, senha)
SELECT 'Administrador', 'admin', '127823'
WHERE NOT EXISTS (
    SELECT 1 FROM Usuarios WHERE usuario = 'admin'
);