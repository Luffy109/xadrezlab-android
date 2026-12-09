#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${1:?Informe a pasta do projeto Android extraído}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WEB_DIR="$PROJECT_DIR/app/src/main/assets/www"
TMP_DIR="${RUNNER_TEMP:-/tmp}/xadrezlab-vnext-deps"

mkdir -p "$WEB_DIR/vendor/stockfish" "$WEB_DIR/vendor/licenses" "$TMP_DIR/chess" "$TMP_DIR/stockfish"

# Pin and bundle chess.js, Stockfish.js and its WASM. No CDN is used at runtime.
npm pack chess.js@1.4.0 --pack-destination "$TMP_DIR" >/dev/null
CHESS_TARBALL="$TMP_DIR/chess.js-1.4.0.tgz"
test -s "$CHESS_TARBALL"
tar -xzf "$CHESS_TARBALL" -C "$TMP_DIR/chess"
CHESS_MODULE="$TMP_DIR/chess/package/dist/esm/chess.js"
test -s "$CHESS_MODULE"
cp "$CHESS_MODULE" "$WEB_DIR/vendor/chess.js"

npm pack stockfish@19.0.1 --pack-destination "$TMP_DIR" >/dev/null
STOCKFISH_TARBALL="$TMP_DIR/stockfish-19.0.1.tgz"
test -s "$STOCKFISH_TARBALL"
tar -xzf "$STOCKFISH_TARBALL" -C "$TMP_DIR/stockfish"
STOCKFISH_BIN="$TMP_DIR/stockfish/package/bin"
for asset in stockfish-19-lite-single.js stockfish-19-lite-single.wasm; do
  test -s "$STOCKFISH_BIN/$asset" || { echo "Arquivo obrigatório ausente: $asset"; exit 1; }
done
cp "$STOCKFISH_BIN/stockfish-19-lite-single.js" "$WEB_DIR/vendor/stockfish/"
cp "$STOCKFISH_BIN/stockfish-19-lite-single.wasm" "$WEB_DIR/vendor/stockfish/"

# Ship dependency notices alongside the bundled binaries.
for license in "$TMP_DIR/chess/package"/LICENSE*; do
  [ -f "$license" ] && cp "$license" "$WEB_DIR/vendor/licenses/chess-$(basename "$license")"
done
for license in "$TMP_DIR/stockfish/package"/LICENSE* "$TMP_DIR/stockfish/package"/Copying.txt; do
  [ -f "$license" ] && cp "$license" "$WEB_DIR/vendor/licenses/stockfish-$(basename "$license")"
done

test -s "$WEB_DIR/vendor/chess.js"
test -s "$WEB_DIR/vendor/stockfish/stockfish-19-lite-single.js"
test -s "$WEB_DIR/vendor/stockfish/stockfish-19-lite-single.wasm"

# Patch the timeline, UCI handshake, worker URL and Android WASM MIME handling.
python3 "$SCRIPT_DIR/patch-app.py" "$PROJECT_DIR"

node --check "$WEB_DIR/stockfish-worker.js"
python3 - "$WEB_DIR/index.html" "${RUNNER_TEMP:-/tmp}/xadrezlab-inline.mjs" <<'PY'
from pathlib import Path
import sys
html = Path(sys.argv[1]).read_text(encoding="utf-8")
start = html.index('<script type="module">') + len('<script type="module">')
end = html.index('</script>', start)
Path(sys.argv[2]).write_text(html[start:end], encoding="utf-8")
PY
node --check "${RUNNER_TEMP:-/tmp}/xadrezlab-inline.mjs"

echo "XadrezLab preparado: dependências locais, navegação dos lances e Stockfish corrigidos."
