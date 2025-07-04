ALTER TABLE `movimentacao_boletim` 
ADD COLUMN `data_ativo` VARCHAR(10) NULL AFTER `ativo`,
ADD COLUMN `hora_ativo` VARCHAR(5) NULL AFTER `data_ativo`,
ADD COLUMN `cod_usuario_ativo` INT NULL AFTER `hora_ativo`;