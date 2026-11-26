SELECT
  'custo_exato' AS metrica,
  ROUND(SUM(valor) / 1e6, 2) AS valor_mi
FROM lakehouse_vertice.silver.custos
UNION ALL
SELECT
  'custo_bronze_replace' AS metrica,
  ROUND(SUM(CAST(replace(valor, ',', '.') AS DECIMAL(18,2))) / 1e6, 2) AS valor_mi
FROM lakehouse_vertice.bronze.custos;
