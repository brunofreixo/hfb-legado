CREATE TABLE `atendimento_movimentacoes` (
  `codigo_atendimento` varchar(255) NOT NULL,
  `codigo_movimentacao` int NOT NULL,
  PRIMARY KEY (`codigo_atendimento`,`codigo_movimentacao`),
  UNIQUE KEY `codigo_atendimento` (`codigo_atendimento`),
  UNIQUE KEY `codigo_movimentacao` (`codigo_movimentacao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
