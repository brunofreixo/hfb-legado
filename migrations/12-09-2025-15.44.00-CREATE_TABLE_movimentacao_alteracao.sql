CREATE TABLE `movimentacao_alteracao` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_movimentacao` int DEFAULT NULL,
  `classificacao` varchar(30) DEFAULT NULL,
  `cod_usuario` int DEFAULT NULL,
  `data` varchar(10) DEFAULT NULL,
  `hora` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
SELECT * FROM hfbmovimentacao.movimentacoes;