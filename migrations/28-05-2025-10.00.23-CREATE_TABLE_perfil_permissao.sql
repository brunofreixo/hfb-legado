CREATE TABLE `perfil_permissao` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `codigo_perfil` int NOT NULL,
  `permissoes` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`codigo`),
  KEY `codigo_perfil` (`codigo_perfil`),
  CONSTRAINT `perfil_permissao_ibfk_1` FOREIGN KEY (`codigo_perfil`) REFERENCES `perfil` (`codigo`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=0 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
