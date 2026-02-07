# 🛠️ Guia de Configuração do Ambiente

## Instalação do PostgreSQL

### Windows

1. Baixe o instalador: https://www.postgresql.org/download/windows/
2. Execute e siga o wizard:
   - Senha do postgres: anote com segurança!
   - Porta: 5432 (padrão)
   - Locale: Portuguese_Brazil
3. Marque "pgAdmin 4" na instalação

### macOS
```bash
# Usando Homebrew
brew install postgresql@15

# Iniciar serviço
brew services start postgresql@15
```

### Linux (Ubuntu/Debian)
```bash
# Atualizar repositórios
sudo apt update

# Instalar PostgreSQL
sudo apt install postgresql postgresql-contrib

# Iniciar serviço
sudo systemctl start postgresql
sudo systemctl enable postgresql
```

---

## Instalação do DBeaver

1. Acesse: https://dbeaver.io/download/
2. Baixe a versão Community (gratuita)
3. Instale seguindo o wizard padrão
4. Na primeira execução, pode pular o registro

---

## Configuração da Conexão

### 1. Abra o DBeaver

### 2. Crie Nova Conexão
```
Menu: Database → New Database Connection
Ou: Ctrl+Shift+N
```

### 3. Selecione PostgreSQL

### 4. Preencha os dados:
```
Host: localhost
Port: 5432
Database: postgres (inicialmente)
Username: postgres (ou seu usuário)
Password: [sua senha]
```

### 5. Teste a Conexão
```
Clique em "Test Connection"
Se aparecer "Connected", está OK!
```

### 6. Crie o Banco labdb
```sql
CREATE DATABASE labdb;
```

### 7. Reconecte apontando para labdb
```
Edite a conexão e mude Database para: labdb
```

---

## Validação do Ambiente

Execute este script para validar:
```sql
-- Versão do PostgreSQL
SELECT version();

-- Deve ser 15.x ou superior
-- Exemplo: PostgreSQL 15.3 on x86_64-pc-linux-gnu

-- Bancos disponíveis
SELECT datname FROM pg_database;

-- Deve incluir: labdb

-- Usuário atual
SELECT current_user;

-- Extensões disponíveis
SELECT * FROM pg_available_extensions 
WHERE name IN ('uuid-ossp', 'pg_stat_statements');
```

---

## Troubleshooting

### Problema: "Connection refused"

**Causa:** PostgreSQL não está rodando

**Solução Windows:**
```
Services → PostgreSQL → Start
```

**Solução Linux:**
```bash
sudo systemctl start postgresql
```

---

### Problema: "authentication failed"

**Causa:** Senha incorreta

**Solução:** Resetar senha do postgres

**Windows:**
```
1. Localize: C:\Program Files\PostgreSQL\15\data\pg_hba.conf
2. Mude: md5 para trust
3. Reinicie PostgreSQL
4. Conecte sem senha e execute:
   ALTER USER postgres PASSWORD 'nova_senha';
5. Reverta pg_hba.conf para md5
```

**Linux:**
```bash
sudo -u postgres psql
ALTER USER postgres PASSWORD 'nova_senha';
\q
```

---

### Problema: DBeaver lento

**Causa:** Configuração padrão limitada

**Solução:**
```
Window → Preferences → Memory
Increase Heap Size: 2048 MB
```

---

## Próximos Passos

✅ Ambiente configurado? Vá para: [Estudo de Caso 1002](../atividades/estudo-caso-1002/README.md)
