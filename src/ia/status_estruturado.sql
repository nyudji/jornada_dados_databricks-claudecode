-- gold.status_estruturado: a causa do atraso tirada do texto livre do status
-- semanal, classificada por regra, IA (últimos 90 dias) ou palavra-chave.
-- O MERGE é incremental: so processa o que ainda nao esta na tabela.
-- A tabela ACUMULA: a IA nao é refeita a cada execucao.
--
-- Regras de metodo:
--   - 'regra'      : status vazio ou texto sem bloqueio ('bloqueios: nenhum',
--                    'sem bloqueios', 'nada relevante')
--   - 'ia'         : data_status >= DATE'2026-07-18' (últimos 90 dias) com
--                    ai_classify + ai_extract (versao 2.0)
--   - 'palavra_chave': histórico antigo, mapeamento por RLIKE
--
-- Custo: IA so nos últimos 90 dias (~160 textos). O resto é regra/palavra-chave,
-- custo zero.
--
-- O "hoje" do dataset é 16/10/2026. Nunca use current_date() para datas de
-- negocio. current_timestamp() só marca quando a linha foi classificada.
-- No primeiro run, uma linha DROP TABLE removeu a materialized view antiga
-- do arquivo status_com_ia.sql (schema diferente). A partir de agora o
-- CREATE TABLE IF NOT EXISTS mantém a tabela e o MERGE insere só o novo.

CREATE TABLE IF NOT EXISTS lakehouse_vertice.gold.status_estruturado (
  projeto_id         STRING  COMMENT 'Identificador do projeto (de-para do PMO, ex: PRJ-011).',
  data_status        DATE    COMMENT 'Sexta-feira do boletim de status (o "hoje" é 16/10/2026, fixo).',
  farol              STRING  COMMENT 'Farol do gerente na semana (verde, amarelo, vermelho).',
  causa_bloqueio     STRING  COMMENT 'Causa do atraso: nao_reportado, sem_bloqueio ou uma das 8 categorias de IA/palavra-chave.',
  bloqueio           STRING  COMMENT 'Descricao do bloqueio extraída pela IA (só preenchido quando metodo = ia).',
  quem_destrava      STRING  COMMENT 'Quem pode desbloquear, extraído pela IA (só preenchido quando metodo = ia).',
  dias_impacto       DOUBLE  COMMENT 'Dias de impacto declarado. IA: ai_extract tipado. Fora da IA: regex "impacto estimado de N dias" / "1 semana" (=7). Regra sem bloqueio: 0.',
  metodo             STRING  COMMENT 'Como a linha foi classificada: regra, ia ou palavra_chave.',
  texto_status       STRING  COMMENT 'Texto livre do status semanal daquela sexta.',
  _classificado_em   TIMESTAMP COMMENT 'Quando a linha foi classificada (metadata de ingestao, nao é data de negocio).'
)
COMMENT 'Causa do atraso de cada status semanal, classificada por regra, IA (ai_classify + ai_extract versao 2.0, últimos 90 dias) ou palavra-chave. MERGE incremental: acumula e nunca reclassifica o já classificado.';

