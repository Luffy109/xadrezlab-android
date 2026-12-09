#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${1:?Informe a pasta do projeto Android extraído}"
WEB_DIR="$PROJECT_DIR/app/src/main/assets/www"
TMP_DIR="${RUNNER_TEMP:-/tmp}/xadrezlab-web-deps"

mkdir -p "$WEB_DIR/vendor/stockfish" "$WEB_DIR/vendor/licenses" "$TMP_DIR/chess" "$TMP_DIR/stockfish"

# Baixa versões fixadas e empacota as dependências junto ao APK.
npm pack chess.js@1.4.0 --pack-destination "$TMP_DIR" >/dev/null
CHESS_TARBALL="$(find "$TMP_DIR" -maxdepth 1 -type f -name 'chess.js-1.4.0.tgz' -print -quit)"
test -n "$CHESS_TARBALL"
tar -xzf "$CHESS_TARBALL" -C "$TMP_DIR/chess"
CHESS_MODULE="$(find "$TMP_DIR/chess/package" -type f -path '*/dist/esm/chess.js' -print -quit)"
if [ -z "$CHESS_MODULE" ]; then
  echo "Não encontrei a versão ESM de chess.js dentro do pacote npm."
  find "$TMP_DIR/chess/package" -maxdepth 4 -type f | sort
  exit 1
fi
cp "$CHESS_MODULE" "$WEB_DIR/vendor/chess.js"

npm pack stockfish@19.0.1 --pack-destination "$TMP_DIR" >/dev/null
STOCKFISH_TARBALL="$(find "$TMP_DIR" -maxdepth 1 -type f -name 'stockfish-19.0.1.tgz' -print -quit)"
test -n "$STOCKFISH_TARBALL"
tar -xzf "$STOCKFISH_TARBALL" -C "$TMP_DIR/stockfish"
STOCKFISH_BIN="$TMP_DIR/stockfish/package/bin"
for asset in stockfish-19-lite-single.js stockfish-19-lite-single.wasm; do
  if [ ! -s "$STOCKFISH_BIN/$asset" ]; then
    echo "Arquivo obrigatório do Stockfish não encontrado: $asset"
    exit 1
  fi
done
cp "$STOCKFISH_BIN/stockfish-19-lite-single.js" "$WEB_DIR/vendor/stockfish/"
cp "$STOCKFISH_BIN/stockfish-19-lite-single.wasm" "$WEB_DIR/vendor/stockfish/"

# Preserva os avisos de licença das dependências redistribuídas.
for license in "$TMP_DIR/chess/package"/LICENSE*; do
  [ -f "$license" ] && cp "$license" "$WEB_DIR/vendor/licenses/chess-$(basename "$license")"
done
for license in "$TMP_DIR/stockfish/package"/LICENSE* "$TMP_DIR/stockfish/package"/Copying.txt; do
  [ -f "$license" ] && cp "$license" "$WEB_DIR/vendor/licenses/stockfish-$(basename "$license")"
done

