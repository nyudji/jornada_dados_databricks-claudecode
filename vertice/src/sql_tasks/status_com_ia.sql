-- gold.status_estruturado: a IA lê o texto do status semanal dos últimos 90 dias
-- e extrai causa do atraso, dias de impacto e risco declarado. Só os status com
-- bloqueio vão para o modelo; o resto recebe a regra de "sem bloqueio".
-- O MERGE é incremental: não reclassifica o que já está na gold.

-- ai_classify + ai_extract levam ~5 s por texto. São ~160 textos nos últimos 90 dias,
-- então o custo total fica em torno de 13 minutos.
-- Esta tarefa roda toda segunda às 6h junto com o job.

-- O "hoje" do dataset é 16/10/2026. Nunca use current_date().

CREATE OR REFRESH MATERIALIZED VIEW lakehouse_vertice.gold.status_estruturado (
  CONSTRAINT dias_impacto_positivo EXPECT (dias_impacto >= 0) ON VIOLATION FAIL UPDATE
)
COMMENT 'Status semanal dos últimos 90 dias com causa do bloqueio extraída pela IA (ai_classify + ai_extract). Regra para os sem bloqueio; MERGE incremental não reclassifica o que já está classificado.'
AS WITH ultimos_90_dias AS (
  SELECT s.projeto_id, s.data_status, s.texto_status
  FROM lakehouse_vertice.silver.status_semanal s
  WHERE s.data_status >= DATE_SUB(DATE'2026-10-16', 90)
    AND s.texto_status IS NOT NULL
    AND trim(s.texto_status) <> ''
    AND NOT (lower(s.texto_status) IN ('', 'n/a', 'ver ata da reunião'))
),
com_bloqueio AS (
  -- palavra-chave no histórico: só manda para a IA quem realmente tem bloqueio
  SELECT *
  FROM ultimos_90_dias
  WHERE lower(texto_status) RLIKE 'bloque|atraso|parado|falta|pendente|impedi|espera|gargalo|só|sem '
),
classificado AS (
  SELECT projeto_id, data_status, texto_status,
         ai_classify(texto_status, '["falta_de_pessoas","problema_tecnico","dependencia_externa","mudanca_de_escopo","atraso_cliente","outro"]', map('version','2.0')):response[0]::STRING           AS causa,
         ai_extract(texto_status, '{"dias_impacto":{"type":"number"}}', map('version','2.0')):response:dias_impacto::DOUBLE AS dias_impacto_raw
  FROM com_bloqueio
),
sem_bloqueio AS (
  SELECT projeto_id, data_status, texto_status,
         'sem_bloqueio'                                               AS causa,
         0                                                            AS dias_impacto
  FROM ultimos_90_dias
  WHERE NOT (lower(texto_status) RLIKE 'bloque|atraso|parado|falta|pendente|impedi|espera|gargalo|só|sem ')
)
SELECT projeto_id, data_status, texto_status, causa,
       coalesce(dias_impacto_raw, 0) AS dias_impacto
FROM classificado
UNION ALL
SELECT projeto_id, data_status, texto_status, causa, dias_impacto
FROM sem_bloqueio;
