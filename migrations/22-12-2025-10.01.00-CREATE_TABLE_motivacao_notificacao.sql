CREATE TABLE movimentacao_notificacao (
    codigo INT AUTO_INCREMENT PRIMARY KEY,
    codigo_usuario INT NOT NULL,
    codigo_movimentacao INT NOT NULL,  
    data_notificacao VARCHAR(10) NOT NULL,  
    hora_notificacao VARCHAR(5) NOT NULL,   
    justificativa TEXT,
    codigo_notificacao INT NOT NULL,

    CONSTRAINT fk_mov_notif_usuario
        FOREIGN KEY (codigo_usuario)
        REFERENCES usuarios(codigo),

    CONSTRAINT fk_mov_notif_movimentacao
        FOREIGN KEY (codigo_movimentacao)
        REFERENCES movimentacoes(codigo),

    CONSTRAINT fk_mov_notif_notificacao
        FOREIGN KEY (codigo_notificacao)
        REFERENCES notificacao(codigo)

) ENGINE=InnoDB;