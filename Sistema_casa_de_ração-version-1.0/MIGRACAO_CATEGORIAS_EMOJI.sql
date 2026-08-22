-- Adiciona emoji opcional às categorias existentes.
-- Execute este script no Supabase SQL Editor antes de criar categorias com emoji.

ALTER TABLE categorias
  ADD COLUMN IF NOT EXISTS emoji VARCHAR(10);

-- Preenche categorias conhecidas que ainda não possuem emoji.
UPDATE categorias
SET emoji = CASE slug
  WHEN 'racao' THEN '🍖'
  WHEN 'racoes' THEN '🍖'
  WHEN 'brinquedos' THEN '🧸'
  WHEN 'medicamentos' THEN '💊'
  WHEN 'acessorios' THEN '🦴'
  WHEN 'higiene' THEN '🧼'
  ELSE '🐾'
END
WHERE emoji IS NULL OR emoji = '';
