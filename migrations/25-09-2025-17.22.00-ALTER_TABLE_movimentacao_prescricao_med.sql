ALTER TABLE `movimentacao_prescricao_med`
  ADD COLUMN `medida` VARCHAR(25) NULL AFTER `dose`,
  CHANGE COLUMN `cod_prescricao` `cod_prescricao` INT NULL DEFAULT NULL AFTER `codigo`,
  CHANGE COLUMN `apresentacao` `apresentacao` VARCHAR(45) NULL DEFAULT NULL AFTER `cod_medicamento`,
  CHANGE COLUMN `tipo_prescricao` `tipo_prescricao` VARCHAR(15) NULL DEFAULT NULL AFTER `ini_imedi`;
