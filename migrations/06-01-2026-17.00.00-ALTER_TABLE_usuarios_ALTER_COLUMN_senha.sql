-- ========================================
-- MIGRAÇÃO: Aumenta tamanho do campo senha
-- ========================================
-- 
-- Motivo: BCrypt gera hashes de 60 caracteres
--         MD5 gera hashes de 32 caracteres
--         Campo atual está com VARCHAR(50)
-- 
-- Data: 06/01/2026
-- ========================================

-- Altera tamanho do campo senha para suportar BCrypt (60 chars)
ALTER TABLE usuarios 
MODIFY COLUMN senha VARCHAR(100) NOT NULL 