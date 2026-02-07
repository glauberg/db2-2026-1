# 🔴 Estudo de Caso 1002: O Apagão do E-commerce

> **Disciplina:** Banco de Dados II - UniRN 2026.1  
> **Tópicos:** Query Optimization, EXPLAIN ANALYZE, Segurança  
> **Dificuldade:** ⭐⭐⭐ Intermediário  
> **Tempo Estimado:** 2-3 horas

---

## 📖 Contextualização

Você foi contratado para assumir o banco de dados de um E-commerce que sofreu uma **falha crítica** durante a Black Friday. O sistema travou completamente, causando:

- 💰 **R$ 500.000** em vendas perdidas
- 😡 **15.000 clientes** frustrados
- 📉 **3 horas** de downtime total
- 🚨 **Dados críticos** apagados por acidente

### O Diagnóstico Inicial

Dois erros fatais foram identificados:

1. **🐌 A Trava de Performance:** Query com subconsultas ineficientes que travou o banco
2. **🔓 A Brecha de Segurança:** Aplicação conectada com usuário SUPERUSER

---

## 🎯 Objetivos de Aprendizagem

Ao completar esta atividade, você será capaz de:

- ✅ Diagnosticar gargalos de performance usando EXPLAIN ANALYZE
- ✅ Otimizar queries com CTEs e JOINs explícitos
- ✅ Identificar e corrigir falhas de segurança (privilégios excessivos)
- ✅ Calcular o impacto real de otimizações (tempo e custo)
- ✅ Aplicar princípios de SQL moderno (SQL-92)

---

## 📂 Estrutura de Arquivos
```
estudo-caso-1002/
├── README.md                          # Este arquivo
├── enunciado.pdf                      # Enunciado completo (para impressão)
│
├── 📁 scripts/
│   ├── 01_criacao_banco.sql          # Cria estrutura do banco labdb
│   ├── 02_seeding.sql                 # Popula com 100.000 registros
│   ├── 03_teste_nao_otimizado.sql    # Query problemática (O "Monstro")
│   └── 04_teste_otimizado.sql        # Query otimizada (A Solução)
│
├── 📁 assets/
│   ├── mer_diagrama.png               # Diagrama ER do banco
│   └── explain_exemplo.png            # Exemplo de EXPLAIN ANALYZE
│
└── 📁 templates/
    ├── relatorio_template.docx        # Template do relatório
    └── planilha_comparativa.xlsx      # Template da planilha
```

---

## 🚀 Começando

### Pré-requisitos

- PostgreSQL 16+ instalado
- DBeaver configurado
- ~500MB de espaço em disco
- 15-30 minutos para povoamento inicial

### Passo a Passo

#### 1️⃣ **Criação do Banco de Dados**
```bash
# Abra o DBeaver
# Crie uma nova conexão PostgreSQL (se ainda não tiver)
# Abra: scripts/01_criacao_banco.sql
# Execute: Ctrl+Enter
```

**✅ Validação:**
```sql
SELECT tablename FROM pg_tables WHERE schemaname = 'public';
```

Deve retornar: `clientes`, `fornecedores`, `produtos`, `pedidos`, `itens_pedido`

---

#### 2️⃣ **Povoamento do Banco (Seeding)**
```bash
# Abra: scripts/02_seeding.sql
# Execute: Ctrl+Enter
# ⏱️ Aguarde: ~15-30 segundos
```

**✅ Validação:**
```sql
SELECT 
    (SELECT COUNT(*) FROM clientes) AS clientes,
    (SELECT COUNT(*) FROM itens_pedido) AS itens;
```

Deve retornar: `clientes: 5000`, `itens: 100000`

---

#### 3️⃣ **Teste 01: Query Não Otimizada (O "Monstro")**
```bash
# Abra: scripts/03_teste_nao_otimizado.sql
# Execute: Ctrl+Enter
# Vá na aba "Execution Plan"
# 📝 ANOTE o "Execution Time"
```

**Tempo Esperado:** ~600-700ms

---

#### 4️⃣ **Teste 02: Query Otimizada (A Solução)**
```bash
# Abra: scripts/04_teste_otimizado.sql
# Execute: Ctrl+Enter
# Vá na aba "Execution Plan"
# 📝 ANOTE o "Execution Time"
```

**Tempo Esperado:** ~130-150ms

---

## 📊 Análise Comparativa

### Tabela para Preenchimento

| Métrica | Teste 01 | Teste 02 | Ganho |
|---------|----------|----------|-------|
| **Execution Time** | _____ ms | _____ ms | _____ % |
| **Planning Time** | _____ ms | _____ ms | _____ % |
| **SubPlans Encontrados** | _____ | _____ | - |

### Cálculo do Ganho
```
Ganho (%) = ((Tempo_Original - Tempo_Otimizado) / Tempo_Original) × 100
```

**Exemplo Real:**
```
Ganho = ((647 - 137) / 647) × 100 = 78.7%
```

---

## 🔍 Investigação Guiada

### Parte 1: Análise de Performance

#### Questão 1: Identificando SubPlans

No plano de execução do **Teste 01**, procure por:
```
SubPlan 1
  -> Aggregate
       -> Seq Scan on produtos p2

SubPlan 2
  -> Index Scan on fornecedores f2
```

**❓ Questão:** Quantos SubPlans você encontrou?
```
Resposta: _________
```

**💡 Dica:** SubPlans são subconsultas executadas repetidamente (custoso!)

---

#### Questão 2: Nested Loop vs Hash Join

Compare os tipos de JOIN usados:

**Teste 01:**
```
Nested Loop  (cost=XXX..YYY rows=ZZZ)
```

