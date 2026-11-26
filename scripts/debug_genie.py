#!/usr/bin/env python3
"""Debug: veja o que o Genie retorna para uma pergunta única."""
import json, sys, time
sys.path.insert(0, "scripts")
from genie import api

SPACE_ID = "SEU_GENIE_SPACE_ID"
PROFILE = "dev"


def perguntar(pergunta):
    r = api("post", f"/api/2.0/genie/spaces/{SPACE_ID}/start-conversation",
            PROFILE, {"content": pergunta})
    conv, msg = r["conversation_id"], r["message_id"]
    print(f"conversation={conv} message={msg}")
    for i in range(30):
        m = api("get", f"/api/2.0/genie/spaces/{SPACE_ID}/conversations/{conv}/messages/{msg}", PROFILE)
        st = m.get("status")
        if i % 5 == 0 or st in ("COMPLETED", "FAILED", "CANCELLED", "QUERY_RESULT_EXPIRED"):
            print(f"  [{i}s] status={st}")
        if st in ("COMPLETED", "FAILED", "CANCELLED", "QUERY_RESULT_EXPIRED"):
            break
        time.sleep(2)
    print(f"status final={st}")
    print(f"chaves da mensagem: {list(m.keys())}")
    for a in m.get("attachments", []) or []:
        print(f"  attachment keys: {list(a.keys())}")
        if a.get("text"):
            print(f"    texto: {a['text'].get('content', '')[:200]}")
        if a.get("query"):
            print(f"    sql: {a['query'].get('query', '')[:200]}")
        if a.get("query_result"):
            qr = a["query_result"]
            print(f"    query_result keys: {list(qr.keys())}")
            print(f"    data_array: {qr.get('data_array', [])[:5]}")
            print(f"    schema: {qr.get('schema', {})}")


if __name__ == "__main__":
    perguntar("Quantos projetos em andamento estão em situação crítica?")
