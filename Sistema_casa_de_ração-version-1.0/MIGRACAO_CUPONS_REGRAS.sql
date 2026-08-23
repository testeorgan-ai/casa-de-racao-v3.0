-- Adiciona regras opcionais para cupons existentes.
-- Execute no Supabase SQL Editor antes de usar validade ou compra mínima.

ALTER TABLE cupons
  ADD COLUMN IF NOT EXISTS valor_minimo DECIMAL(10, 2) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS data_expiracao DATE;