**Teste 02:**
```
Hash Join  (cost=XXX..YYY rows=ZZZ)
```

**❓ Questão:** Qual algoritmo de JOIN é mais eficiente para grandes volumes?
```
[ ] Nested Loop
[ ] Hash Join
[ ] Depende do caso
```

---

### Parte 2: Análise de Segurança

#### Questão 3: Auditoria de Usuários

Execute:
```sql
SELECT current_user, session_user;
```

**❓ Questão:** Qual usuário você está usando?
```
Resposta: _________
```

---

#### Questão 4: Teste de Privilégios

Execute:
```sql
CREATE TABLE hack_teste (id SERIAL);
```

**Resultado:**
- [ ] ✅ Tabela criada (PROBLEMA DE SEGURANÇA!)
- [ ] ❌ Erro de permissão (CORRETO!)

Se criou, limpe:
```sql
DROP TABLE hack_teste;
```

**💡 Princípio do Menor Privilégio:**
> Aplicações devem ter APENAS os privilégios necessários:
> SELECT, INSERT, UPDATE, DELETE — NUNCA CREATE, DROP, SUPERUSER!

---

## 📦 Entregáveis

### 1. Planilha Comparativa

Use o template: `templates/planilha_comparativa.xlsx`

**Conteúdo:**
- Tempos de execução (Teste 01 e 02)
- Cálculo de ganho percentual
- Print dos planos de execução
- Análise de custo por operação

---

### 2. Relatório Técnico (1-2 páginas)

Use o template: `templates/relatorio_template.docx`

**Estrutura:**

#### Seção 1: Identificação dos Problemas
- Quais foram os 2 problemas encontrados?
- Por que causam lentidão/insegurança?

#### Seção 2: Análise Técnica
- Quantos SubPlans foram encontrados no Teste 01?
- Qual foi o ganho de performance (%)
- Qual o impacto financeiro? (use cálculo de execuções/dia)

#### Seção 3: Recomendações
- Como corrigir os problemas?
- Que boas práticas aplicar daqui em diante?

---

### 3. Scripts Executados

Todos os 4 scripts devem estar salvos e funcionando:

- ✅ `01_criacao_banco.sql`
- ✅ `02_seeding.sql`
- ✅ `03_teste_nao_otimizado.sql`
- ✅ `04_teste_otimizado.sql`

---

## 🎓 Critérios de Avaliação

| Critério | Peso | Descrição |
|----------|------|-----------|
| **Execução dos Scripts** | 20% | Todos funcionaram corretamente |
| **Análise de Performance** | 30% | Identificou problemas e calculou ganhos |
| **Análise de Segurança** | 20% | Identificou falha de privilégios |
| **Relatório Técnico** | 20% | Explicações claras e corretas |
| **Apresentação** | 10% | Organização e clareza |

**Nota Mínima:** 7.0  
**Prazo:** Conforme calendário acadêmico

---

## 💡 Dicas para Sucesso

### ✅ Faça

- Leia TODO o enunciado antes de começar
- Execute os scripts na ordem correta
- Anote os tempos com precisão
- Tire prints dos planos de execução
- Explique com suas próprias palavras

### ❌ Evite

- Copiar/colar explicações da internet
- Pular a validação após cada etapa
- Modificar os scripts sem entender
- Deixar para última hora

---

## 🆘 Precisa de Ajuda?

### Problemas Comuns

**1. Erro: "relation does not exist"**
```
Solução: Você esqueceu de executar o script 01_criacao_banco.sql
```

**2. Seeding muito lento (>5 minutos)**
```
Solução: Verifique se PostgreSQL está configurado corretamente
Ajuste: shared_buffers e work_mem no postgresql.conf
```

**3. Execution Time muito diferente do esperado**
```
Solução: Normal! Depende do hardware. O importante é o GANHO PERCENTUAL.
```

### Onde Pedir Ajuda

- 💬 [Abra uma Issue no GitHub](../../issues)
- 📧 Email: professor@unirn.edu.br
- 🕐 Monitoria: Segunda/Quarta 14h-16h

---

## 📚 Material Complementar

### Leituras Recomendadas

- [PostgreSQL Query Optimization](https://www.postgresql.org/docs/current/performance-tips.html)
- [Understanding EXPLAIN](https://www.postgresql.org/docs/current/using-explain.html)
- [Database Security Best Practices](https://www.postgresql.org/docs/current/user-manag.html)

### Vídeos

- [EXPLAIN ANALYZE Explained](https://www.youtube.com/watch?v=...)
- [SQL Optimization Techniques](https://www.youtube.com/watch?v=...)

---

## 🏆 Bônus (Opcional)

Quer ir além? Tente estas melhorias:

### Nível 1: Índices
```sql
-- Crie índices e veja o impacto
CREATE INDEX idx_produtos_categoria ON produtos(categoria);
CREATE INDEX idx_clientes_cidade ON clientes(cidade);

-- Re-execute os testes e compare
```

### Nível 2: Análise Estatística
```sql
-- Atualize estatísticas do banco
ANALYZE;

-- Verifique cardinalidade das tabelas
SELECT 
    relname, 
    n_tup_ins, 
    n_tup_upd, 
    n_tup_del 
FROM pg_stat_user_tables;
```

### Nível 3: Criação de View Otimizada
```sql
-- Crie uma view materializada
CREATE MATERIALIZED VIEW vw_clientes_vip AS
WITH media_eletronicos AS (...)
SELECT ...;
```

---

<div align="center">

**📌 Importante:** Este estudo de caso faz parte da avaliação contínua.  
Leia atentamente e siga todas as instruções!

[⬆ Voltar ao Sumário](#-estudo-de-caso-1002-o-apagão-do-e-commerce)

</div>