python3 - "$WEB_DIR/index.html" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
html = path.read_text(encoding="utf-8")
replacements = [
    (
        'const CHESS_MODULE_URL = "https://cdn.jsdelivr.net/npm/chess.js@1.4.0/+esm";',
        'const CHESS_MODULE_URL = "./vendor/chess.js";'
    ),
    (
        'let engineReady = false;\n    let analysisCancelled = false;',
        'let engineReady = false;\n    let engineReadyTimeout = null;\n    let analysisCancelled = false;'
    ),
    (
        'Seu laboratório de xadrez.</strong> Jogue no tabuleiro, importe um PGN e use o Stockfish para encontrar melhores lances e revisar decisões. As partidas são processadas no próprio aparelho; nesta versão, o motor e a biblioteca de regras são carregados da internet.',
        'Seu laboratório de xadrez.</strong> Jogue no tabuleiro, importe um PGN e use o Stockfish para encontrar melhores lances e revisar decisões. O motor e as regras ficam no próprio aplicativo; depois de instalado, a análise funciona sem depender de uma conexão com a internet.'
    ),
    (
        '''        if (line === "readyok") {
          engineReady = true;
          setEngineStatus("Stockfish pronto", "ready");
          return;
        }''',
        '''        if (line === "readyok") {
          engineReady = true;
          if (engineReadyTimeout !== null) {
            clearTimeout(engineReadyTimeout);
            engineReadyTimeout = null;
          }
          setEngineStatus("Stockfish pronto", "ready");
          setNotice("", "info");
          return;
        }'''
    ),
    (
        '''      worker.onerror = () => {
        engineReady = false;
        setEngineStatus("Falha ao carregar", "error");
        setNotice("O navegador não conseguiu carregar o Stockfish. Verifique a conexão e tente recarregar a página.");
        if (activeSearch) {
          activeSearch.reject(new Error("Falha ao carregar o Stockfish."));
          activeSearch = null;
        }
      };
      worker.postMessage("uci");''',
        '''      worker.onerror = (event) => {
        engineReady = false;
        if (engineReadyTimeout !== null) {
          clearTimeout(engineReadyTimeout);
          engineReadyTimeout = null;
        }
        setEngineStatus("Falha ao carregar", "error");
        const detail = event?.message ? " Detalhe: " + event.message : "";
        setNotice("O Stockfish não conseguiu iniciar. Feche e abra o aplicativo novamente." + detail);
        if (activeSearch) {
          if (activeSearch.timeout !== null) clearTimeout(activeSearch.timeout);
          activeSearch.reject(new Error("Falha ao carregar o Stockfish."));
          activeSearch = null;
        }
      };
      worker.onmessageerror = () => {
        setEngineStatus("Falha na comunicação", "error");
        setNotice("O aplicativo perdeu a comunicação com o Stockfish. Reinicie o app para tentar novamente.");
        if (activeSearch) {
          if (activeSearch.timeout !== null) clearTimeout(activeSearch.timeout);
          activeSearch.reject(new Error("Falha na comunicação com o Stockfish."));
          activeSearch = null;
        }
      };
      engineReadyTimeout = setTimeout(() => {
        if (!engineReady) {
          setEngineStatus("Motor demorando", "error");
          setNotice("O Stockfish não respondeu a tempo. Reinicie o aplicativo; se o problema continuar, envie o diagnóstico ao desenvolvedor.");
        }
      }, 25000);
      worker.postMessage("uci");'''
    ),
    (
        'setNotice("Não consegui iniciar o Stockfish. Abra o projeto por um servidor local ou hospedagem HTTPS, não diretamente como arquivo.");',
        'setNotice("Não consegui iniciar o Stockfish local do aplicativo. Feche e abra o app novamente e tente mais uma vez.");'
    ),
    (
        '''    function searchFen(fen, depth = 12) {
      return new Promise((resolve, reject) => {
        if (!engineReady || !worker) { reject(new Error("O Stockfish ainda está carregando.")); return; }
        if (activeSearch) { reject(new Error("Já existe uma análise em andamento.")); return; }
        activeSearch = { resolve, reject, latest: null };
        worker.postMessage("position fen " + fen);
        worker.postMessage("go depth " + depth);
      });
    }''',
        '''    function searchFen(fen, depth = 12) {
      return new Promise((resolve, reject) => {
        if (!engineReady || !worker) { reject(new Error("O Stockfish ainda está carregando.")); return; }
        if (activeSearch) { reject(new Error("Já existe uma análise em andamento.")); return; }
        const search = { resolve, reject, latest: null, timeout: null };
        search.timeout = setTimeout(() => {
          if (activeSearch !== search) return;
          activeSearch = null;
          try { worker.postMessage("stop"); } catch (_) {}
          reject(new Error("O Stockfish demorou demais para concluir esta análise. Tente novamente com uma posição mais simples."));
        }, 90000);
        activeSearch = search;
        try {
          worker.postMessage("position fen " + fen);
          worker.postMessage("go depth " + depth);
        } catch (error) {
          clearTimeout(search.timeout);
          activeSearch = null;
          reject(error);
        }
      });
    }'''
    ),
    (
        '''        const search = activeSearch;
        activeSearch = null;
        search.reject(new Error("Análise interrompida."));''',
        '''        const search = activeSearch;
        activeSearch = null;
        if (search.timeout !== null) clearTimeout(search.timeout);
        search.reject(new Error("Análise interrompida."));'''
    ),
    (
        '''          const search = activeSearch;
          activeSearch = null;
          search.resolve({ bestmove: line.split(/\\s+/)[1], score: search.latest?.score || null, depth: search.latest?.depth || 0, pv: search.latest?.pv || [] });''',
        '''          const search = activeSearch;
          activeSearch = null;
          if (search.timeout !== null) clearTimeout(search.timeout);
          search.resolve({ bestmove: line.split(/\\s+/)[1], score: search.latest?.score || null, depth: search.latest?.depth || 0, pv: search.latest?.pv || [] });'''
    ),
]

