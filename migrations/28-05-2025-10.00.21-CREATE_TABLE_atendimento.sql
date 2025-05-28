CREATE TABLE `atendimento` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_atendimento` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `cod_paciente` int DEFAULT NULL,
  `data` varchar(10) NOT NULL,
  `hora` varchar(8) NOT NULL,
  `cod_fila_atual` int NOT NULL,
  `status_na_fila` int NOT NULL DEFAULT '1',
  `justificativa` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`codigo`),
  UNIQUE KEY `atendimento_cod_at_cod_pa_fila_status` (`cod_atendimento`,`cod_paciente`,`cod_fila_atual`,`status_na_fila`),
  KEY `idx_cod_atendimento` (`cod_atendimento`),
  KEY `atendimento_atendimento_fila_metadados_FK` (`cod_fila_atual`),
  KEY `atendimento_atendimento_status_FK` (`status_na_fila`),
  CONSTRAINT `atendimento_atendimento_fila_metadados_FK` FOREIGN KEY (`cod_fila_atual`) REFERENCES `atendimento_fila_metadados` (`codigo`) ON DELETE RESTRICT,
  CONSTRAINT `atendimento_atendimento_status_FK` FOREIGN KEY (`status_na_fila`) REFERENCES `atendimento_status` (`codigo`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=0 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;