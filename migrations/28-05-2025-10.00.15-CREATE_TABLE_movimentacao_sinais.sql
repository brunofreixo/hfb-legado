CREATE TABLE `movimentacao_sinais` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_movimentacao` int DEFAULT NULL,
  `pa` varchar(45) DEFAULT NULL,
  `fc` varchar(45) DEFAULT NULL,
  `fr` varchar(45) DEFAULT NULL,
  `tax` varchar(45) DEFAULT NULL,
  `sato2` varchar(45) DEFAULT NULL,
  `hgt` varchar(45) DEFAULT NULL,
  `dor` int DEFAULT NULL,
  `cod_usuario` int DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=0 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
