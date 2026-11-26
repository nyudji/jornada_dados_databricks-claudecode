# Resumo da sessão — Prompt 2: Genie Agent "Farol · Diretoria"

**Data:** 25/11/2026 | **Perfil:** dev | **Workspace:** <SEU_WORKSPACE>

---

## O que foi entregue

### 1. Metric view governada — `lakehouse_vertice.gold.mv_projetos`
Criada via `scripts/run_sql.py src/metricas/metricas.sql --profile dev`.
Métricas: SPI, CPI, EAC, estouro_previsto, margem_projetada, atraso_projetado_medio_dias,
projetos_em_risco, projetos_criticos, projetos_melancia.
Filtro: `status = 'em_andamento'` (concluídos nunca entram em risco nem no estouro).

### 2. Job `vertice_farol` — nova tarefa `metricas_governadas`
Recria `mv_projetos` toda segunda às 6h. Depende de `testes_de_qualidade` + `status_com_ia`.
Schedule: paused (dev).

### 3. Genie Agent "Farol · Diretoria" — publicado
- `resources/genie.genie_space.yml` + `resources/farol.geniespace.json` (gerado por `scripts/gerar_genie.py`)
- 5 tabelas fonte: `fato_projeto_semana`, `projeto_situacao_atual`, `status_estruturado`,
  `utilizacao_pessoa_semana`, `silver.entregas_fornecedor`
- 1 metric view: `mv_projetos`
- 4 perguntas de exemplo, 10 exemplos question→SQL
- 8 instruções de negócio (hoje = 16/10/2026, regras de corte SPI/CPI, SPI acumulado,
  melancia, gente parada, change freeze, fornecedores)
- Deploy: `databricks bundle deploy --profile dev` → `genie_spaces.genie_farol`
  (space_id: `<SEU_GENIE_SPACE_ID>`, warehouse: `<SEU_WAREHOUSE_ID>`)

### 4. App `minha-torre` — aba "Perguntar"
- `databricks.yml`: recurso `genie-space` (CAN_RUN) + `user_api_scopes: [dashboards.genie]`
- `app.yaml`: `DATABRICKS_GENIE_SPACE_ID` mapeado do recurso `genie-space`
- `server/server.ts`: plugin `genie()` registrado
- `client/src/pages/genie/GeniePage.tsx`: `GenieChat alias="default"`
- `client/src/App.tsx`: nova rota `/perguntar` + link na navegação
- `.env`: `DATABRICKS_GENIE_SPACE_ID` adicionado
- Deploy: `databricks apps deploy --profile dev` → **RUNNING**
  URL: https://<SEU_APP>.aws.databricksapps.com

---

## O que NÃO foi concluído

| Item | Motivo |
|---|---|
| Benchmark de 20 perguntas (`genie.py benchmark`) | O Genie gera SQL para todas as 20 perguntas, mas não retorna `data_array` nas attachments (apenas gera SQL, não executa). Tentativas de executar o SQL de referência deram SQL timeout (warehouse pausado). |

---

## Arquivos criados/modificados nesta sessão

**Criados:**
- `scripts/gerar_genie.py` — gera `resources/farol.geniespace.json`
- `resources/farol.geniespace.json` — definição do Genie Agent
- `resources/genie.genie_space.yml` — registro do Genie no bundle
- `scripts/benchmark_genie.py` — script de benchmark (20 perguntas)
- `scripts/debug_genie.py` — script de debug da attachment do Genie

**Modificados:**
- `README.md` (raiz) — nova seção "Genie Agent Farol · Diretoria", tabela de estado do deploy, métrica do Genie atualizada
- `minha-torre/README.md` — plugin Genie, recurso genie-space, env example, project structure
- `minha-torre/.env.example` — `DATABRICKS_GENIE_SPACE_ID`
- `minha-torre/.env` — `DATABRICKS_GENIE_SPACE_ID`
- `minha-torre/databricks.yml` — variáveis `genie_space_id`, `genie_space_name`, recurso `genie-space`, `user_api_scopes`
- `minha-torre/app.yaml` — env `DATABRICKS_GENIE_SPACE_ID` valueFrom genie-space
- `minha-torre/server/server.ts` — plugin `genie()` importado e registrado
- `minha-torre/client/src/pages/genie/GeniePage.tsx` — criada
- `minha-torre/client/src/App.tsx` — rota `/perguntar` + nav link

---

## Como usar

1. Acesse o app: https://<SEU_APP>.aws.databricksapps.com
2. Clique em "Perguntar" na navegação
3. Faça uma pergunta em português, ex.: "Quais projetos estão atrasados, e de quais clientes?"
4. O Genie responde com SQL gerado e números em reais (R$)

---

## Próximos passos

- Rodar o benchmark de 20 perguntas quando o warehouse estiver ativo:
  `python3 scripts/genie.py benchmark "Farol · Diretoria" aulas/aula-04-produtos-de-dados-ia/prd/genie-benchmark-diretoria.json --profile dev`
- Opcional: publicar o Genie do bônus ("Farol · Diretoria + Contratos") com `gold.contratos`
