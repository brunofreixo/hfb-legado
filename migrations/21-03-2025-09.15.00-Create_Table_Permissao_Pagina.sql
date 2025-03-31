CREATE TABLE permissao_pagina (
    codigo INT AUTO_INCREMENT PRIMARY KEY,
    codigo_permissao INT NOT NULL,
    paginas_permitidas MEDIUMTEXT NOT NULL,
    FOREIGN KEY (codigo_Permissao) REFERENCES permissao(codigo) ON DELETE CASCADE
);