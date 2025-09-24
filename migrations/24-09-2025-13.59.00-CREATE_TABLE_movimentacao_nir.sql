CREATE TABLE `movimentacao_nir` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `cod_movimentacao` int DEFAULT NULL,
  `data` varchar(10) DEFAULT NULL,
  `hora` varchar(5) DEFAULT NULL,
  `cod_usuario` int DEFAULT NULL,
  `leito` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`codigo`)
)