for old, new in replacements:
    if old not in html:
        raise SystemExit("Não encontrei um trecho esperado para atualizar o index.html: " + old[:90].replace("\n", " "))
    html = html.replace(old, new, 1)

path.write_text(html, encoding="utf-8")
PY

JAVA_FILE="$PROJECT_DIR/app/src/main/java/br/com/xadrezlab/MainActivity.java"
python3 - "$JAVA_FILE" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
source = path.read_text(encoding="utf-8")
source = source.replace(
    "import android.webkit.WebSettings;\n",
    "import android.webkit.WebSettings;\nimport java.io.IOException;\n",
    1,
)
old = '''        assetLoader = new WebViewAssetLoader.Builder()
                .addPathHandler("/assets/", new WebViewAssetLoader.AssetsPathHandler(this))
                .build();'''
new = '''        WebViewAssetLoader.AssetsPathHandler assetsHandler =
                new WebViewAssetLoader.AssetsPathHandler(this);
        assetLoader = new WebViewAssetLoader.Builder()
                .addPathHandler("/assets/", new WebViewAssetLoader.PathHandler() {
                    @Override
                    public WebResourceResponse handle(String path) {
                        if ("www/vendor/stockfish/stockfish-19-lite-single.wasm".equals(path)) {
                            try {
                                return new WebResourceResponse(
                                        "application/wasm",
                                        null,
                                        MainActivity.this.getAssets().open(path)
                                );
                            } catch (IOException error) {
                                return null;
                            }
                        }
                        return assetsHandler.handle(path);
                    }
                })
                .build();'''
if old not in source:
    raise SystemExit("Não encontrei a configuração original do WebViewAssetLoader em MainActivity.java")
if "import java.io.IOException;" not in source:
    raise SystemExit("Não foi possível adicionar o import de IOException")
source = source.replace(old, new, 1)
path.write_text(source, encoding="utf-8")
PY

cat > "$WEB_DIR/stockfish-worker.js" <<'WORKER'
/* Stockfish.js 19.0.1 — Lite Single-Thread, empacotado no APK. */
/* O WASM correspondente fica na pasta vendor/stockfish. */
const STOCKFISH_BASE = new URL("./vendor/stockfish/", self.location.href);
self.Module = self.Module || {};
self.Module.locateFile = (path) => new URL(path, STOCKFISH_BASE).href;

try {
  importScripts("./vendor/stockfish/stockfish-19-lite-single.js");
} catch (error) {
  self.postMessage("error Stockfish: " + (error?.message || String(error)));
  throw error;
}
WORKER

python3 - "$PROJECT_DIR/README.md" <<'PY'
from pathlib import Path
import sys
p = Path(sys.argv[1])
text = p.read_text(encoding='utf-8')
text = text.replace(
    '- Internet necessária nesta versão para carregar ' + chr(96) + 'chess.js' + chr(96) + ' e os arquivos WebAssembly/JavaScript do Stockfish a partir do jsDelivr. A interface fica empacotada dentro do APK.',
    '- A análise funciona offline depois da instalação: o fluxo de build baixa chess.js e Stockfish.js e os empacota dentro do APK. Internet é necessária apenas durante a compilação para obter essas dependências.'
)
text = text.replace(
    '- As análises rodam no próprio aparelho. O PGN não é enviado a um servidor do XadrezLab.',
    '- As análises rodam no próprio aparelho. O PGN não é enviado a um servidor do XadrezLab. Os arquivos do Stockfish.js são distribuídos sob GPL-3.0; consulte https://github.com/nmrugg/stockfish.js e preserve os avisos de licença ao redistribuir o app.'
)
p.write_text(text, encoding='utf-8')
PY

# Verificações de integridade e sintaxe antes de gerar o APK.
test -s "$WEB_DIR/vendor/chess.js"
test -s "$WEB_DIR/vendor/stockfish/stockfish-19-lite-single.js"
test -s "$WEB_DIR/vendor/stockfish/stockfish-19-lite-single.wasm"
node --check "$WEB_DIR/stockfish-worker.js"
python3 - "$WEB_DIR/index.html" "$TMP_DIR/index-inline.mjs" <<'PY'
from pathlib import Path
import sys
html = Path(sys.argv[1]).read_text(encoding='utf-8')
start = html.index('<script type="module">') + len('<script type="module">')
end = html.index('</script>', start)
Path(sys.argv[2]).write_text(html[start:end], encoding='utf-8')
PY
node --check "$TMP_DIR/index-inline.mjs"
echo "Dependências locais preparadas e JavaScript validado."
