CREATE TABLE `usuarios` (
  `codigo` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `usuario` varchar(30) DEFAULT NULL,
  `senha` varchar(50) DEFAULT NULL,
  `avatar` int DEFAULT NULL,
  `adm` varchar(1) DEFAULT NULL,
  `acesso` tinyint DEFAULT NULL,
  `coren` varchar(45) DEFAULT NULL,
  `crm` varchar(45) DEFAULT NULL,
  `cpf` varchar(45) DEFAULT NULL,
  `codigo_perfil` int DEFAULT NULL,
  `codigo_especializacao` int DEFAULT NULL,
  `registro_conselho` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=0 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;