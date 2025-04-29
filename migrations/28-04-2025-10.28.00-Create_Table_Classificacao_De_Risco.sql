-- hfbmovimentacao.classificacao_de_risco definição
CREATE TABLE `classificacao_de_risco` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `corhexadecimal` varchar(7) DEFAULT NULL,
  `tempo_maximo_minutos` int NOT NULL,
  `peso` int NOT NULL,
  PRIMARY KEY (`codigo`)
)