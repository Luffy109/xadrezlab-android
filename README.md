# XadrezLab — Android v0.4

Aplicativo Android nativo para estudar e revisar partidas de xadrez. A interface roda em uma WebView local e o Stockfish analisa as posições no próprio aparelho.

## O que funciona nesta versão

- Tabuleiro interativo com regras legais via chess.js 1.4.0.
- Importação e exportação de partidas em PGN.
- Histórico de lances clicável: tocar em qualquer lance leva o tabuleiro àquela posição.
- Navegação para início, lance anterior, próximo lance e fim da partida, além de desfazer e reiniciar.
- Análise de posição com avaliação, melhor lance e variante principal pelo Stockfish.js 19.0.1 Lite Single-Thread.
- Revisão da partida inteira com progresso, estimativa de tempo e três velocidades por posição.
- Linhas críticas do relatório podem ser tocadas para voltar diretamente ao lance correspondente.

## Gerar o APK

O repositório contém um fluxo automático de compilação no GitHub Actions.

1. Abra a aba **Actions**.
2. Selecione **Build XadrezLab APK** e abra a execução mais recente.
3. Aguarde a conclusão com sucesso e baixe **XadrezLab-Android-APK**.
4. Extraia o ZIP e instale `app-debug.apk` no Android.

O APK é uma compilação de depuração para testes, não uma versão assinada para publicação na Play Store. Como as compilações de depuração podem usar chaves diferentes, talvez seja necessário desinstalar uma versão antiga antes de instalar a nova.

## Desempenho e privacidade

- chess.js e os arquivos JavaScript/WebAssembly do Stockfish ficam empacotados dentro do APK. Depois da instalação, o tabuleiro e as análises podem funcionar sem internet.
- As análises rodam localmente no aparelho. O PGN não é enviado a um servidor do XadrezLab.
- A revisão rápida usa cerca de 100 ms por posição; as opções equilibrada e detalhada usam 250 ms e 500 ms. Mais tempo por posição pode melhorar a análise, mas deixa a revisão mais demorada.
- A edição Lite Single-Thread é mais leve, mas menos forte que a edição completa.

## O que ainda falta

- Reconhecimento automático de padrões táticos como garfo, cravada, ataque descoberto e peça pendurada.
- Explicações mais completas sobre o motivo de cada lance ser bom ou ruim.
- Ajustes avançados de profundidade, tempo e força do motor.

A classificação de lances desta versão é heurística e baseada na perda estimada de avaliação; ela não substitui uma explicação tática completa.

## Dependências e licenças

- Stockfish.js 19.0.1: GPL-3.0.
- chess.js 1.4.0: BSD-2-Clause.
- AndroidX WebKit: Apache-2.0.

Preserve os avisos de licença das dependências ao redistribuir versões modificadas.
