CREATE TABLE `atendimento_configuracoes` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `nome_atendimento` varchar(255) NOT NULL,
  `cod_fila` int NOT NULL,
  PRIMARY KEY (`codigo`),
  KEY `cod_fila` (`cod_fila`),
  CONSTRAINT `atendimento_configuracoes_ibfk_1` FOREIGN KEY (`cod_fila`) REFERENCES `atendimento_fila_metadados` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
