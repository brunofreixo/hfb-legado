CREATE TABLE `permissao_pagina` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `codigo_permissao` int NOT NULL,
  `paginas_permitidas` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`codigo`),
  KEY `codigo_Permissao` (`codigo_permissao`),
  CONSTRAINT `permissao_pagina_ibfk_1` FOREIGN KEY (`codigo_permissao`) REFERENCES `permissao` (`codigo`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=0 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
