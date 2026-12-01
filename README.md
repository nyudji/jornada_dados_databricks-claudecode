# 🔦 Projeto Farol · Torre de Controle de Projetos
 
**Do Excel, ClickUp e MS Project até um Data App com IA, tudo no Databricks e entregue como código.**
 
![Databricks](https://img.shields.io/badge/Databricks-Free%20Edition-FF3621?logo=databricks&logoColor=white)
![Lakeflow](https://img.shields.io/badge/Lakeflow-Pipelines-1B3139)
![Databricks Apps](https://img.shields.io/badge/Databricks-Apps-00A972)
![Python](https://img.shields.io/badge/Python-3.x-3776AB?logo=python&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Unity%20Catalog-4479A1)
![Claude Code](https://img.shields.io/badge/Claude%20Code-D97757)
 
Torre de Controle que consolida **60 projetos** controlados em três ferramentas diferentes e responde à pergunta do dono da empresa: *quais projetos estão atrasados, quanto isso vai custar e o que fazer agora?*
 
> Construído por **NYUDJI** durante a **Imersão Jornada de Dados** (19 a 22 de outubro de 2026), a partir do case da Vértice Tecnologia, uma empresa **fictícia**.
> [Github do meu projeto](https://github.com/nyudji/jornada_dados_databricks-claudecode)
> <img width="1837" height="921" alt="Captura de tela 2026-11-26 135553" src="https://github.com/user-attachments/assets/ffcb8595-cd8f-4601-a580-bf4f0ea035ed" />
<img width="1841" height="896" alt="Captura de tela 2026-11-26 135649" src="https://github.com/user-attachments/assets/bcde9de0-2533-4f75-bcd5-8427891aa262" />
<img width="1637" height="879" alt="Captura de tela 2026-11-26 131516" src="https://github.com/user-attachments/assets/0a857e8c-7e30-4184-89aa-a16ef358a073" />
<img width="1644" height="879" alt="Captura de tela 2026-11-26 131457" src="https://github.com/user-attachments/assets/005a2f5f-9ef2-44af-a7b8-a25181b2021c" />
<img width="1668" height="890" alt="Captura de tela 2026-11-26 131440" src="https://github.com/user-attachments/assets/1a1fe297-21bb-46ee-846f-947653a47c05" />
<img width="1650" height="888" alt="Captura de tela 2026-11-26 131416" src="https://github.com/user-attachments/assets/e54d3ede-f5d5-40de-a892-1cc4df020a3b" />
<img width="1421" height="756" alt="Captura de tela 2026-11-26 131324" src="https://github.com/user-attachments/assets/ff43e17b-f988-4fa8-a075-906c51fb3bac" />

 
---
 
## 📑 Sumário
 
1. [O problema](#-o-problema)
2. [Resultados](#-resultados)
3. [Arquitetura](#️-arquitetura)
4. [Stack](#-stack)
5. [Destaque 1 · Databricks CLI e Asset Bundles](#-destaque-1--databricks-cli-e-asset-bundles)
6. [Destaque 2 · Pipelines Lakeflow](#-destaque-2--pipelines-lakeflow)
7. [Destaque 3 · Data App (Databricks Apps)](#-destaque-3--data-app-databricks-apps)
8. [Dados e modelagem](#️-dados-e-modelagem)
9. [IA no projeto](#-ia-no-projeto)
10. [As 4 noites](#️-as-4-noites)
11. [Como executar](#-como-executar)
12. [Estrutura do repositório](#-estrutura-do-repositório)
13. [Testes e verificação](#-testes-e-verificação)
14. [Free Edition: o que funciona](#-free-edition-o-que-funciona-e-o-que-não)
15. [Oque eu aprendi?](#-o-que-eu-aprendi)
---
 
## 🧭 O problema
 
A Vértice desenvolve e implanta sistemas para grandes clientes de varejo, financeiro, saúde, logística e indústria. São 60 projetos, e cada gerente controla o seu do seu jeito: **20 em planilhas Excel, 25 no ClickUp e 15 no MS Project**. O PMO consolida tudo à mão, toda sexta, e o farol do status semanal está quase todo verde.
 
Não existe time de dados: o analista, o engenheiro, o cientista e o engenheiro de IA são uma pessoa só. Na primeira semana, o dono faz quatro perguntas:
 
| # | Pergunta do dono | O que a Torre mede |
|---|---|---|
| 1 | Quais projetos estão atrasados, e de quais clientes? | SPI, CPI, situação, farol calculado × farol do gerente |
| 2 | Quanto esse atraso vai me custar? | EAC, estouro previsto, margem projetada, atraso projetado |
| 3 | Tenho gente parada enquanto outro projeto pede gente? | Utilização por pessoa e projeto, horas ociosas, causa no status |
| 4 | O que vai dar errado no próximo mês? | Probabilidade de estouro em 30 dias, entregas de fornecedor atrasadas, contratos |
 
**Regra de corte:** SPI ou CPI < 0,9 = atenção · < 0,8 = crítico.
 
---
 
## 📊 Resultados
 
Medido no dado da Vértice ao fim das 4 noites:
 
| Indicador | Valor |
|---|---|
| Projetos em risco · críticos | **17 de 41 em andamento · 7**, espalhados nas três ferramentas |
| Estouro previsto se nada mudar | **R$ 6,47 mi** |
| Projetos "melancia" (farol verde, SPI < 0,9) | **4** |
| Gente parada | **2 SREs seniores a ~5%** no PRJ-007, enquanto o PRJ-011 pede SRE há 12 semanas |
| Modelo de estouro em 30 dias | **9 de 10** estouros avisados, em média **41 dias** antes (AUC 0,92; a regra atual: 0,50) |
| Multa cobrável da CodeForge pelo contrato | **R$ 1,12 mi** (0,5% ao dia, teto de 10%) |
| Entregas de fornecedor em atraso | **5**, todas da CodeForge |
| ROI do pitch (premissas explícitas) | **≈ R$ 3,0 mi** no ano 1 contra R$ 0,4 mi de custo |
 
### O que muda com a Torre
 
| Antes | Depois | Ganho |
|---|---|---|
| PMO consolida Excel, ClickUp e Project à mão toda sexta | As 3 ferramentas num modelo só, atualizado todo dia | Dias de consolidação viram zero |
| O farol do gerente decide o que o dono vê | Farol calculado pelo número (SPI) | O projeto "melancia" aparece antes |
| Escopo cresce sem aditivo | Alerta quando o CPI começa a cair | Margem recuperada |
| Gente parada num projeto, faltando em outro | Ociosidade por pessoa e projeto, cruzada com o status | Realocar em vez de contratar |
| Decisão de realocação por WhatsApp e e-mail | Aprovação no app, com usuário e horário | Decisão rastreável e auditável |
 
---
 
## 🏛️ Arquitetura
 
```mermaid
flowchart LR
    subgraph Fontes
        X[Excel · 20 .xlsx]
        C[ClickUp · 25 .json]
        P[MS Project · 15 .xml]
        O[PMO · RH · Financeiro · Compras]
        D[Contratos PDF]
    end
 
    subgraph Lakehouse["Unity Catalog · lakehouse_vertice"]
        B[(Bronze<br/>como veio)]
        S[(Silver<br/>3 ferramentas num modelo)]
        G[(Gold<br/>KPIs por projeto e semana)]
        M[Metric Views<br/>mv_projetos]
        ML[Modelo de estouro<br/>MLflow + UC]
    end
 
    subgraph Consumo
        DB[Dashboards AI/BI]
        GE[Genie Agent]
        APP[Data App · minha-torre]
        LB[(Lakebase<br/>decisões)]
    end
 
    X & C & P & O & D --> B --> S --> G --> M
    G --> ML --> G
    M --> DB
    M --> GE
    M --> APP
    GE --> APP
    APP <--> LB
```
 
**Princípios:**
 
- O dado é entregue **como código**: CLI + Asset Bundles versionam job, pipeline e Genie no Git.
- O pipeline Lakeflow transforma de forma **declarativa**, com testes de qualidade embutidos (`EXPECT`).
- Os KPIs são definidos **uma vez** (Metric Views no Unity Catalog) e reutilizados no dashboard, no Genie, no app e no agente.
---
 
## 🧰 Stack
 
| Camada | Tecnologia | Papel no projeto |
|---|---|---|
| Plataforma | Databricks Free Edition (serverless) | Compute, SQL warehouse, notebooks |
| Governança | Unity Catalog | `catálogo.schema.tabela`, volumes, lineage, permissões |
| Entrega como código | **Databricks CLI + Asset Bundles** | Deploy de job, pipeline e Genie |
| Ingestão | Python, boto3, `read_files` | Data lake S3-compatível → raw → bronze |
| Transformação | **Lakeflow Declarative Pipelines (SQL)** | Bronze → silver → gold com `EXPECT` |
| Semântica | Metric Views | KPIs governados |
| IA | `ai_extract`, `ai_classify`, `ai_query`, `ai_parse_document`, Genie | Texto do status, contratos, perguntas em português |
| ML | MLflow + Unity Catalog | Modelo de estouro em 30 dias |
| Aplicação | **Databricks Apps (AppKit) + Lakebase** | App da Torre com aprovação de decisões |
| Desenvolvimento | Claude Code | Código, testes e deploy a partir de prompts |
 
---
 
## 🔧 Destaque 1 · Databricks CLI e Asset Bundles
 
Tudo que sobe para o workspace nas noites 2 a 4 é implantado pela **CLI do Databricks** (>= 0.250) com **Asset Bundles**, e não clicando na interface. O resultado é infraestrutura reproduzível, versionada e revisável.
 
### Autenticação com profile
 
```bash
# Instalação
brew install databricks/tap/databricks
# ou: curl -fsSL https://raw.githubusercontent.com/databricks/setup-cli/main/install.sh | sh
 
# Login (abre o navegador, cria o profile e salva a credencial)
databricks auth login --profile imersao
```
 
> **Regra do projeto:** use **sempre** `--profile imersao` em todos os comandos, para nunca bater no workspace errado.
 
### O que o bundle gerencia
 
| Recurso | Arquivo | O que faz |
|---|---|---|
| Job `vertice_farol` | `resources/vertice_farol.job.yml` | Orquestra ingestão, pipeline, testes, IA e métricas, com agendamento |
| Pipeline `vertice_medalhao` | definido no bundle | Silver e gold em Lakeflow |
| Genie "Farol · Diretoria" | `resources/genie.genie_space.yml` + `farol.geniespace.json` | Publica o espaço em `genie_spaces.genie_farol` |
| Metric view | `src/metricas/metricas.sql` | Recriada pela tarefa `metricas_governadas` do job |
 
Pasta do bundle: `aulas/aula-03-modelagem-claude-code/claude-code/vertice`
 
### Ciclo de trabalho
 
```bash
cd aulas/aula-03-modelagem-claude-code/claude-code/vertice
 
databricks bundle validate --profile imersao        # confere a configuração
databricks bundle deploy   --profile imersao        # cria/atualiza job, pipeline e Genie
databricks bundle run vertice_farol --profile imersao   # executa o job inteiro (~4 a 5 min)
```
 
### Scripts auxiliares (em `scripts/`)
 
A CLI cobre a maior parte, e alguns scripts Python cobrem o resto usando a API de statements e a API do Genie:
 
| Script | Para quê |
|---|---|
| `run_sql.py` | Roda um `.sql` no warehouse, statement por statement |
| `genie.py` | Publica um Genie a partir de JSON, faz perguntas e roda benchmark |
| `gerar_notebooks.py` | Converte os `.sql` dos exemplos em notebooks resolvidos e em branco |
| `gerar_slides.py` / `gerar_prompts.py` | Geram a apresentação HTML e o `PROMPTS.md` |
 
### Claude Code + skills oficiais
 
As **skills oficiais do Databricks** para o Claude Code já vêm em `.claude/skills/`, então o assistente conhece as convenções da CLI, do bundle e do Lakeflow. Para atualizar:
 
```bash
databricks aitools update
```
 
### Armadilhas que encontrei no Free Edition
 
- `CREATE CATALOG` precisa ser feito **via SQL**, porque a API recusa no Free Edition.
- Metric Views só funcionam pela **API de statements** (`run_sql.py`): o `aitools query` achata a indentação do YAML e quebra a definição.
---
 
## 🔄 Destaque 2 · Pipelines Lakeflow
 
O pipeline **`vertice_medalhao`** é escrito em **Lakeflow Declarative Pipelines (SQL)** e implementa a arquitetura medalhão. Em vez de orquestrar comando a comando, eu declaro o resultado e o Lakeflow resolve dependências, ordem e incrementalidade.
 
### Camadas
 
| Camada | Conteúdo | Como é feita |
|---|---|---|
| **Bronze** | O dado exatamente como chegou: Excel, JSON e XML | `read_files` lê os três formatos sem conversão |
| **Silver** | As 3 ferramentas num modelo só: `projeto_id`, `ferramenta`, `fase`, `tarefa`, datas de verdade | Limpeza, padronização e integração, com testes `EXPECT` |
| **Gold** | KPIs por projeto e semana, pessoas, causa do atraso, contratos, score do modelo | Tabelas prontas para o dono, a metric view e o app |
 
### O desafio: a mesma informação, três formatos
 
A mesma informação ("quando a tarefa começa") chega de três jeitos diferentes:
 
| Excel (PMO) | ClickUp (JSON) | MS Project (XML) |
|---|---|---|
| Data às vezes texto (`06/03/2025`), às vezes número de série (`45700`) | Responsável e campos personalizados dentro de listas JSON | Baseline e datas aninhados; tarefas-resumo que somam duas vezes |
 
| Antes (bronze) | Depois (`silver.tarefas`) |
|---|---|
| ![Excel sujo na bronze](docs/img/ontem-excel-sujo.jpg) | ![silver.tarefas](docs/img/agora-silver-tarefas.jpg) |
 
### Sujeira tratada na silver
 
| Problema | Tratamento |
|---|---|
| Datas em formatos e tipos diferentes | Conversão para `DATE` único |
| Percentual em formatos diferentes, vírgula decimal | Normalização numérica |
| Linha de TOTAL na planilha | Filtrada |
| Tarefas-resumo no Project | Removidas para não somar duas vezes |
| Status escrito de 12 jeitos no ClickUp | Mapeado para um domínio padrão |
| Ferramenta escrita de 8 jeitos no PMO | Padronizada |
| Estorno negativo no financeiro | Tratado nas regras de custo |
| Pessoa duplicada no RH, status vazio | Deduplicação e regras de qualidade |
 
### Qualidade como código
 
As regras de qualidade ficam **dentro do pipeline** com `EXPECT`, e o job ainda tem uma tarefa dedicada, `testes_de_qualidade`, que verifica o resultado antes de liberar a metric view.
 
### Orquestração: job `vertice_farol`
 
O job roda tudo em ordem, sozinho. Fluxo simplificado:
 
```mermaid
flowchart LR
    I[Ingestão] --> P[Pipeline vertice_medalhao]
    P --> T[testes_de_qualidade]
    P --> A[status_com_ia]
    T --> M[metricas_governadas]
    A --> M
    P --> S[Score de estouro]
```
 
A tarefa `metricas_governadas` recria a metric view `mv_projetos` toda segunda às 6h, garantindo que o Genie e o dashboard sempre vejam o número atual. O agendamento fica pausado no ambiente de desenvolvimento.
 
| Pipeline | Job |
|---|---|
| ![Pipeline vertice_medalhao](docs/img/noite2-pipeline.jpg) | ![Job vertice_farol](docs/img/noite2-job.jpg) |
 
---
 
## 📱 Destaque 3 · Data App (Databricks Apps)
 
O **`minha-torre`** é o produto final: um **Databricks App** (AppKit) onde o dono vê a carteira, pergunta em português e **aprova decisões**, que ficam gravadas com usuário e horário.
 
Pasta: `aulas/aula-04-produtos-de-dados-ia/torre-app`
 
### O que o app faz
 
| Recurso | Como funciona |
|---|---|
| Visão da carteira | Lê as tabelas gold e a metric view `mv_projetos` |
| Aba **Perguntar** (`/perguntar`) | Componente `GenieChat alias="default"` com o plugin `genie()` do AppKit, conectado ao Genie "Farol · Diretoria" |
| Aprovação de decisões | Grava no **Lakebase** (Postgres dentro do Databricks), com quem aprovou e quando |
| Rastreabilidade | As decisões ficam consultáveis no Postgres |
 
### Por que Lakebase
 
Dashboards e Genie **leem**; o app precisa **escrever**. O Lakebase dá um Postgres gerenciado ao lado do lakehouse, sem subir infraestrutura à parte, e o app grava as decisões ali.
 
![Lakebase farol-torre](docs/img/recurso-lakebase-projeto.jpg)
 
### Deploy e testes
 
O app foi construído e implantado **direto no workspace do Databricks Free Edition** e roda como um Databricks App (`minha-torre`, status `RUNNING`), sem precisar de infraestrutura fora da plataforma.
 
```bash
cd aulas/aula-04-produtos-de-dados-ia/torre-app
 
npm test                          # 5 testes do app
python3 scripts/ver_decisoes.py   # confere a aprovação gravada no Postgres
```
 
> **Dica:** o Free Edition permite até 3 apps por workspace. Se necessário, libere um antes de implantar o seu.
 
### Genie "Farol · Diretoria"
 
O Genie embedado no app responde às quatro perguntas do dono, com SQL gerado sobre estas fontes:
 
- `gold.fato_projeto_semana`: SPI/CPI acumulado por semana e projeto
- `gold.projeto_situacao_atual`: fotografia de hoje (16/10/2026): situação, farol do gerente, farol calculado, melancia
- `gold.status_estruturado`: causa do atraso por semana (quem trava, dias de impacto)
- `gold.utilizacao_pessoa_semana`: gente parada, horas ociosas, custo ocioso por papel
- `silver.entregas_fornecedor`: entregas atrasadas por fornecedor
Ele carrega 4 perguntas de exemplo, 10 exemplos pergunta→SQL (incluindo o que vai dar errado no próximo mês, com score de estouro e change freeze da Black Friday) e instruções de negócio (hoje = 16/10/2026, regras de corte, SPI acumulado não soma semanas).
 
| Noite 1 · sem curadoria, sobre a bronze | Noite 2 · curado, sobre a gold |
|---|---|
| ![Genie errando](docs/img/noite1-genie-erra.jpg) | ![Genie acertando](docs/img/noite2-genie.jpg) |
| Conta "27 atrasados" misturando encerrados e mostra custo **negativo** no PRJ-011 | Acha as duas SREs a ~5% no PRJ-007 enquanto o PRJ-011 está bloqueado por falta de SRE |
 
---
 
## 🗄️ Dados e modelagem
 
### Dataset
 
Gerado por [`material/gerar_dataset.py`](material/gerar_dataset.py): só biblioteca padrão do Python, **seed fixa 42**, cerca de 7 MB, em menos de 1 segundo. O "hoje" do dataset é **16/10/2026**. Todo aluno gera exatamente os mesmos bytes.
 
```bash
python3 material/gerar_dataset.py --saida ./dados --seed 42
python3 material/validar_padroes.py --dados ./dados      # esperado: TODOS OS PADRÕES OK
```
 
| Sistema | O que vem | Linhas |
|---|---|---:|
| PMO | `projetos` · `status_semanal` (texto livre e farol) | 60 · 3.911 |
| Excel | 20 planilhas `.xlsx`, uma por projeto | 1.663 |
| ClickUp | 25 exports `.json` da API | 2.119 tarefas |
| MS Project | 15 arquivos `.xml` | 1.260 tarefas |
| RH e timesheet | `colaboradores` · `apontamentos` | 523 · 30.883 |
| Financeiro | `custos` | 23.640 |
| Compras | `entregas_fornecedor` | 640 |
| Documentos | Contratos de fornecedor e SaaS (PDF) | 8 |
 
### Padrões embutidos na história
 
1. 8 projetos com CPI caindo a partir do 6º mês (escopo cresce sem aditivo);
2. O change freeze da Black Friday (01/11 a 10/01) trava os 3 projetos de e-commerce;
3. A consultoria CodeForge entrega com prazo 41% acima do prometido, e aparece escrita de 4 jeitos;
4. Dois SREs seniores ociosos num projeto no desenho, enquanto o status de outro pede SRE toda semana;
5. Dois squads com rotatividade alta e os piores SPI da carteira.
O dado é **simulado, não sorteado**: cada projeto avança semana a semana, e freeze, falta de SRE e rotatividade atrasam. Cada avanço consome horas e gera custo, por isso SPI, CPI e ociosidade saem coerentes entre si.
 
### Modelo gold
 
| Tabela / objeto | Conteúdo |
|---|---|
| `gold.fato_projeto_semana` | SPI/CPI acumulado por semana e projeto |
| `gold.projeto_situacao_atual` | Fotografia de hoje: situação, farol do gerente × calculado, melancia |
| `gold.status_estruturado` | Causa do atraso extraída do texto |
| `gold.utilizacao_pessoa_semana` | Utilização, horas e custo ocioso |
| `gold.mv_projetos` | Metric view: SPI, CPI, EAC, estouro previsto, margem, projetos em risco, críticos e melancia (só `em_andamento`) |
 
### Glossário
 
| Termo | Em uma frase |
|---|---|
| **SPI** | Quanto do trabalho planejado já foi feito. 1 = no prazo; 0,8 = 20% atrás |
| **CPI** | Valor entregue ÷ custo. Abaixo de 1 = gastando mais do que entrega |
| **EAC / estouro** | Custo final previsto no ritmo atual; o estouro é o que passa do orçamento |
| **Melancia** | Verde por fora (farol do gerente) e vermelho por dentro (SPI < 0,9) |
| **Bronze · silver · gold** | Dado como chegou · limpo e unificado · pronto para o dono |
| **Volume** | Pasta de arquivos (xlsx, json, xml, pdf) dentro do catálogo |
| **Metric view** | Onde mora a fórmula do KPI, para dashboard, Genie e app usarem a mesma |
| **Lakebase** | Postgres dentro do Databricks, para o app gravar decisões |
 
---
 
## 🤖 IA no projeto
 
| O que | Recurso | Resultado |
|---|---|---|
| Causa do atraso a partir do texto do status semanal | `ai_extract`, `ai_classify`, `ai_query` | `gold.status_estruturado` |
| Contratos em PDF viram tabela | `ai_parse_document` | Multa cobrável e prazos consultáveis |
| Perguntas em português | Genie Agent "Farol · Diretoria" | SQL gerado e executado no warehouse serverless |
| Agente de contratos | `ai_parse_document` + Genie | Responde sobre multas e cláusulas |
| Previsão de estouro em 30 dias | MLflow + Unity Catalog | Score por projeto, gravado em lote na gold |
 
| Score de estouro, com o motivo | Modelo registrado com `@prod` |
|---|---|
| ![Score](docs/img/noite3-score.jpg) | ![Modelo](docs/img/noite3-modelo.jpg) |
 
---
 
## 🗓️ As 4 noites
 
| Noite | Data | Papel | O que existe no fim | Como constrói | Pasta |
|---|---|---|---|---|---|
| **1** | 19/10 | Analista · SQL | Bronze lendo Excel, JSON e XML, ranking de atraso, R$ de estouro, 1º dashboard, Genie que erra | Navegador (SQL Editor) | [`aula-01-analista-sql`](aulas/aula-01-analista-sql) |
| **2** | 20/10 | Engenheiro de Dados · Python | Data lake (S3/boto3) → raw → bronze, API de feriados, job de ingestão às 6h | Notebooks no Databricks | [`aula-02-python-engenheiro`](aulas/aula-02-python-engenheiro) |
| **3** | 21/10 | Analytics Engineer · Modelagem | Bundle, silver integrando as 3 ferramentas, gold, testes e metric view | Prompts no Claude Code | [`aula-03-modelagem-claude-code`](aulas/aula-03-modelagem-claude-code) |
| **4** | 22/10 | Engenheiro de IA · Produtos | IA no texto, agente de contratos, Genie curado, **Data App com aba Perguntar**, pitch de 3 min | Prompts no Claude Code | [`aula-04-produtos-de-dados-ia`](aulas/aula-04-produtos-de-dados-ia) |
 
```
  noite 1             noite 2               noite 3                noite 4
  ───────             ───────               ───────                ───────
  junta à mão      →  integra num       →   vira previsão     →    vira produto
  as 3 ferramentas    pipeline que roda     "quais vão             app, agente e o
  e o Genie erra      e define o KPI        estourar?"             pitch para o dono
```
 
Cada pasta é **autocontida** (README, roteiro, verificação e checkpoint). Os prompts de cada noite estão em [`PROMPTS.md`](PROMPTS.md) e as apresentações em [`slides/imersao.html`](slides/imersao.html) (baixe e abra no navegador).
 
### Telas, noite a noite
 
| Noite 1 · primeiro painel, sobre a bronze | Noite 2 · painel do dono, sobre a gold |
|---|---|
| ![Dashboard noite 1](docs/img/noite1-dashboard.jpg) | ![Dashboard Portfólio](docs/img/noite2-dashboard.jpg) |
 
---
 
## 🚀 Como executar
 
### Noite 1 · 5 minutos, sem instalar nada
 
1. Crie a conta grátis no [Databricks Free Edition](https://www.databricks.com/learn/free-edition).
2. Em **Workspace → Create → Git folder**, use a URL deste repositório.
3. Abra `aulas/aula-01-analista-sql/00-carregar-dados` e clique em **Run all**. O catálogo nasce e os dados são gerados direto no volume.
4. Rode `01-ingestao-bronze.sql` no **SQL Editor** e depois `99-verificacao.sql`. Todas as linhas devem retornar `ok`.
### Noites 2 a 4 · terminal
 
```bash
git clone https://github.com/<seu-usuario>/<seu-repositorio>.git && cd <seu-repositorio>
 
# CLI do Databricks (>= 0.250) e login
brew install databricks/tap/databricks
databricks auth login --profile imersao
 
# Claude Code
npm install -g @anthropic-ai/claude-code
claude                                    # na raiz do repositório
```
 
Depois, siga o README de cada noite e implante o bundle conforme o [Destaque 1](#-destaque-1--databricks-cli-e-asset-bundles).
 
---
 
## 📁 Estrutura do repositório
 
```
aulas/
├── aula-01-analista-sql/          catálogo, bronze das 3 ferramentas, exemplos SQL, dashboard, Genie sem curadoria
├── aula-02-python-engenheiro/     aquecimento de Python, data lake (boto3) → raw → bronze, API, job
├── aula-03-modelagem-claude-code/ bundle, pipeline Lakeflow, silver, gold, testes, metric view
└── aula-04-produtos-de-dados-ia/  IA no texto, contratos, dashboard + Genie, Data App, pitch
material/
├── gerar_dataset.py               gerador do dataset (seed 42)
├── validar_padroes.py             gabarito: confere os padrões da história
├── xlsx_simples.py                escreve e lê .xlsx sem dependência
├── pdf_simples.py                 escreve os PDFs sem dependência
└── PRD-torre-de-controle.md       especificação da imersão
scripts/
├── run_sql.py                     roda .sql no warehouse (API de statements)
├── genie.py                       publica Genie, pergunta e roda benchmark
├── gerar_notebooks.py             .sql dos exemplos → notebooks
├── gerar_slides.py                fragmentos → apresentação HTML
└── gerar_prompts.py               monta o PROMPTS.md
slides/                            apresentações das noites (HTML e PPTX)
docs/img/                          prints usados neste README
.claude/skills/                    skills oficiais do Databricks para o Claude Code
```
 
---
 
## ✅ Testes e verificação
 
| O que | Comando | Esperado |
|---|---|---|
| Dataset reproduzível | Gerar duas vezes e comparar o sha256 do validador | Idênticos |
| Padrões da história | `python3 material/validar_padroes.py --dados ./dados` | `TODOS OS PADRÕES OK` |
| Noite 1 | `python3 scripts/run_sql.py aulas/aula-01-analista-sql/99-verificacao.sql --profile imersao` | Todas `ok` |
| Genie da noite 1 | `python3 scripts/genie.py perguntar "Farol · Noite 1 (bronze, sem curadoria)" "Quanto esse atraso vai me custar?" --profile imersao` | Resposta errada, de propósito |
| Job completo (noites 2 e 3) | `databricks bundle deploy --profile imersao && databricks bundle run vertice_farol --profile imersao` | Todas as tarefas verdes, ~4 a 5 min |
| Noite 3 | `python3 scripts/run_sql.py aulas/aula-03-modelagem-claude-code/claude-code/prd/99-verificacao.sql --profile imersao` | Todas `ok` |
| Noite 4 | `python3 scripts/run_sql.py aulas/aula-04-produtos-de-dados-ia/99-verificacao.sql --profile imersao` | Todas `ok` |
| Bônus: contratos | `python3 scripts/run_sql.py aulas/aula-04-produtos-de-dados-ia/bonus/99-verificacao-contratos.sql --profile imersao` | Todas `ok` |
| Data App + Lakebase | `cd aulas/aula-04-produtos-de-dados-ia/torre-app && npm test` e `python3 scripts/ver_decisoes.py` | 5 testes; a aprovação aparece no Postgres |
 
---
 
## 🧪 Free Edition: o que funciona e o que não
 
| Recurso | Status | Como usamos |
|---|---|---|
| Unity Catalog, volumes, SQL warehouse serverless | ✅ | `CREATE CATALOG` via SQL (a API recusa no Free Edition) |
| `read_files` com Excel, JSON e XML | ✅ | As 3 ferramentas entram na bronze sem conversão |
| Notebook serverless com internet | ✅ | O `00-carregar-dados` roda o gerador dentro do workspace |
| `ai_extract`, `ai_classify`, `ai_query` | ✅ | Causa do atraso a partir do texto do status |
| `ai_parse_document` em PDF | ✅ | Os contratos viram tabela |
| Lakeflow Declarative Pipelines (SQL) com `EXPECT` | ✅ | Silver e gold |
| Metric Views | ✅ | Só pela API de statements |
| AI/BI Dashboards, Genie Agents (com modo Agent) | ✅ | Dashboard e Genie como JSON |
| Lakebase (Postgres) | ✅ | Decisões gravadas pelo app |
| Databricks Apps | ✅ | App da Torre (`minha-torre`) construído e implantado no próprio workspace |
 
---

## 🎓 O que eu aprendi

- **Databricks CLI e Asset Bundles:** deploy de job, pipeline e Genie como código, versionado no Git, em vez de clicar na interface.
- **Ingestão:** `read_files` lê Excel, JSON e XML direto para a bronze, sem conversão prévia.
- **Pipelines Lakeflow:** transformação declarativa em SQL, com testes de qualidade embutidos (`EXPECT`) e orquestração por job.
- **Data App:** app no Databricks Apps com Genie embutido e aprovação de decisões gravadas no Lakebase (Postgres), porque dashboards leem e o app precisa escrever.
- **Claude Code com OmniRoute:** desenvolvimento por prompts, com o OmniRoute como gateway de IA para o Claude Code.
- **Camadas medalhão:**
  - **Bronze:** o dado como veio.
  - **Silver:** limpo, com as 3 ferramentas num modelo só.
  - **Gold:** KPIs prontos para o negócio.
  
---
 
Feito durante a [Jornada de Dados](https://suajornadadedados.com.br) · [LinkedIn](https://www.linkedin.com/in/nyudji) · Dados e empresas fictícios.
 
