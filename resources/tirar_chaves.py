"""Tira as chaves do data lake do YAML do job e as guarda fora do Git.

Rode UMA vez, na pasta do bundle (a que tem o databricks.yml), depois do
`databricks bundle generate job`:

    python tirar_chaves.py
"""
import json
import pathlib
import re

arquivo = pathlib.Path("resources/ingestao.job.yml")
assert arquivo.exists(), (
    "não achei resources/ingestao.job.yml: rode na pasta do bundle "
    "(onde está o databricks.yml) e depois do generate"
)

yml = arquivo.read_text(encoding="utf-8")

chaves = {
    "s3_access_key_id": "AWS_ACCESS_KEY_ID",
    "s3_secret_access_key": "AWS_SECRET_ACCESS_KEY",
}

valores = {}
for var, param in chaves.items():
    achou = re.search(rf"{param}: (.+)", yml)
    assert achou, f"não achei {param} no YAML"
    valor = achou.group(1).strip().strip("\"'")
    # Proteção contra rodar duas vezes: o valor já virou ${var.xxx}
    assert not valor.startswith("${var."), (
        f"{param} já foi trocado por variável. O script já rodou: "
        "não rode de novo, senão o variable-overrides.json perde as chaves reais."
    )
    valores[var] = valor
    yml = re.sub(rf"{param}: .+", f"{param}: ${{var.{var}}}", yml)

bloco_variaveis = "variables:\n" + "".join(
    f"  {v}:\n    description: chave do data lake (o valor fica fora do Git)\n"
    for v in chaves
)
yml = bloco_variaveis + "\n" + yml
arquivo.write_text(yml, encoding="utf-8")

pasta = pathlib.Path(".databricks/bundle/dev")
pasta.mkdir(parents=True, exist_ok=True)
(pasta / "variable-overrides.json").write_text(json.dumps(valores), encoding="utf-8")

print("ok: as chaves saíram do YAML e foram para", pasta / "variable-overrides.json")