CREATE TABLE `zera_desfecho` (
  `codigo` INT NOT NULL AUTO_INCREMENT,
  `boletim` INT NULL,
  `data` VARCHAR(10) NULL,
  `hora` VARCHAR(5) NULL,
  `cod_usuario` INT NULL,
  `tipo` VARCHAR(15) NULL,
  PRIMARY KEY (`codigo`));
