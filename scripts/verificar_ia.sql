-- Verificação do status_estruturado (IA)
SELECT metodo, COUNT(*) AS qtd
FROM lakehouse_vertice.gold.status_estruturado
GROUP BY metodo
ORDER BY metodo;

SELECT causa_bloqueio, COUNT(*) AS qtd
FROM lakehouse_vertice.gold.status_estruturado
WHERE metodo = 'ia'
GROUP BY causa_bloqueio
ORDER BY qtd DESC;

-- Verificar entregas em atraso (fornecedores)
SELECT fornecedor, COUNT(*) AS entregas, SUM(CASE WHEN em_atraso THEN 1 ELSE 0 END) AS atrasos
FROM lakehouse_vertice.silver.entregas_fornecedor
GROUP BY fornecedor
ORDER BY entregas DESC;
