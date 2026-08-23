# 🔐 Guia de Segurança - PetShop Express

## ✅ O que foi feito

Suas chaves Supabase foram movidas para um arquivo de configuração seguro (`config.js`) que está:
- ✅ **Ignorado pelo Git** (não será versionado)
- ✅ **Protegido** (não exposto no código público)
- ✅ **Centralizado** (fácil de atualizar)

---

## 🚀 Próximos Passos

### 1️⃣ Copiar arquivo de configuração

```bash
# No Windows (PowerShell)
Copy-Item config.example.js config.js

# Ou manualmente:
# 1. Copie config.example.js
# 2. Renomeie para config.js
# 3. Abra e preencha com seus dados reais
```

### 2️⃣ Preencher dados em `config.js`

Abra o arquivo `config.js` e atualize os valores:

```javascript
const CONFIG = {
  // ⚠️ Supabase - Já está preenchido com valores atuais
  SUPABASE_URL: 'https://svryftctnjyhpwanzcgk.supabase.co',
  SUPABASE_KEY: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...',
  
  // 📞 Atualize o WhatsApp se necessário
  TELEFONE_WHATSAPP: '5513999999999',  // ← MUDE SE QUISER OUTRO
  
  // 🏪 Informações da loja (ATUALIZE!)
  NOME_LOJA: 'PetShop Express',
  EMAIL_SUPORTE: 'seu-email@petshop.com.br',  // ← MUDE
  HORARIO_ATENDIMENTO: 'Segunda à Sábado, 9h às 22h',
  
  // 📍 Localização
  CIDADE: 'Mongaguá',
  ESTADO: 'SP'
};
```

### 3️⃣ Criar o bucket de imagens no Supabase

O painel administrativo envia as imagens do banner e dos produtos para o Storage do Supabase. Antes de cadastrar imagens:

1. Abra o projeto correto no **Supabase Dashboard**.
2. Acesse **Storage** e clique em **New bucket**.
3. Crie um bucket com o nome exato:

```text
produtos-imagens
```

4. Marque o bucket como **público**.
5. Não é necessário criar subpastas. O sistema salva os arquivos diretamente na raiz do bucket com estes nomes:
   - `hero-<timestamp>.webp` para a imagem principal do site
   - `produto-<timestamp>.webp` para as imagens dos produtos

O nome do bucket precisa ser exatamente `produtos-imagens`, pois é o nome configurado no arquivo `admin.html`. Sem esse bucket, o cadastro ou a atualização de imagens apresentará erro.

### 4️⃣ Testar funcionamento

- Abra `index.html` no navegador → deve funcionar normalmente
- Abra `login.html` → deve fazer login normalmente
- Abra `admin.html` → deve abrir o painel normalmente
- No painel, teste o upload de uma imagem de banner e de um produto
- No site, teste criar uma conta de cliente e fazer login
- Faça um pedido logado e confirme o vínculo do cliente no banco

Se ver mensagem de erro **"arquivo config.js não encontrado"**, significa que você ainda não criou o arquivo.

### 5️⃣ Ativar o vínculo de clientes nos pedidos

Para salvar no pedido a conta do cliente autenticado, execute no SQL Editor do Supabase:

```sql
-- Arquivo: MIGRACAO_CLIENTES_AUTH.sql
ALTER TABLE pedidos
   ADD COLUMN IF NOT EXISTS cliente_user_id UUID REFERENCES auth.users(id);
```

O login do cliente é opcional. Quem não criar conta continua podendo comprar como visitante. O site salva o nome e o WhatsApp no cadastro e usa o `cliente_user_id` para identificar compras futuras.

Se a confirmação de e-mail estiver ativada no Supabase Auth, o cliente deverá confirmar o e-mail antes do primeiro login.

### 6️⃣ Preparar a tabela de pedidos para o checkout atual

Se aparecer uma mensagem informando que o pedido não pôde ser salvo, execute o arquivo `MIGRACAO_PEDIDOS_COMPLETA.sql` no SQL Editor do mesmo projeto Supabase configurado no `config.js` do site.

Essa migração adiciona os campos de pagamento, dados complementares do endereço e vínculo do cliente. Ela também cria a permissão de `INSERT` necessária para pedidos feitos por visitantes.

Não execute o SQL em outro projeto Supabase. O site publicado usa o projeto definido em `SUPABASE_URL` no `config.js` da pasta publicada.

---

## 🔒 Boas Práticas de Segurança

### ✅ FAÇA:
- ✅ Mantenha `config.js` apenas localmente
- ✅ Atualize as chaves Supabase regularmente
- ✅ Use senhas fortes no banco de dados
- ✅ Restrinja acesso ao painel admin
- ✅ Faça backup dos dados regularmente

### ❌ NÃO FAÇA:
- ❌ Não compartilhe `config.js` com ninguém
- ❌ Não versione `config.js` no GitHub
- ❌ Não coloque chaves nos HTMLs (use apenas CONFIG)
- ❌ Não deixe dados sensíveis em localStorage
- ❌ Não compartilhe a chave Supabase publicamente

---

## 🛡️ Mudança de Chaves

Se suas chaves foram vazadas ou comprometidas:

1. **No Supabase Dashboard:**
   - Gere novas chaves
   - Revogue chaves antigas

2. **Atualize `config.js`:**
   - Copie a nova chave
   - Salve e teste

3. **Redeploy:**
   - Se usar hosting, faça deploy da atualização

---

## 📞 Telefone Editável pelo Admin

Agora você pode trocar o telefone WhatsApp:

1. Vá ao painel admin
2. Abra aba "Promoções" 
3. **Depois de implementarmos:** você poderá editar telefone lá
4. Salve alterações

*(Essa funcionalidade será adicionada na próxima atualização)*

---

## 📊 Status de Segurança

| Item | Status | Prioridade |
|------|--------|-----------|
| Chaves Supabase | ✅ Seguras em config.js | Crítica |
| .gitignore | ✅ Criado | Alta |
| Validação de entrada | ⏳ Próxima | Alta |
| Rate limiting | ⏳ Próxima | Média |
| HTTPS | ⏳ Próxima | Alta |

---

## ❓ FAQ

**P: E se eu der upload pro GitHub?**
R: Relaxe! `.gitignore` impede que `config.js` seja versionado. Mesmo se cometer erro, está protegido.

**P: Posso usar variáveis de ambiente?**
R: Para Front-end puro (HTML/JS), não. Mas se usar Node.js/build tool, sim!

**P: A chave Supabase é segura assim?**
R: É uma chave pública (anon), é segura. A chave privada deve ficar no backend.

**P: Como mudo o telefone no código?**
R: Agora é fácil! Edite `config.js` e pronto. Não precisa alterar 3 HTMLs.

---

## 🎉 Melhorias Implementadas

✅ Segurança - Chaves centralizadas e protegidas
⏳ Sistema de Cupons (próxima)
⏳ Avaliações de produtos (próxima)
⏳ Histórico de pedidos (próxima)
⏳ Quick Wins (próxima)