MERGE INTO lakehouse_vertice.gold.status_estruturado AS t
USING (
  WITH candidatos AS (
    SELECT s.projeto_id,
           s.data_status,
           s.farol,
           s.texto_status,
           s.status_vazio
    FROM lakehouse_vertice.silver.status_semanal s
  ),
  -- LEFT ANTI JOIN: só os status que ainda nao estaó na tabela (incremental)
  novos AS (
    SELECT c.*
    FROM candidatos c
    LEFT ANTI JOIN lakehouse_vertice.gold.status_estruturado t0
      ON c.projeto_id = t0.projeto_id
     AND c.data_status = t0.data_status
  ),
  com_metodo AS (
    SELECT n.*,
           CASE
             WHEN n.status_vazio THEN 'regra'
             WHEN lower(n.texto_status) IN ('bloqueios: nenhum', 'sem bloqueios', 'nada relevante') THEN 'regra'
             WHEN n.data_status >= DATE'2026-07-18' THEN 'ia'
             ELSE 'palavra_chave'
           END AS metodo
    FROM novos n
  ),
  com_causa AS (
    SELECT m.*,
           CASE
             WHEN m.status_vazio THEN 'nao_reportado'
             WHEN m.metodo = 'regra' THEN 'sem_bloqueio'
             WHEN m.metodo = 'ia' THEN ai_classify(
                   m.texto_status,
                   '["change_freeze","falta_sre","dependencia_fornecedor","rotatividade","mudanca_escopo","bug_retrabalho","aprovacao_cliente","sem_bloqueio"]',
                   map('version','2.0')
                 ):response[0]::STRING
             ELSE
               CASE
                 WHEN lower(m.texto_status) RLIKE 'freeze|congelamento|janela de deploy' THEN 'change_freeze'
                 WHEN lower(m.texto_status) RLIKE 'sre|infraestrutura|ambiente de homologação' THEN 'falta_sre'
                 WHEN lower(m.texto_status) RLIKE 'forge|consultoria|fornecedor' THEN 'dependencia_fornecedor'
                 WHEN lower(m.texto_status) RLIKE 'sa[ií]da de|rotatividade|onboarding' THEN 'rotatividade'
                 WHEN lower(m.texto_status) RLIKE 'escopo|change request|regra de negócio' THEN 'mudanca_escopo'
                 WHEN lower(m.texto_status) RLIKE 'bugs|regress[aã]o|refazendo' THEN 'bug_retrabalho'
                 WHEN lower(m.texto_status) RLIKE 'aprova[cç][aã]o do cliente|homolog[aã]ação do cliente' THEN 'aprovacao_cliente'
                 ELSE 'sem_bloqueio'
               END
           END AS causa_bloqueio
    FROM com_metodo m
  ),
  com_extraicao AS (
    SELECT c.*,
           CASE WHEN c.metodo = 'ia' THEN ai_extract(
                 c.texto_status,
                 '{"bloqueio":{"type":"string"},"quem_destrava":{"type":"string"},"dias_impacto":{"type":"number","description":"1 semana = 7"}}',
                 map('version','2.0')
               ):response END AS ext_json
    FROM com_causa c
  ),
  para_inserir AS (
    SELECT
      e.projeto_id,
      e.data_status,
      e.farol,
      e.causa_bloqueio,
      CASE WHEN e.metodo = 'ia' THEN e.ext_json:bloqueio::STRING END AS bloqueio,
      CASE WHEN e.metodo = 'ia' THEN e.ext_json:quem_destrava::STRING END AS quem_destrava,
      CASE
        WHEN e.metodo = 'ia' THEN e.ext_json:dias_impacto::DOUBLE
        WHEN e.metodo = 'palavra_chave' THEN
          CASE
            WHEN lower(e.texto_status) RLIKE 'impacto estimado de [0-9]+ dias'
              THEN CAST(regexp_extract(lower(e.texto_status), 'impacto estimado de ([0-9]+) dias', 1) AS DOUBLE)
            WHEN lower(e.texto_status) RLIKE 'impacto estimado: 1 semana'
              THEN 7.0
            ELSE NULL
          END
        WHEN e.metodo = 'regra' AND e.causa_bloqueio = 'sem_bloqueio' THEN 0.0
        ELSE NULL
      END AS dias_impacto,
      e.metodo,
      e.texto_status,
      current_timestamp() AS _classificado_em
    FROM com_extraicao e
  )
  SELECT * FROM para_inserir
) AS s
ON t.projeto_id = s.projeto_id
AND t.data_status = s.data_status
WHEN NOT MATCHED THEN INSERT (
  projeto_id,
  data_status,
  farol,
  causa_bloqueio,
  bloqueio,
  quem_destrava,
  dias_impacto,
  metodo,
  texto_status,
  _classificado_em
) VALUES (
  s.projeto_id,
  s.data_status,
  s.farol,
  s.causa_bloqueio,
  s.bloqueio,
  s.quem_destrava,
  s.dias_impacto,
  s.metodo,
  s.texto_status,
  s._classificado_em
);

-- Leitura final: quantos status por metodo e causa.
SELECT metodo,
       causa_bloqueio,
       COUNT(*) AS qtd_status
FROM lakehouse_vertice.gold.status_estruturado
GROUP BY metodo, causa_bloqueio
ORDER BY metodo, causa_bloqueio;
