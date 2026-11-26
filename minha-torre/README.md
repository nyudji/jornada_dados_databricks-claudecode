# minha-torre — Data App do Projeto Farol

Data App da Torre de Controle de Projetos, construído com **Databricks Apps (AppKit)**, React + TypeScript e Tailwind CSS. Consolida a visão de carteira de projetos e coloca um Agente de IA (Genie "Farol · Diretoria") à disposição do dono.

**Enabled plugins:**
- **Analytics** — execução de SQL contra Databricks SQL Warehouses
- **Genie** — Genie Chat embedado na aba "Perguntar"
- **Server** — servidor Express com arquivos estáticos e modo dev do Vite

---

## O que o app faz

Três abas navegáveis:

| Aba | Caminho | O que faz |
|---|---|---|
| Projetos em risco | `/` | SPI/CPI, farol, estouro previsto por projeto (dados da gold via SQL warehouse) |
| Simulador | `/simulador` | Cenários "e se" (adicionar gente, mudar escopo, ver impacto no SPI) |
| Perguntar | `/perguntar` | Genie Chat embedado — responde em português sobre o portfólio |

O Genie consome a metric view governada `lakehouse_vertice.gold.mv_projetos` e responde com números em reais (R$) e índices com 2 casas.

Decisões de aprovação tomadas no app são gravadas no Lakebase (Postgres) com usuário e horário.

---

## Pré-requisitos

- Node.js v22+ e npm
- Databricks CLI instalado e autenticado (`databricks auth login`)
- Acesso a um workspace Databricks com SQL Warehouse serverless e Genie habilitado

---

## Como rodar localmente

```bash
cd minha-torre

# 1. Instalar dependências
npm install

# 2. Copiar e ajustar variáveis de ambiente
cp .env.example .env
# Edite .env com DATABRICKS_WAREHOUSE_ID, DATABRICKS_GENIE_SPACE_ID etc.

# 3. Rodar em modo dev
npm run dev
```

---

## Deploy via Databricks CLI

```bash
# Autenticar (se ainda não fez)
databricks auth login --host https://seu-workspace.cloud.databricks.com

# Deploy do app (valida, builda, publica e inicia)
databricks apps deploy --profile dev
```

O `databricks.yml` declara dois recursos consumidos pelo app:

- `sql-warehouse` (CAN_USE) — consultas SQL do app
- `genie-space` (CAN_RUN) — alimenta a aba "Perguntar" com o Genie "Farol · Diretoria"

E o `app.yaml` mapeia esses recursos para variáveis de ambiente:

```yaml
env:
  - name: DATABRICKS_WAREHOUSE_ID
    valueFrom: sql-warehouse
  - name: DATABRICKS_GENIE_SPACE_ID
    valueFrom: genie-space
```

O app fica disponível em uma URL `*.databricksapps.com`. Na primeira visita, autorize o SSO.

---

## Estrutura do repositório

```
client/
  src/
    pages/
      projetos/    Projetos em risco (SPI/CPI, farol, estouro)
      simulador/   Simulador de cenários "e se"
      genie/       GeniePage — aba Perguntar com GenieChat
server/
  server.ts        Entry point — registra o plugin genie()
  routes/          Rotas da API
databricks.yml     Bundle: recursos sql-warehouse + genie-space, variáveis
app.yaml           Config do app: env mapeado dos recursos
.env.example       Exemplo de variáveis de ambiente
```

---

## Desenvolvido com

- [Databricks Apps](https://docs.databricks.com/en/apps/index.html) + AppKit
- React 19 + TypeScript + Tailwind CSS
- Databricks CLI para deploy e gerenciamento de recursos
