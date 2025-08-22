CREATE TABLE `movimentacao_prescricao` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_usuario` int DEFAULT NULL,
  `cod_movimentacao` int DEFAULT NULL,
  `cod_medicamento` int DEFAULT NULL,
  `dose` varchar(45) DEFAULT NULL,
  `apresentacao` varchar(45) DEFAULT NULL,
  `via_adm` varchar(45) DEFAULT NULL,
  `intervalo` varchar(45) DEFAULT NULL,
  `ini_imedi` varchar(45) DEFAULT NULL,
  `descricao` text,
  `data_solicitacao` varchar(10) DEFAULT NULL,
  `hora_solicitacao` varchar(5) DEFAULT NULL,
  `tipo_prescricao` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;