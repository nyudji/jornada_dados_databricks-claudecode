-- Testa queries do dashboard com nomes completos (como o resource resolve)
SELECT SUM(valor_contrato) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento';
SELECT SUM(ev) / SUM(pv) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento';
SELECT SUM(ev) / SUM(ac) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento';
SELECT SUM(estouro_previsto) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento';
SELECT COUNT(*) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento' AND situacao IN ('atenção','crítico');
SELECT COUNT(*) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento' AND situacao = 'crítico';
SELECT COUNT(*) AS valor FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento' AND melancia = true;
SELECT projeto, situacao, estouro_previsto FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento' AND estouro_previsto > 0 ORDER BY estouro_previsto DESC LIMIT 5;
SELECT spi, cpi, projeto FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento' LIMIT 5;
SELECT semana, SUM(ev) / SUM(pv) AS spi, SUM(ev) / SUM(ac) AS cpi FROM lakehouse_vertice.gold.fato_projeto_semana WHERE semana >= DATE'2025-03-07' GROUP BY semana ORDER BY semana LIMIT 5;
SELECT projeto, cliente, segmento, ferramenta, gerente_projeto, valor_contrato, pv, ev, ac, spi, cpi, eac, estouro_previsto, margem_projetada, atraso_projetado_dias, situacao, farol_do_gerente, farol_calculado, melancia FROM lakehouse_vertice.gold.projeto_situacao_atual WHERE status = 'em_andamento' ORDER BY estouro_previsto DESC LIMIT 5;
SELECT nome, papel, SUM(custo_ocioso) AS custo_parado FROM utilizacao_pessoa_semana WHERE semana > DATE'2026-07-24' GROUP BY nome, papel ORDER BY custo_parado DESC LIMIT 5;
SELECT nome, papel, projeto, cliente, semana, horas_disponiveis, horas_apontadas, horas_ociosas, utilizacao, custo_ocioso FROM utilizacao_pessoa_semana WHERE semana > DATE'2026-07-24' ORDER BY horas_ociosas DESC LIMIT 5;
SELECT projeto_id, causa_bloqueio, COUNT(*) AS qtd FROM status_estruturado WHERE data_status >= DATE'2026-07-18' AND causa_bloqueio NOT IN ('sem_bloqueio','nao_reportado') GROUP BY projeto_id, causa_bloqueio ORDER BY qtd DESC LIMIT 5;
SELECT fornecedor, COUNT(*) AS entregas, SUM(prazo_real_dias) / SUM(prazo_prometido_dias) AS prazo_real_div_prometido FROM lakehouse_vertice.silver.entregas_fornecedor GROUP BY fornecedor ORDER BY entregas DESC LIMIT 5;
SELECT fornecedor, item AS entrega, prazo_prometido_dias AS prazo_prometido, prazo_real_dias AS prazo_real, dias_de_atraso_na_entrega AS dias_atraso FROM lakehouse_vertice.silver.entregas_fornecedor WHERE em_atraso = true ORDER BY dias_de_atraso_na_entrega DESC LIMIT 5;
