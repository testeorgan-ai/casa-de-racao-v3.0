/**
 * 🔐 CONFIGURAÇÃO SEGURA DA LOJA
 * 
 * IMPORTANTE: Este arquivo é ignorado pelo Git (.gitignore)
 * Nunca compartilhe este arquivo com ninguém!
 */

const CONFIG = {
  // ⚠️ Supabase - Suas chaves de acesso
  SUPABASE_URL: 'https://ceqmzahrfokuegndxgzc.supabase.co',
  SUPABASE_KEY: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNlcW16YWhyZm9rdWVnbmR4Z3pjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODcyMzYxMjQsImV4cCI6MjEwMjgxMjEyNH0.Uslfd-gTDEw1EgjA9Me6mFBLPXKCsvF_S9rHQgVf68w',
  
  // 📞 WhatsApp - Número para contato (apenas números)
  TELEFONE_WHATSAPP: '5513992074922',
  
  // 🏪 Informações da Loja
  NOME_LOJA: 'PetShop Express',
  EMAIL_SUPORTE: 'suporteOfc@petshop.com.br',
  HORARIO_ATENDIMENTO: 'Segunda à Sábado, 9h às 22h',
  
  // 📍 Localização
  CIDADE: 'Mongaguá',
  ESTADO: 'SP'
};

// Não remova esta linha - permite uso em scripts
if (typeof module !== 'undefined' && module.exports) {
  module.exports = CONFIG;
}
