CREATE TABLE `movimentacao_prescricao` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_usuario` int DEFAULT NULL,
  `cod_paciente` int DEFAULT NULL,
  `boletim` varchar(45) DEFAULT NULL,
  `cod_medicamento` int DEFAULT NULL,
  `dose` varchar(45) DEFAULT NULL,
  `apresentacao` varchar(50) DEFAULT NULL,
  `via_adm` varchar(45) DEFAULT NULL,
  `intervalo` varchar(45) DEFAULT NULL,
  `ini_imedi` varchar(45) DEFAULT NULL,
  `descricao` text,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;