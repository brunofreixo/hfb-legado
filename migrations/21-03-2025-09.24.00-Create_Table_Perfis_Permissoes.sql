CREATE TABLE perfil_permissao (
    codigo INT AUTO_INCREMENT PRIMARY KEY,
    codigo_perfil INT NOT NULL,
    permissoes_json MEDIUMTEXT NOT NULL,
    FOREIGN KEY (codigo_perfil) REFERENCES perfil(codigo) ON DELETE CASCADE
);