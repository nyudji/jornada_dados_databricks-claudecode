-- Queries do dashboard "Projeto Farol · Portfólio" (prompts 4) — validar retorno de dados
-- "Hoje" fixo: 16/10/2026. Razão = SUM/SUM.

-- 1. KPI: Carteira em andamento (R$)
SELECT SUM(valor_contrato) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento';

-- 2. KPI: SPI da carteira
SELECT SUM(ev) / SUM(pv) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento';

-- 3. KPI: CPI da carteira
SELECT SUM(ev) / SUM(ac) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento';

-- 4. KPI: Estouro previsto (R$)
SELECT SUM(estouro_previsto) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento';

-- 5. KPI: Projetos em risco (atenção + crítico)
SELECT COUNT(*) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento' AND situacao IN ('atenção','crítico');

-- 6. KPI: Projetos críticos
SELECT COUNT(*) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento' AND situacao = 'crítico';

-- 7. KPI: Melancias
SELECT COUNT(*) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento' AND melancia = true;

-- 8. Barra: Estouro previsto por projeto
SELECT projeto, situacao, estouro_previsto FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento' AND estouro_previsto > 0 ORDER BY estouro_previsto DESC;

-- 9. Dispersão SPI × CPI
SELECT spi, cpi, projeto FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento';

-- 10. Linha: SPI e CPI semanais da carteira
SELECT semana, SUM(ev) / SUM(pv) AS spi, SUM(ev) / SUM(ac) AS cpi FROM lakehouse_vertice.gold.fato_projeto_semana WHERE semana >= DATE'2025-03-07' GROUP BY semana ORDER BY semana;

-- 11. Top 15 custo hora parada
SELECT nome, papel, SUM(custo_ocioso) AS custo_parado FROM lakehouse_vertice.gold.utilizacao_pessoa_semana WHERE semana > DATE'2026-07-24' GROUP BY nome, papel ORDER BY custo_parado DESC LIMIT 15;

-- 12. Utilização por pessoa e projeto
SELECT nome, papel, projeto, cliente, semana, horas_disponiveis, horas_apontadas, horas_ociosas, utilizacao, custo_ocioso FROM lakehouse_vertice.gold.utilizacao_pessoa_semana WHERE semana > DATE'2026-07-24' ORDER BY horas_ociosas DESC LIMIT 20;

-- 13. Causas de bloqueio (últimos 90 dias)
SELECT projeto_id, causa_bloqueio, COUNT(*) AS qtd FROM lakehouse_vertice.gold.status_estruturado WHERE data_status >= DATE'2026-07-18' AND causa_bloqueio NOT IN ('sem_bloqueio','nao_reportado') GROUP BY projeto_id, causa_bloqueio ORDER BY qtd DESC;

-- 14. Entregas por fornecedor
SELECT fornecedor, COUNT(*) AS entregas, SUM(prazo_real_dias) / SUM(prazo_prometido_dias) AS prazo_real_div_prometido, AVG(CASE WHEN em_atraso THEN 1 ELSE 0 END) * 100 AS pct_atraso FROM lakehouse_vertice.silver.entregas_fornecedor GROUP BY fornecedor ORDER BY entregas DESC;

-- 15. Entregas em atraso
SELECT fornecedor, item AS entrega, data_prometida AS prazo_prometido, data_entrega AS prazo_real, dias_de_atraso_na_entrega AS dias_atraso FROM lakehouse_vertice.silver.entregas_fornecedor WHERE em_atraso = true ORDER BY dias_de_atraso_na_entrega DESC;

-- 16. Tabela projetos em andamento
SELECT projeto, cliente, segmento, ferramenta, gerente_projeto, valor_contrato, pv, ev, ac, spi, cpi, eac, estouro_previsto, margem_projetada, atraso_projetado_dias, situacao, farol_do_gerente, farol_calculado, melancia FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento' ORDER BY estouro_previsto DESC LIMIT 5;
