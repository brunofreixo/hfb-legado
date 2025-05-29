import os
import re
import sys
from pathlib import Path
from collections import defaultdict
import heapq
from datetime import datetime, timedelta

# Configurações
PASTA = Path('.')  # Pasta com os arquivos .sql
DATA_FIXA = '28-05-2025'

# Expressions regulares
CREATE_RE = re.compile(r"CREATE\s+TABLE\s+`?(\w+)`?", re.IGNORECASE)
FK_RE = re.compile(r"FOREIGN\s+KEY\s+\(`?\w+`?\)\s+REFERENCES\s+`?(\w+)`?", re.IGNORECASE)
PREFIXO_RE = re.compile(r"^(\d{2}-\d{2}-\d{4})-(\d{2}\.\d{2}\.\d{2})-.+\.sql$")

# Lista de arquivos .sql
arquivos = list(PASTA.glob('*.sql'))

# Dicionários de mapeamento
cria_tabela = {}            # tabela -> nome do arquivo
dependencias = defaultdict(set)  # tabela -> tabelas que referenciam

tabela_timestamp = {}       # tabela -> datetime original (prefixo)

# Coleta as tabelas, timestamps e dependências
for arq in arquivos:
    nome = arq.name
    m_prefix = PREFIXO_RE.match(nome)
    if not m_prefix:
        continue
    data_str, hora_str = m_prefix.groups()
    dt_original = datetime.strptime(f"{data_str} {hora_str.replace('.',':')}", '%d-%m-%Y %H:%M:%S')

    conteudo = arq.read_text(encoding='utf-8')
    m_create = CREATE_RE.search(conteudo)
    if m_create:
        tabela = m_create.group(1)
        cria_tabela[tabela] = nome
        tabela_timestamp[tabela] = dt_original
        for fk in FK_RE.findall(conteudo):
            if fk != tabela:
                dependencias[tabela].add(fk)

# Constrói o grafo e indegree
grafo = defaultdict(list)
indegree = {t: 0 for t in cria_tabela}
for t, deps in dependencias.items():
    for dep in deps:
        if dep in cria_tabela:
            grafo[dep].append(t)
            indegree[t] += 1

# Kahn com heap para respeitar timestamp
heap = []
for t, deg in indegree.items():
    if deg == 0:
        heapq.heappush(heap, (tabela_timestamp[t], t))

ordem = []
while heap:
    _, t = heapq.heappop(heap)
    ordem.append(t)
    for v in grafo[t]:
        indegree[v] -= 1
        if indegree[v] == 0:
            heapq.heappush(heap, (tabela_timestamp[v], v))

# Verifica ciclos
if len(ordem) < len(cria_tabela):
    faltando = set(cria_tabela) - set(ordem)
    print(f"⚠️ Dependência circular: {faltando}")
    sys.exit(1)

# Cria pasta de saída
saida = PASTA / 'ordenadas'
saida.mkdir(exist_ok=True)

# Gera novos arquivos e imprime ordem
hora_base = datetime.strptime('10:00:00', '%H:%M:%S')
print("\n✅ Ordem de execução das migrations:\n")
for i, tabela in enumerate(ordem):
    nome_orig = cria_tabela[tabela]
    deps = sorted(dependencias.get(tabela, []))
    hora_i = (hora_base + timedelta(seconds=i)).strftime('%H.%M.%S')
    novo_nome = f"{DATA_FIXA}-{hora_i}-CREATE_TABLE_{tabela}.sql"
    # Copia
    destino = saida / novo_nome
    destino.write_text((PASTA / nome_orig).read_text(encoding='utf-8'), encoding='utf-8')
    dep_str = f"({', '.join(deps)})" if deps else '(sem dependências)'
    print(f"{novo_nome} {dep_str}")

print(f"\n📂 Arquivos copiados para: {saida.resolve()}")
print("✅ Fim da ordenação.\n")