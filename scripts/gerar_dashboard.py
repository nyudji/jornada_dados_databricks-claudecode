
"""Gera o JSON do dashboard AI/BI "Projeto Farol · Portfólio" (formato v3)."""
import json
from pathlib import Path

OUT = Path("resources/dashboard-portfolio.lvdash.json")

datasets = [
    {"name": "d_carteira", "displayName": "Carteira",
     "query": "SELECT SUM(valor_contrato) AS valor FROM projeto_situacao_atual WHERE status = 'em_andamento'"},
    {"name": "d_spi", "displayName": "SPI da carteira",
     "query": "SELECT SUM(ev) / NULLIF(SUM(pv), 0) AS valor FROM projeto_situacao_atual WHERE status = 'em_andamento'"},
    {"name": "d_cpi", "displayName": "CPI da carteira",
     "query": "SELECT SUM(ev) / NULLIF(SUM(ac), 0) AS valor FROM projeto_situacao_atual WHERE status = 'em_andamento'"},
    {"name": "d_estouro", "displayName": "Estouro por projeto",
     "query": "SELECT projeto, situacao, estouro_previsto FROM projeto_situacao_atual "
              "WHERE status = 'em_andamento' AND estouro_previsto > 0 ORDER BY estouro_previsto DESC"},
    {"name": "d_projetos", "displayName": "Projetos em andamento",
     "query": "SELECT projeto, cliente, segmento, ferramenta, gerente_projeto, valor_contrato, pv, ev, ac, "
              "spi, cpi, eac, estouro_previsto, margem_projetada, atraso_projetado_dias, situacao, "
              "farol_do_gerente, farol_calculado, melancia "
              "FROM projeto_situacao_atual WHERE status = 'em_andamento' ORDER BY estouro_previsto DESC"},
    {"name": "d_pessoas", "displayName": "Custo da hora parada",
     "query": "SELECT nome, papel, SUM(custo_ocioso) AS custo_parado FROM utilizacao_pessoa_semana "
              "WHERE semana > DATE'2026-07-24' GROUP BY nome, papel ORDER BY custo_parado DESC LIMIT 15"},
    {"name": "d_fornecedores", "displayName": "Entregas por fornecedor",
     "query": "SELECT fornecedor, COUNT(*) AS entregas, SUM(prazo_real_dias) / NULLIF(SUM(prazo_prometido_dias), 0) "
              "AS prazo_real_div_prometido, AVG(CASE WHEN em_atraso THEN 1.0 ELSE 0.0 END) * 100 AS pct_atraso "
              "FROM lakehouse_vertice.silver.entregas_fornecedor GROUP BY fornecedor ORDER BY entregas DESC"},
]

def widget(name, dataset_name, spec):
    query = next(d["query"] for d in datasets if d["name"] == dataset_name)
    return {"name": name,
            "datasetNames": [dataset_name],
            "named_queries": [{"name": "q_" + dataset_name, "query": query, "dataset": dataset_name}],
            "spec": spec}

def counter(label, fmt):
    return {"version": 2, "widgetType": "counter",
            "encodings": {"value": {"fieldName": "valor", "displayName": label, "format": fmt}}}

pages = [
    {"name": "portfolio", "displayName": "Portfólio", "pageType": "PAGE_TYPE_CANVAS", "layout": [
        {"position": {"x": 0, "y": 0, "width": 2, "height": 2},
         "widget": widget("w_carteira", "d_carteira",
             counter("Carteira (R$)", {"type": "currency", "currencyStyle": "symbol"}))},
        {"position": {"x": 2, "y": 0, "width": 2, "height": 2},
         "widget": widget("w_spi", "d_spi",
             counter("SPI", {"type": "number", "minimumFractionDigits": 2, "maximumFractionDigits": 2}))},
        {"position": {"x": 4, "y": 0, "width": 2, "height": 2},
         "widget": widget("w_cpi", "d_cpi",
             counter("CPI", {"type": "number", "minimumFractionDigits": 2, "maximumFractionDigits": 2}))},
        {"position": {"x": 0, "y": 2, "width": 6, "height": 4},
         "widget": widget("w_estouro", "d_estouro",
             {"version": 2, "widgetType": "bar", "encodings": {
                 "y": {"fieldName": "projeto", "displayName": "Projeto"},
                 "x": {"fieldName": "estouro_previsto", "displayName": "Estouro (R$)",
                       "format": {"type": "currency"}},
                 "color": {"fieldName": "situacao", "displayName": "Situação"}}})},
        {"position": {"x": 0, "y": 6, "width": 6, "height": 6},
         "widget": widget("w_projetos", "d_projetos",
             {"version": 2, "widgetType": "table", "encodings": {"columns": [
                 {"fieldName": "projeto", "displayName": "Projeto"},
                 {"fieldName": "cliente", "displayName": "Cliente"},
                 {"fieldName": "situacao", "displayName": "Situação"},
                 {"fieldName": "spi", "displayName": "SPI", "format": {"type": "number", "minimumFractionDigits": 2}},
                 {"fieldName": "cpi", "displayName": "CPI", "format": {"type": "number", "minimumFractionDigits": 2}},
                 {"fieldName": "estouro_previsto", "displayName": "Estouro (R$)", "format": {"type": "currency"}},
                 {"fieldName": "melancia", "displayName": "Melancia"}]}})},
    ]},
    {"name": "pessoas", "displayName": "Pessoas", "pageType": "PAGE_TYPE_CANVAS", "layout": [
        {"position": {"x": 0, "y": 0, "width": 6, "height": 4},
         "widget": widget("w_pessoas", "d_pessoas",
             {"version": 2, "widgetType": "bar", "encodings": {
                 "y": {"fieldName": "nome", "displayName": "Nome"},
                 "x": {"fieldName": "custo_parado", "displayName": "Custo Parado (R$)",
                       "format": {"type": "currency"}},
                 "color": {"fieldName": "papel", "displayName": "Papel"}}})},
    ]},
    {"name": "fornecedores", "displayName": "Fornecedores", "pageType": "PAGE_TYPE_CANVAS", "layout": [
        {"position": {"x": 0, "y": 0, "width": 6, "height": 6},
         "widget": widget("w_fornecedores", "d_fornecedores",
             {"version": 2, "widgetType": "table", "encodings": {"columns": [
                 {"fieldName": "fornecedor", "displayName": "Fornecedor"},
                 {"fieldName": "entregas", "displayName": "Entregas"},
                 {"fieldName": "prazo_real_div_prometido", "displayName": "Prazo Real/Prometido",
                  "format": {"type": "number", "minimumFractionDigits": 2}},
                 {"fieldName": "pct_atraso", "displayName": "% Atraso", "format": {"type": "percent"}}]}})},
    ]},
]

OUT.write_text(json.dumps({"datasets": datasets, "pages": pages}, ensure_ascii=False, indent=2) + "\n",
               encoding="utf-8")
print("OK")