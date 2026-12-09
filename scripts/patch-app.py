#!/usr/bin/env python3
"""Assemble the versioned patch fragments and apply them to the extracted Android project."""
from pathlib import Path
import sys

fragment_dir = Path(__file__).resolve().parent / "patch-app"
fragments = sorted(fragment_dir.glob("[0-9][0-9].txt"))
if len(fragments) != 9:
    raise SystemExit(f"Esperava 9 partes do patch em {fragment_dir}, encontrei {len(fragments)}")
source = "\n".join(path.read_text(encoding="utf-8") for path in fragments)
namespace = {"__name__": "__main__", "__file__": str(fragment_dir / "combined_patch.py")}
exec(compile(source, namespace["__file__"], "exec"), namespace)
