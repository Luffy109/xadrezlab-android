# XadrezLab — Android v0.3

Aplicativo Android nativo para estudar e analisar partidas de xadrez. A interface roda em uma WebView local; as análises são feitas no próprio aparelho pelo Stockfish.

## Gerar o APK

O repositório já contém a automação de compilação. Todo envio para a branch `main` inicia o fluxo **Build XadrezLab APK** em GitHub Actions.

1. Abra a aba **Actions**.
2. Selecione **Build XadrezLab APK** e abra a execução mais recente.
3. Quando a execução terminar com sucesso, baixe o artefato **XadrezLab-Android-APK**.
4. Extraia o artefato e instale `app-debug.apk` no Android.

O APK é de depuração, adequado para instalar e testar. Não é uma versão assinada para publicação na Play Store.

## Recursos

- Tabuleiro interativo com regras legais via chess.js 1.4.0.
- Importação e exportação PGN.
- Melhor lance, avaliação e variante principal pelo Stockfish.js 19.0.1 Lite Single-Thread.
- Revisão lance a lance com classificação aproximada por perda de avaliação.
- Diagnóstico inicial dos pontos de atenção.

## Requisitos e limitações

- Android 6.0 (API 23) ou superior.
- O fluxo de compilação inclui chess.js e Stockfish.js dentro do APK; depois da instalação, as análises funcionam sem depender do jsDelivr ou de uma conexão com a internet.
- As análises rodam no aparelho; o PGN não é enviado a um servidor do XadrezLab.
- A classificação dos lances é heurística e ainda não identifica automaticamente padrões táticos como garfo, cravada ou peça pendurada.
- A edição Lite Single-Thread é mais leve, mas menos forte que a edição completa.

## Dependências e licenças

- Stockfish.js 19.0.1: GPL-3.0.
- chess.js 1.4.0: BSD-2-Clause.
- AndroidX WebKit: Apache-2.0.

Confira os avisos e licenças das dependências antes de distribuir publicamente uma versão modificada.
