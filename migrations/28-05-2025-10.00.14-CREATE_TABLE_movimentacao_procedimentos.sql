CREATE TABLE `movimentacao_procedimentos` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_movimentacao` int DEFAULT NULL,
  `cod_procedimento` int DEFAULT NULL,
  `data_solicitacao` varchar(10) DEFAULT NULL,
  `hora_solicitacao` varchar(5) DEFAULT NULL,
  `data_realizacao` varchar(10) DEFAULT NULL,
  `hora_realizacao` varchar(5) DEFAULT NULL,
  `data_resultado` varchar(10) DEFAULT NULL,
  `hora_resultado` varchar(5) DEFAULT NULL,
  `cod_usuario_solicitacao` int DEFAULT NULL,
  `cod_usuario_resultado` int DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=0 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
