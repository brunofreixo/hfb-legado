ALTER TABLE `movimentacao_nir` 
ADD COLUMN `data_contato` VARCHAR(10) NULL AFTER `leito`,
ADD COLUMN `hora_contato` VARCHAR(5) NULL AFTER `data_contato`,
ADD COLUMN `nome_contato` VARCHAR(255) NULL AFTER `hora_contato`,
ADD COLUMN `justificativa` TEXT NULL AFTER `nome_contato`;