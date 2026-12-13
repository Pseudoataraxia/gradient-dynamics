#!/usr/bin/env python3
"""Audit the v0.1.0 catalogue and, optionally, inspect elaborated Lean declarations."""
import argparse
import csv
from pathlib import Path
import re
import subprocess
import tempfile

root = Path(__file__).resolve().parents[1]
src = root / "GradientDynamics"
bundle = root / "commitments" / "v0.1.0"
ids = [f"S{i:02}" for i in range(1, 31)]


def check(condition, message):
    if not condition:
        raise SystemExit(message)


def catalogue():
    index = (root / "STATEMENTS.md").read_text(encoding="utf-8")
    imports = (root / "GradientDynamics.lean").read_text(encoding="utf-8")
    check(sorted(p.stem for p in src.glob("S[0-9]*.lean")) == ids, "Unexpected statement list")
    for p in [root / "GradientDynamics.lean", *sorted(src.glob("*.lean"))]:
        text = p.read_text(encoding="utf-8")
        code = re.sub(r"/-.*?-/", "", text, flags=re.DOTALL)
        check(not re.search(r"\b(axiom|admit|sorryAx|unsafe|opaque)\b", code), str(p))
        name = p.stem
        target = name in ids
        check(text.count("sorry") == int(target), f"Placeholder count in {name}")
        if target:
            check(f"namespace GradientDynamics.{name}" in text, name)
            check(text.count("theorem statement : Statement := sorry") == 1, name)
            check(f"public import GradientDynamics.{name}\n" in imports, name)
            check(f"[{name}](GradientDynamics/{name}.lean)" in index, name)
    seen = set()
    with (bundle / "MANIFEST.tsv").open(encoding="utf-8") as f:
        rows = list(csv.DictReader(f, delimiter="\t"))
    check(len(rows) == 20 and len({r["snapshot"] for r in rows}) == 20, "Snapshot count")
    for row in rows:
        check(re.fullmatch("[0-9a-f]{64}", row["sha256"]), "Invalid SHA-256")
        seen.update(row["statements"].split(","))
    check(seen == set(ids), "Manifest coverage")
    for md in [*root.glob("*.md"), *(root / "docs").glob("*.md")]:
        for ref in re.findall(r"\]\(([^)]+)\)", md.read_text(encoding="utf-8")):
            if "://" not in ref:
                check((md.parent / ref.split("#")[0]).exists(), f"Broken link in {md.name}: {ref}")
    print("Catalogue: 30 statements, 30 intentional placeholders, 20 snapshot records.")


def inspect_lean():
    commands = ["import GradientDynamics"]
    for name in ids:
        for suffix in ("Statement", "statement"):
            commands.append(f"#print axioms GradientDynamics.{name}.{suffix}")
    with tempfile.TemporaryDirectory() as d:
        path = Path(d) / "Audit.lean"
        path.write_text("\n".join(commands) + "\n", encoding="utf-8")
        result = subprocess.run(["lake", "env", "lean", str(path)], cwd=root, text=True,
                                stdout=subprocess.PIPE, check=True).stdout
    for name in ids:
        for suffix in ("Statement", "statement"):
            key = f"GradientDynamics.{name}.{suffix}"
            match = re.search(r"['‘]" + re.escape(key) + r"['’] (?:depends on axioms:\s*\[([^\]]*)\]|does not depend on any axioms)", result)
            check(match, f"Cannot read Lean axiom report for {key}\n{result[:360]}")
            axioms = set((match[1] or "").split(",")) - {""}
            axioms = {a.strip() for a in axioms}
            check(("sorryAx" in axioms) == (suffix == "statement"), f"Placeholder mismatch: {key}")
            check(axioms <= {"propext", "Classical.choice", "Quot.sound", "sorryAx"}, f"{key}: {axioms}")
    print("Lean: all 30 proposition definitions exclude sorryAx. All 30 theorem stubs use it.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", action="store_true", help="inspect the declarations after lake build")
    args = parser.parse_args()
    catalogue()
    if args.lean:
        inspect_lean()
