CREATE TABLE `leitos` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_unidade` int DEFAULT NULL,
  `leito` varchar(30) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=0 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
