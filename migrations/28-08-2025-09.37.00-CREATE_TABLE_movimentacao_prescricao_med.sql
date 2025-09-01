CREATE TABLE `movimentacao_prescricao_med` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_medicamento` int DEFAULT NULL,
  `cod_prescricao` int DEFAULT NULL,
  `dose` varchar(45) DEFAULT NULL,
  `apresentacao` varchar(45) DEFAULT NULL,
  `via_adm` varchar(45) DEFAULT NULL,
  `intervalo` varchar(45) DEFAULT NULL,
  `ini_imedi` varchar(45) DEFAULT NULL,
  `descricao` text,
  `tipo_prescricao` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;