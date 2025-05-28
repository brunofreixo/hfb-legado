CREATE TABLE `atendimento_fila_metadados` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) NOT NULL,
  `peso` int NOT NULL,
  `codigo_fila_pai` int DEFAULT NULL,
  `codigo_unidade_destino` int NOT NULL,
  `perfil_de_atendimento` int NOT NULL,
  `painel_de_acolhimento` tinyint(1) NOT NULL DEFAULT '1',
  `filas_destino` varchar(255) DEFAULT NULL COMMENT 'IDs das filas destino separados por vírgula (ex: "2,5,8")',
  `prefixo` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`codigo`),
  KEY `codigo_fila_pai` (`codigo_fila_pai`),
  KEY `codigo_unidade_destino` (`codigo_unidade_destino`),
  KEY `perfil_de_atendimento` (`perfil_de_atendimento`),
  CONSTRAINT `atendimento_fila_metadados_ibfk_1` FOREIGN KEY (`codigo_fila_pai`) REFERENCES `atendimento_fila_metadados` (`codigo`),
  CONSTRAINT `atendimento_fila_metadados_ibfk_2` FOREIGN KEY (`codigo_unidade_destino`) REFERENCES `unidades` (`codigo`),
  CONSTRAINT `atendimento_fila_metadados_ibfk_3` FOREIGN KEY (`perfil_de_atendimento`) REFERENCES `perfil` (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=0 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
