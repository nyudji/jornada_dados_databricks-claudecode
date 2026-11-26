-- Verificação do prompt-02 (CLAUDE.md, seção "O que conferir")

-- Q1: distribuição por situação (esperado: crítico 7 · atenção 10 (4 melancias) · ok 24 · concluído 19)
SELECT situacao, COUNT(*) AS projetos, ROUND(SUM(estouro_previsto) / 1e6, 2) AS estouro_mi,
       COUNT_IF(melancia) AS melancias
FROM lakehouse_vertice.gold.projeto_situacao_atual
GROUP BY situacao;

-- Q2: estouro previsto em andamento (esperado: 6,47 mi)
SELECT ROUND(SUM(estouro_previsto) / 1e6, 2) AS estouro_em_andamento_mi
FROM lakehouse_vertice.gold.projeto_situacao_atual
WHERE status = 'em_andamento';

-- Q3: pergunta 3 do dono — gente parada (esperado: COL0018 e COL0017, ~5% no PRJ-007)
SELECT colaborador_id, nome, papel, projeto_id,
       ROUND(SUM(horas_apontadas) / SUM(horas_disponiveis), 3) AS utilizacao,
       SUM(horas_ociosas) AS horas_paradas
FROM lakehouse_vertice.gold.utilizacao_pessoa_semana
WHERE semana > DATE'2026-07-24'
GROUP BY ALL
ORDER BY utilizacao
LIMIT 5;
