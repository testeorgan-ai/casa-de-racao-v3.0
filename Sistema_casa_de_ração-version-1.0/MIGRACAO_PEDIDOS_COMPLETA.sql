-- Execute este arquivo no SQL Editor do mesmo projeto Supabase usado pelo config.js do site.
-- Ele prepara a tabela pedidos para o checkout atual.

ALTER TABLE pedidos
  ADD COLUMN IF NOT EXISTS forma_pagamento VARCHAR(30) NOT NULL DEFAULT 'whatsapp',
  ADD COLUMN IF NOT EXISTS status_pagamento VARCHAR(30) NOT NULL DEFAULT 'pendente',
  ADD COLUMN IF NOT EXISTS id_cobranca VARCHAR(100),
  ADD COLUMN IF NOT EXISTS pix_copia_cola TEXT,
  ADD COLUMN IF NOT EXISTS pix_qr_code TEXT,
  ADD COLUMN IF NOT EXISTS data_pagamento TIMESTAMP,
  ADD COLUMN IF NOT EXISTS data_expiracao_pix TIMESTAMP,
  ADD COLUMN IF NOT EXISTS endereco_complemento VARCHAR(150),
  ADD COLUMN IF NOT EXISTS endereco_referencia VARCHAR(200),
  ADD COLUMN IF NOT EXISTS cliente_user_id UUID REFERENCES auth.users(id);

CREATE INDEX IF NOT EXISTS idx_pedidos_status_pagamento ON pedidos(status_pagamento);
CREATE INDEX IF NOT EXISTS idx_pedidos_cliente_user_id ON pedidos(cliente_user_id);

-- Se o RLS estiver ativo, permite que visitantes enviem pedidos pelo checkout público.
DROP POLICY IF EXISTS "Permitir inserir pedidos publicos" ON pedidos;
CREATE POLICY "Permitir inserir pedidos publicos"
  ON pedidos FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);
