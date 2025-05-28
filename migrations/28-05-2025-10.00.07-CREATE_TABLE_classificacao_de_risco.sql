CREATE TABLE `classificacao_de_risco` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `corhexadecimal` varchar(7) DEFAULT NULL,
  `tempo_maximo_minutos` int NOT NULL,
  `peso` int NOT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=0 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
