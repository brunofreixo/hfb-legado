CREATE TABLE `movimentacao_dieta` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_usuario` int DEFAULT NULL,
  `cod_paciente` int DEFAULT NULL,
  `codigo_movimentacao` int DEFAULT NULL,
  `cod_dieta` int DEFAULT NULL,
  `data_solicitacao` varchar(45) DEFAULT NULL,
  `hora_solicitacao` varchar(45) DEFAULT NULL,
  `descricao` text,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;