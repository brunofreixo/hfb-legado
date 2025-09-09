ALTER TABLE `hfbmovimentacao`.`movimentacao_evolucao` 
ADD COLUMN `data_ativo` VARCHAR(10) NULL AFTER `status`,
ADD COLUMN `hora_ativo` VARCHAR(5) NULL AFTER `data_ativo`,
ADD COLUMN `cod_usuario_ativo` INT NULL AFTER `hora_ativo`,
CHANGE COLUMN `status` `status` VARCHAR(3) NULL DEFAULT NULL ;
