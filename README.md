# XadrezLab — Android v0.5

Aplicativo Android nativo para estudar e revisar partidas de xadrez. O tabuleiro, as regras e a análise do Stockfish funcionam localmente no aparelho.

## Recursos desta versão

- Tabuleiro interativo com seleção de peças e realce de casas legais.
- Importação e exportação de partidas em PGN.
- Histórico de lances clicável, com navegação para qualquer posição.
- Controles para início, lance anterior, próximo lance, fim, desfazer e reiniciar.
- Análise de posição com tempo configurável.
- Botão para aplicar no tabuleiro o melhor lance sugerido pelo Stockfish.
- Revisão completa com velocidades ajustáveis e estimativa de tempo restante.
- Relatório com gráfico de avaliação, momentos críticos, alternativa recomendada e explicações contextuais.
- Linhas críticas tocáveis para saltar diretamente à posição correspondente.

## Gerar o APK

O repositório contém um fluxo automático de compilação no GitHub Actions.

1. Abra a aba **Actions**.
2. Selecione **Build XadrezLab APK** e abra a execução mais recente.
3. Aguarde a conclusão com sucesso e baixe **XadrezLab-Android-APK**.
4. Extraia o ZIP e instale `app-debug.apk` no Android.

O APK é uma compilação de depuração, não uma versão assinada para a Play Store. Como as compilações de depuração podem usar chaves diferentes, talvez seja necessário desinstalar uma versão antiga antes de instalar a nova.

## Desempenho e privacidade

- chess.js e os arquivos JavaScript/WebAssembly do Stockfish são incluídos no APK. Depois da instalação, a análise funciona sem depender de downloads externos.
- As partidas são analisadas no próprio aparelho. O PGN não é enviado a um servidor do XadrezLab.
- A análise de posição oferece limites de tempo de aproximadamente 0,9 s, 1,6 s e 3 s.
- A revisão rápida usa cerca de 80 ms por posição; as opções equilibrada e detalhada usam 180 ms e 350 ms. A análise mais demorada pode encontrar melhores candidatos, mas leva mais tempo.
- O motor utiliza a edição Lite Single-Thread do Stockfish 19.0.1, escolhida para manter boa compatibilidade com aparelhos Android.

## Limitações conhecidas e próximos passos

- As explicações são baseadas na variação da avaliação, nos lances candidatos e em alguns sinais objetivos da posição.
- A identificação automática de padrões táticos específicos (garfo, cravada, ataque descoberto, peça pendurada) ainda não está completa.
- A classificação por centipawns é aproximada e não representa uma métrica oficial de precisão de plataformas de xadrez.

## Dependências e licenças

- Stockfish.js 19.0.1: GPL-3.0.
- chess.js 1.4.0: BSD-2-Clause.
- AndroidX WebKit: Apache-2.0.

Preserve os avisos de licença das dependências ao redistribuir versões modificadas.
