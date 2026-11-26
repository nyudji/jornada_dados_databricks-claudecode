-- Verificação da camada Silver (Prompt 1)
WITH v AS (
  SELECT 1 AS n, 'projetos com cronograma nas 3 ferramentas' AS item, 60 AS esperado,
         (SELECT COUNT(DISTINCT projeto_id) FROM lakehouse_vertice.silver.tarefas) AS obtido
  UNION ALL SELECT 2, 'tarefas na silver (sem TOTAL e sem tarefa-resumo)', 4917,
         (SELECT COUNT(*) FROM lakehouse_vertice.silver.tarefas)
  UNION ALL SELECT 3, 'tarefas Excel (1663 - 20 TOTAL)', 1643,
         (SELECT COUNT(*) FROM lakehouse_vertice.silver.tarefas WHERE ferramenta = 'excel')
  UNION ALL SELECT 4, 'tarefas ClickUp (25 listas)', 2119,
         (SELECT COUNT(*) FROM lakehouse_vertice.silver.tarefas WHERE ferramenta = 'clickup')
  UNION ALL SELECT 5, 'tarefas MS Project (sem Summary=1)', 1155,
         (SELECT COUNT(*) FROM lakehouse_vertice.silver.tarefas WHERE ferramenta = 'msproject')
  UNION ALL SELECT 6, 'tarefas do Excel acima de 100% (cortadas e sinalizadas)', 11,
         (SELECT COUNT_IF(pct_veio_acima_de_100) FROM lakehouse_vertice.silver.tarefas)
  UNION ALL SELECT 7, 'pessoas unicas (523 linhas no RH -> 520)', 520,
         (SELECT COUNT(*) FROM lakehouse_vertice.silver.colaboradores)
  UNION ALL SELECT 8, 'grafias da CodeForge que viraram 1 fornecedor', 4,
         (SELECT COUNT(DISTINCT fornecedor_como_veio) FROM lakehouse_vertice.silver.entregas_fornecedor
          WHERE fornecedor = 'CodeForge Consultoria Ltda')
  UNION ALL SELECT 9, 'custos com virgula decimal recuperados', 671,
         (SELECT COUNT_IF(valor_veio_com_virgula) FROM lakehouse_vertice.silver.custos)
  UNION ALL SELECT 10, 'custo real total (R$ mi) - igual a bronze', 193,
         (SELECT CAST(ROUND(SUM(valor) / 1e6) AS INT) FROM lakehouse_vertice.silver.custos)
  UNION ALL SELECT 11, 'CodeForge: % das entregas feitas no prazo', 0,
         (SELECT CAST(ROUND(100 * AVG(CASE WHEN data_entrega <= data_prometida THEN 1.0 ELSE 0.0 END)) AS INT)
          FROM lakehouse_vertice.silver.entregas_fornecedor
          WHERE fornecedor = 'CodeForge Consultoria Ltda' AND data_entrega IS NOT NULL)
  UNION ALL SELECT 12, 'entregas de fornecedor em atraso hoje', 5,
         (SELECT COUNT_IF(em_atraso) FROM lakehouse_vertice.silver.entregas_fornecedor)
  UNION ALL SELECT 13, 'CodeForge: prazo real / prometido (x100)', 141,
         (SELECT CAST(ROUND(AVG(prazo_real_dias / prazo_prometido_dias) * 100) AS INT)
          FROM lakehouse_vertice.silver.entregas_fornecedor
          WHERE fornecedor = 'CodeForge Consultoria Ltda')
)
SELECT n, item, esperado, obtido, CASE WHEN esperado = obtido THEN 'ok' ELSE 'CONFIRA' END AS status
FROM v ORDER BY n;
