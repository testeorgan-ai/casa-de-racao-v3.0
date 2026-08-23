-- Vincula pedidos às contas de clientes do Supabase Auth.
-- Compras como visitante continuam permitidas: cliente_user_id pode ser NULL.

ALTER TABLE pedidos
  ADD COLUMN IF NOT EXISTS cliente_user_id UUID REFERENCES auth.users(id);

CREATE INDEX IF NOT EXISTS idx_pedidos_cliente_user_id
  ON pedidos(cliente_user_id);