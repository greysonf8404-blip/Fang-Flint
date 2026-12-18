"""Rebuild graphify-out/ from src/. Run: ~/.graphify-venv/bin/python3 tools/graphify_local.py
shortcut: rewrites Luau `x += y` into plain Lua in a temp copy because graphify's Lua parser
stops at the first compound assignment; drop this when the parser supports Luau."""
import json, re, sys, tempfile
from pathlib import Path
from graphify.extract import extract
from graphify.build import build_from_json
from graphify.cluster import cluster, score_all
from graphify.analyze import god_nodes, surprising_connections, suggest_questions
from graphify.report import generate
from graphify.export import to_json

ROOT = Path(__file__).resolve().parent.parent
LINE = re.compile(r'^(\s*)([A-Za-z_][\w\.\[\]"\']*)\s*(\+|-|\*|/|%|\^|\.\.)=\s*(.+)$')
INLINE = re.compile(r'(\b[A-Za-z_][\w\.\[\]]*)\s*(\+|-|\*|/|\.\.)=\s*([^\s]+?)(?=\s+(?:end|else|elseif|if|for|local|return|while)\b|\s*$|;)')

def plain(text):
    out = []
    for line in text.split('\n'):
        m = LINE.match(line)
        if m:
            out.append(f"{m[1]}{m[2]} = {m[2]} {m[3]} ({m[4]})")
        else:
            out.append(INLINE.sub(lambda g: f"{g[1]} = {g[1]} {g[2]} {g[3]}", line))
    return '\n'.join(out)

with tempfile.TemporaryDirectory() as t:
    tmp = Path(t)
    for f in (ROOT / 'src').glob('*.lua'):
        (tmp / f.name).write_text(plain(f.read_text()))
    ext = extract(sorted(tmp.glob('*.lua')), cache_root=tmp, root=tmp)
    G = build_from_json(ext, root=str(tmp), directed=False)
    comms = cluster(G); coh = score_all(G, comms)
    def label(c, ns):
        top = max(ns, key=G.degree)
        files = [G.nodes[n].get('source_file', '') for n in ns]
        f = max(set(files), key=files.count).replace('.lua', '')
        return f"{f}: {G.nodes[top].get('label', top)}"
    labels = {c: label(c, ns) for c, ns in comms.items()}
    out = ROOT / 'graphify-out'; out.mkdir(exist_ok=True)
    to_json(G, comms, str(out / 'graph.json'), community_labels=labels, force=True)
    detect = {'files': {'code': [str(p) for p in tmp.glob('*.lua')]}, 'total_files': 5, 'total_words': 0, 'needs_graph': True, 'warning': None}
    (out / 'GRAPH_REPORT.md').write_text(generate(G, comms, coh, labels, god_nodes(G), surprising_connections(G, comms), detect, {'input': 0, 'output': 0}, str(ROOT / 'src'), suggested_questions=suggest_questions(G, comms, labels)), encoding='utf-8')
    print(f'graphify-out rebuilt: {G.number_of_nodes()} nodes, {G.number_of_edges()} edges')
    assert G.number_of_nodes() > 200, 'parser likely stopped early: check for new Luau syntax'
