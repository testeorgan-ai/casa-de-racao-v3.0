-- Adiciona os campos necessários para registrar a forma e o status do pagamento.
-- Execute este script no Supabase SQL Editor antes de usar a nova opção de pagamento.

ALTER TABLE pedidos
  ADD COLUMN IF NOT EXISTS forma_pagamento VARCHAR(30) NOT NULL DEFAULT 'whatsapp',
  ADD COLUMN IF NOT EXISTS status_pagamento VARCHAR(30) NOT NULL DEFAULT 'pendente',
  ADD COLUMN IF NOT EXISTS id_cobranca VARCHAR(100),
  ADD COLUMN IF NOT EXISTS pix_copia_cola TEXT,
  ADD COLUMN IF NOT EXISTS pix_qr_code TEXT,
  ADD COLUMN IF NOT EXISTS data_pagamento TIMESTAMP,
  ADD COLUMN IF NOT EXISTS data_expiracao_pix TIMESTAMP;

CREATE INDEX IF NOT EXISTS idx_pedidos_status_pagamento ON pedidos(status_pagamento);