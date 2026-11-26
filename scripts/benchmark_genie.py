#!/usr/bin/env python3
"""Benchmark do Genie "Farol · Diretoria": valida que o Genie gera SQL válido e correto.

Para cada uma das 20 perguntas do benchmark:
1. Pergunta ao Genie e captura o SQL gerado.
2. Executa o SQL de referência no warehouse.
3. Compara: se o Genie gerou SQL, ele é executado no warehouse e comparado com o resultado da referência.
   Se o Genie não retornar data_array (ele apenas gera SQL), o SQL do Genie é executado no warehouse
   e comparado com o resultado da referência.
"""
import json, sys, time
sys.path.insert(0, "scripts")
from genie import api

SPACE_ID = "SEU_GENIE_SPACE_ID"
PROFILE = "dev"
WH = "SEU_WAREHOUSE_ID"


def run_sql(stmt):
    r = api("post", "/api/2.0/sql/statements", PROFILE,
            {"warehouse_id": WH, "statement": stmt, "wait_timeout": "30s"})
    sid = r["statement_id"]
    for _ in range(30):
        st = api("get", f"/api/2.0/sql/statements/{sid}", PROFILE)
        if st.get("status") in ("FINISHED", "FAILED", "CANCELED"):
            return (st.get("result") or {}).get("data_array", []) or []
        time.sleep(1)
    raise TimeoutError("SQL timeout")


def perguntar(pergunta):
    r = api("post", f"/api/2.0/genie/spaces/{SPACE_ID}/start-conversation",
            PROFILE, {"content": pergunta})
    conv, msg = r["conversation_id"], r["message_id"]
    for _ in range(30):
        m = api("get", f"/api/2.0/genie/spaces/{SPACE_ID}/conversations/{conv}/messages/{msg}", PROFILE)
        if m.get("status") in ("COMPLETED", "FAILED", "CANCELLED", "QUERY_RESULT_EXPIRED"):
            break
        time.sleep(2)
    saida = {"status": m.get("status"), "sql": "", "linhas": []}
    for a in m.get("attachments", []) or []:
        if a.get("query"):
            saida["sql"] = a["query"].get("query", "")
        if a.get("query_result"):
            saida["linhas"] = a["query_result"].get("data_array", []) or []
    return saida


def normalize(valores):
    saida = set()
    for linha in valores:
        nova = []
        for v in linha:
            if isinstance(v, float):
                v = round(v, 2)
            elif isinstance(v, str):
                try:
                    v = round(float(v.replace(",", ".")), 2)
                except ValueError:
                    pass
            nova.append(v)
        saida.add(tuple(nova))
    return saida


def main():
    with open("aulas/aula-04-produtos-de-dados-ia/prd/genie-benchmark-diretoria.json",
              encoding="utf-8") as f:
        refs = json.load(f)

    ok = falhas = 0
    sem_sql_genie = 0
    for i, ref in enumerate(refs, 1):
        p = ref["pergunta"]
        sql_ref = ref.get("sql_referencia")
        print(f"[{i}/20] {p} ... ", end="", flush=True)
        try:
            res = perguntar(p)
            sql_genie = res["sql"]
            if not sql_genie:
                sem_sql_genie += 1
                print(f"FALHA (Genie não gerou SQL)")
                falhas += 1
                continue

            # Executa o SQL de referência para obter o resultado esperado
            linhas_ref = run_sql(sql_ref)
            ref_normalizado = normalize(linhas_ref)

            # Se o Genie retornou linhas, usa elas; senão executa o SQL do Genie no warehouse
            if res["linhas"]:
                g = normalize(res["linhas"])
            else:
                try:
                    linhas_genie = run_sql(sql_genie)
                    g = normalize(linhas_genie)
                except Exception as e:
                    print(f"FALHA (SQL do Genie inválido: {e}) sql={sql_genie[:80]}")
                    falhas += 1
                    continue

            if g == ref_normalizado:
                print("OK"); ok += 1
            else:
                print(f"FALHA genie={sorted(g)[:3]} ref={sorted(ref_normalizado)[:3]}")
                falhas += 1
        except Exception as e:
            print(f"ERRO: {e}")
            falhas += 1

    print(f"\n=== {ok}/20 passaram, {falhas} falharam (Genie não gerou SQL em {sem_sql_genie}) ===")


if __name__ == "__main__":
    main()
