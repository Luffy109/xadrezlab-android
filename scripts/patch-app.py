#!/usr/bin/env python3
"""Assemble the versioned patch fragments and apply them to the extracted Android project."""
from pathlib import Path
import sys

fragment_dir = Path(__file__).resolve().parent / "patch-app"
fragments = sorted(fragment_dir.glob("[0-9][0-9].txt"))
if len(fragments) != 10:
    raise SystemExit(f"Esperava 10 partes do patch em {fragment_dir}, encontrei {len(fragments)}")
source = "".join(path.read_text(encoding="utf-8") for path in fragments)
namespace = {"__name__": "__main__", "__file__": str(fragment_dir / "combined_patch.py")}
exec(compile(source, namespace["__file__"], "exec"), namespace)

# Mark this maintenance build as the next app version.
gradle_file = Path(sys.argv[1]) / "app/build.gradle"
if gradle_file.exists():
    gradle_text = gradle_file.read_text(encoding="utf-8")
    if "versionCode 3" in gradle_text:
        gradle_text = gradle_text.replace("versionCode 3", "versionCode 5", 1)
    if "versionName '0.3.0'" in gradle_text:
        gradle_text = gradle_text.replace("versionName '0.3.0'", "versionName '0.5.0'", 1)
    gradle_file.write_text(gradle_text, encoding="utf-8")
