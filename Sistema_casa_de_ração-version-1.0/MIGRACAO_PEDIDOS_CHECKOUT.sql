-- Adiciona dados complementares usados pelo checkout.

ALTER TABLE pedidos
  ADD COLUMN IF NOT EXISTS endereco_complemento VARCHAR(150),
  ADD COLUMN IF NOT EXISTS endereco_referencia VARCHAR(200);