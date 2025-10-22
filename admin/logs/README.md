# 📋 Sistema de Logs - HFBWeb Movimentação

## 🚀 **Acesso ao Sistema**

### **URLs de Acesso:**
```
Painel Admin:     http://seu-servidor/admin/
Sistema de Logs:  http://seu-servidor/admin/logs/
```

### **Estrutura de Pastas:**
```
HFBWeb_Movimentacao_ASP/
├── admin/
│   ├── index.asp           → Painel administrativo principal
│   └── logs/
│       ├── index.asp       → Interface de logs integrada
│       ├── index.html      → Interface standalone
│       ├── web.config      → Configurações IIS
│       └── .htaccess       → Configurações Apache
```

## 🔒 **Segurança**

### **Configuração de Acesso:**
- ✅ Acesso direto via IIS (sem autenticação complexa)
- ✅ Headers de segurança básicos
- ✅ Integração com ambiente IIS + Nginx
- ✅ Configurações simplificadas

### **Ambiente:**
- **IIS:** Hospeda a interface ASP
- **Nginx:** Proxy para API Node.js
- **Configuração:** Via environment.asp e environment_local.xml

## 🛠️ **Configurações no IIS**

### **Permissões necessárias:**
1. **Acesso a diretórios pai** - ✅ Habilitado
2. **Execução de ASP** - ✅ Necessário
3. **Leitura de arquivos** - ✅ Para logs
4. **Headers customizados** - ✅ Para SSE

### **MIME Types:**
- `.log` → `text/plain`
- `.asp` → Executável

## 📡 **Integração com API Node.js**

### **Configuração no environment_local.xml:**
```xml
<NodeJS>
    <LogsEndpoint>http://localhost:3000</LogsEndpoint>
</NodeJS>
```

### **Endpoints da API:**
- `GET /api/logs` - Lista arquivos
- `GET /api/logs/stats` - Estatísticas
- `GET /api/logs/live` - Tempo real (SSE)
- `GET /api/logs/:file/content` - Conteúdo
- `GET /api/logs/:file/download` - Download
- `DELETE /api/logs/:file/clear` - Limpar

## 🎯 **Funcionalidades**

### **Interface Web:**
- 📊 Dashboard com estatísticas
- 🔍 Filtros por nível (ERROR, WARN, INFO, DEBUG)
- 🔎 Busca por texto
- ⏱️ Visualização em tempo real
- 📥 Download de arquivos
- 🗑️ Limpeza com backup automático

### **Recursos Técnicos:**
- 🔄 Auto-refresh das estatísticas
- 📱 Interface responsiva
- 🎨 Tema escuro para logs
- 🚀 Server-Sent Events para tempo real
- 💾 Gestão automática de arquivos

## 🔧 **Solução de Problemas**

### **Erro de Conexão:**
1. Verificar se o servidor Node.js está rodando na porta 3000
2. Confirmar URL no `environment_local.xml`
3. Verificar CORS no backend Node.js

### **Problemas de Acesso:**
1. Verificar se o IIS está rodando
2. Confirmar configurações no web.config
3. Verificar permissões da pasta admin/logs/

### **Problemas no IIS:**
1. Verificar permissões da pasta `admin/logs/`
2. Confirmar que o ASP está habilitado
3. Verificar se não há conflitos com configurações globais
4. Remover web.config local se houver erro 500.19

## 📞 **Suporte**

Para suporte técnico, consulte:
- Logs do sistema: `logs/error.log`
- Health check: `../healthcheck.asp`
- Configurações: `../environment.asp`

---

**🎉 Sistema implementado com sucesso!** 

Acesse: `http://seu-servidor/admin/logs/` para começar a usar.