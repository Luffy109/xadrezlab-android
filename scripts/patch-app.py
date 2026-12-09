#!/usr/bin/env python3
"""Assemble the versioned patch fragments and apply them to the extracted Android project."""
from pathlib import Path
import sys

fragment_dir = Path(__file__).resolve().parent / "patch-app"
fragments = sorted(fragment_dir.glob("[0-9][0-9].txt"))
if len(fragments) != 13:
    raise SystemExit(f"Esperava 13 partes do patch em {fragment_dir}, encontrei {len(fragments)}")
source = "\n".join(path.read_text(encoding="utf-8") for path in fragments) + "\n"
namespace = {"__name__": "__main__", "__file__": str(fragment_dir / "combined_patch.py")}
exec(compile(source, namespace["__file__"], "exec"), namespace)

gradle_file = Path(sys.argv[1]) / "app/build.gradle"
if gradle_file.exists():
    gradle_text = gradle_file.read_text(encoding="utf-8")
    if "versionCode 3" in gradle_text:
        gradle_text = gradle_text.replace("versionCode 3", "versionCode 9", 1)
    if "versionName '0.3.0'" in gradle_text:
        gradle_text = gradle_text.replace("versionName '0.3.0'", "versionName '0.9.0'", 1)
    gradle_file.write_text(gradle_text, encoding="utf-8")
