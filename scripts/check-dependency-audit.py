"""Validate and summarize the extracted kernel-expression dependency graph."""
import collections
import json
import pathlib
import re
import subprocess

root = pathlib.Path(".")
lake = root / ".lake"
graph = lake / "irhr-dependency-graph.jsonl"
workflow = (root / ".github/workflows/lean.yml").read_text()
match = re.search(r"expected\s*=\s*\{([\s\S]*?)\}", workflow)
if not match:
    raise SystemExit("Cannot read the authoritative verification list")
expected = {"IRHR." + n for n in re.findall(r'"([^"]+)"', match.group(1))}
allowed = {"propext", "Classical.choice", "Quot.sound"}
nodes, unresolved, roots, edges, footer = {}, {}, set(), set(), None
for line in graph.read_text().splitlines():
    record = json.loads(line)
    kind, *fields = record
    if footer is not None:
        raise SystemExit("Unexpected record after completion footer")
    if kind == "root":
        (name,) = fields
        if name in roots:
            raise SystemExit(f"Duplicate root: {name}")
        roots.add(name)
    elif kind == "node":
        name, decl_kind, module, availability = fields
        if name in nodes:
            raise SystemExit(f"Duplicate node: {name}")
        nodes[name] = (decl_kind, module, availability)
    elif kind == "unresolved":
        name, availability = fields
        if name in unresolved or name in nodes:
            raise SystemExit(f"Duplicate unresolved node: {name}")
        unresolved[name] = availability
    elif kind == "edge":
        src, label, dst = fields
        edges.add((src, label, dst))
    elif kind == "complete":
        footer = tuple(map(int, fields))
    else:
        raise SystemExit(f"Unknown record: {kind}")
if footer != (len(roots), len(nodes) + len(unresolved)):
    raise SystemExit("Missing or inconsistent extraction footer")
missing = expected - roots
if missing:
    raise SystemExit(f"Missing audited roots: {sorted(missing)}")
if roots - (nodes.keys() | unresolved.keys()):
    raise SystemExit("Root without node or explicit unresolved record")
for src, label, dst in edges:
    if src not in nodes or dst not in (nodes.keys() | unresolved.keys()):
        raise SystemExit(f"Unrecorded edge: {src} {label} {dst}")
if unresolved:
    diagnostic = {
        name: {"availability": availability, "is_root": name in roots,
               "incoming_edges": sorted((src, label) for src, label, dst in edges if dst == name)}
        for name, availability in unresolved.items()
    }
    (lake / "irhr-dependency-diagnostic.json").write_text(json.dumps(diagnostic, indent=2) + "\n")
    print(json.dumps(diagnostic, indent=2))
    raise SystemExit(f"Kernel references remain unresolved: {len(unresolved)}; graph NOT validated")
for name, (kind, _, availability) in nodes.items():
    if kind in {"definition", "theorem", "opaque"} and availability != "value":
        raise SystemExit(f"Missing body: {name}")
adj = collections.defaultdict(set)
project_edges = collections.defaultdict(set)
for src, label, dst in edges:
    adj[src].add(dst)
    if src in roots and dst in roots:
        project_edges[src].add((label, dst))

def closure(start):
    found, todo = set(), list(start)
    while todo:
        name = todo.pop()
        if name not in found:
            found.add(name)
            todo.extend(adj[name] - found)
    return found

if closure(roots) != nodes.keys():
    raise SystemExit("Unreachable nodes in graph")
axioms = {n for n, (kind, _, _) in nodes.items() if kind == "axiom"}
unexpected = axioms - allowed
if unexpected:
    raise SystemExit(f"Unexpected axiom nodes (including structural closure): {sorted(unexpected)}")
details = {}
for n in sorted(expected):
    reachable = closure([n])
    details[n] = {
        "direct_project_edges": sorted(project_edges[n]),
        "transitive_project_declarations": sorted((reachable & roots) - {n}),
        "reachable_count_including_self": len(reachable),
        "axiom_nodes": sorted(reachable & axioms),
        "mentions_RiemannHypothesis_definition": "RiemannHypothesis" in reachable,
    }
summary = {
    "commit": subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip(),
    "audited_roots": len(expected),
    "project_roots_including_generated": len(roots),
    "reachable_declarations": len(nodes),
    "distinct_labeled_edges": len(edges),
    "edge_kinds": dict(collections.Counter(label for _, label, _ in edges)),
    "axioms": sorted(axioms),
    "missing_audited_roots": [],
    "unresolved_edges": 0,
    "declarations": details,
}
(lake / "irhr-dependency-summary.json").write_text(json.dumps(summary, indent=2) + "\n")
print(json.dumps({k: v for k, v in summary.items() if k != "declarations"}, indent=2))
print("DEPENDENCY GRAPH VALIDATED")
