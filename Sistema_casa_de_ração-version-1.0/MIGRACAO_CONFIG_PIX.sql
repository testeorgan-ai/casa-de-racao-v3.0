-- Adiciona os dados do PIX à tabela de configurações da loja.
-- Execute no SQL Editor do Supabase antes de salvar o PIX pelo painel.

ALTER TABLE configuracoes
  ADD COLUMN IF NOT EXISTS pix_chave TEXT,
  ADD COLUMN IF NOT EXISTS pix_beneficiario VARCHAR(120),
  ADD COLUMN IF NOT EXISTS pix_cidade VARCHAR(80),
  ADD COLUMN IF NOT EXISTS pix_instrucoes TEXT;