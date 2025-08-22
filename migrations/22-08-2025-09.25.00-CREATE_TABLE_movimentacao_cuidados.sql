CREATE TABLE `movimentacao_cuidados` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_usuario` int DEFAULT NULL,
  `cod_movimentacao` int DEFAULT NULL,
  `cod_cuidado` int DEFAULT NULL,
  `data_solicitacao` varchar(45) DEFAULT NULL,
  `hora_solicitacao` varchar(45) DEFAULT NULL,
  `descricao` text,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;