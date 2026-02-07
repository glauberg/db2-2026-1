# 🎓 Banco de Dados II - UniRN 2026.1

[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15+-blue.svg)](https://www.postgresql.org/)
[![DBeaver](https://img.shields.io/badge/DBeaver-Latest-orange.svg)](https://dbeaver.io/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Semestre](https://img.shields.io/badge/Semestre-2026.1-red.svg)]()

> Repositório oficial da disciplina Banco de Dados II do Centro Universitário UniRN.
> Contém estudos de caso, scripts SQL, materiais de apoio e exercícios práticos focados em **otimização de queries**, **modelagem avançada** e **segurança de dados**.

---

## 📚 Sobre a Disciplina

Este repositório centraliza todos os materiais práticos da disciplina Banco de Dados II, com foco em:

- ✅ **Otimização de Queries** (EXPLAIN ANALYZE, Índices, CTEs)
- ✅ **Modelagem Avançada** (Normalização, Denormalização, Particionamento)
- ✅ **Segurança** (Princípio do Menor Privilégio, Roles, Auditoria)
- ✅ **Performance Tuning** (Análise de planos de execução)
- ✅ **Boas Práticas** (SQL Standards, Clean Code em SQL)

---

## 🚀 Começando

### Pré-requisitos

Antes de começar, certifique-se de ter instalado:

- [PostgreSQL 15+](https://www.postgresql.org/download/)
- [DBeaver Community](https://dbeaver.io/download/) (ou outra IDE SQL)
- [Git](https://git-scm.com/downloads)
- Conhecimentos básicos de SQL (Banco de Dados I)

### Instalação Rápida
```bash
# 1. Clone o repositório
git clone https://github.com/SEU_USUARIO/bancodedados2-unirn.git

# 2. Entre no diretório
cd bancodedados2-unirn

# 3. Abra o DBeaver e crie uma conexão PostgreSQL
# Host: localhost
# Port: 5432
# Database: labdb
# User: seu_usuario
# Password: sua_senha

# 4. Execute o script de validação
# Abra o arquivo: ferramentas/validation_scripts/check_environment.sql
```

Para guia detalhado, consulte: [📖 SETUP.md](docs/SETUP.md)

---

## 📋 Atividades

### 🔴 Estudo de Caso 1002: "O Apagão do E-commerce"

**Objetivo:** Diagnosticar e corrigir problemas de performance e segurança em queries SQL.

**Tópicos:**
- Otimização de subconsultas correlacionadas
- CTEs (Common Table Expressions)
- EXPLAIN ANALYZE
- Princípio do Menor Privilégio
- Auditoria de acessos

**Status:** 🟢 Disponível

📂 [Acessar Atividade](atividades/estudo-caso-1002/README.md)

---

### 🟡 Próximas Atividades

- **Estudo de Caso 1003:** Índices e Performance (Em breve)
- **Estudo de Caso 1004:** Transações e Locks (Em breve)
- **Projeto Final:** Sistema Completo com Otimizações (Em breve)

---

## 🛠️ Recursos de Apoio

### Cheat Sheets

- [SQL Optimization Cheat Sheet](recursos/cheatsheets/sql_optimization.md)
- [EXPLAIN ANALYZE Guide](recursos/cheatsheets/explain_analyze.md)
- [Git Workflow para Estudantes](recursos/cheatsheets/git_workflow.md)

### Documentação Oficial

- [PostgreSQL Docs](https://www.postgresql.org/docs/)
- [DBeaver Wiki](https://github.com/dbeaver/dbeaver/wiki)
- [SQL Standard Reference](https://www.iso.org/standard/63555.html)

### Ferramentas Úteis

- [PGAdmin](https://www.pgadmin.org/) - Alternative GUI
- [pgcli](https://www.pgcli.com/) - CLI melhorada
- [Postbird](https://github.com/Paxa/postbird) - Cliente PostgreSQL leve

---

## 📊 Estrutura dos Estudos de Caso

Cada estudo de caso segue a metodologia **CDT (Contextualização, Diagnóstico e Transformação)**:
```
1. CONTEXTUALIZAÇÃO (O Problema)
   └─ Cenário real de negócio
   └─ Âncora de tensão (problema crítico)

2. DIAGNÓSTICO (A Investigação)
   └─ Análise técnica
   └─ Identificação de gargalos
   └─ Medição de impacto

3. TRANSFORMAÇÃO (A Solução)
   └─ Implementação de melhorias
   └─ Validação de resultados
   └─ Documentação de aprendizados
```

---

## 🎯 Como Usar Este Repositório

### Para Estudantes

1. **Clone o repositório** localmente
2. **Navegue até a atividade** desejada
3. **Leia o README.md** da atividade com atenção
4. **Execute os scripts** na ordem indicada
5. **Complete os entregáveis** conforme instruções
6. **Faça commit** do seu progresso
```bash
# Exemplo de workflow
git checkout -b atividade-1002-seu-nome
# ... trabalhe nos scripts ...
git add .
git commit -m "feat: completa análise de performance"
git push origin atividade-1002-seu-nome
```

### Para Monitores/Professores

- **Branch `main`**: Conteúdo público para alunos
- **Branch `solucoes`**: Gabaritos e respostas (privado)
- **Issues**: Para tirar dúvidas dos alunos
- **Pull Requests**: Para receber trabalhos (opcional)

---

## 🤝 Contribuindo

Encontrou um erro? Tem uma sugestão de melhoria?

1. Abra uma [Issue](https://github.com/SEU_USUARIO/bancodedados2-unirn/issues)
2. Ou faça um Pull Request

Veja o guia completo em: [CONTRIBUTING.md](docs/CONTRIBUTING.md)

---

## 📞 Contato e Suporte

- **Professor:** [Seu Nome]
- **Email:** professor@unirn.edu.br
- **Horário de Monitoria:** Segunda e Quarta, 14h-16h
- **Discord/Slack:** [Link do servidor]

---

## 📄 Licença

Este projeto está sob a licença MIT. Veja [LICENSE](LICENSE) para mais detalhes.

---

## 🌟 Estatísticas do Repositório

![GitHub stars](https://img.shields.io/github/stars/SEU_USUARIO/bancodedados2-unirn?style=social)
![GitHub forks](https://img.shields.io/github/forks/SEU_USUARIO/bancodedados2-unirn?style=social)
![GitHub issues](https://img.shields.io/github/issues/SEU_USUARIO/bancodedados2-unirn)

---

## 📅 Cronograma

| Semana | Data | Tópico | Atividade |
|--------|------|--------|-----------|
| 1-2 | 03/02 - 14/02 | Query Optimization | Estudo de Caso 1002 |
| 3-4 | 17/02 - 28/02 | Índices e Performance | Estudo de Caso 1003 |
| 5-6 | 03/03 - 14/03 | Transações e Locks | Estudo de Caso 1004 |
| ... | ... | ... | ... |

---

<div align="center">

**Desenvolvido com ❤️ para a turma de Banco de Dados II - UniRN 2026.1**

[⬆ Voltar ao topo](#-banco-de-dados-ii---unirn-20261)

</div>
