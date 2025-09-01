CREATE TABLE `movimentacao_prescricao` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_usuario` int DEFAULT NULL,
  `cod_movimentacao` int DEFAULT NULL,
  `data_solicitacao` varchar(10) DEFAULT NULL,
  `hora_solicitacao` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;