CREATE TABLE `movimentacao_evolucao` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_movimentacao` int DEFAULT NULL,
  `evolucao` text,
  `data` varchar(10) DEFAULT NULL,
  `hora` varchar(5) DEFAULT NULL,
  `cod_usuario` int DEFAULT NULL,
  `cod_evolucao` int DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=0 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
