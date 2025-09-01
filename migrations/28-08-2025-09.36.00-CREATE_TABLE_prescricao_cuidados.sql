CREATE TABLE `movimentacao_prescricao_cuidados` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_prescricao` int DEFAULT NULL,
  `cod_cuidado` int DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;