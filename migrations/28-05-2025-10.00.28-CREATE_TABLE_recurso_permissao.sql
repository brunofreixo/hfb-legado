CREATE TABLE `recurso_permissao` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `codigo_perfil` int DEFAULT NULL,
  `codigo_recurso` int DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
