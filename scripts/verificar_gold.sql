-- Verificação rápida: tabelas gold existem e têm dados?
SELECT 'projeto_situacao_atual' AS tabela, COUNT(*) AS linhas FROM lakehouse_vertice.gold.projeto_situacao_atual
UNION ALL SELECT 'utilizacao_pessoa_semana', COUNT(*) FROM lakehouse_vertice.gold.utilizacao_pessoa_semana
UNION ALL SELECT 'fato_projeto_semana', COUNT(*) FROM lakehouse_vertice.gold.fato_projeto_semana
UNION ALL SELECT 'status_estruturado', COUNT(*) FROM lakehouse_vertice.gold.status_estruturado;

-- Detalhe da situacao atual (primeiras 10)
SELECT projeto, cliente, situacao, farol_do_gerente, farol_calculado, melancia, atraso_projetado_dias, eac, estouro_previsto
FROM lakehouse_vertice.gold.projeto_situacao_atual
WHERE status = 'em_andamento'
ORDER BY estouro_previsto DESC
LIMIT 10;
