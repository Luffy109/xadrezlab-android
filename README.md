# XadrezLab — Android v0.6

Aplicativo Android nativo para jogar, estudar e revisar partidas de xadrez. O tabuleiro, as regras e a análise do Stockfish funcionam localmente no aparelho.

## Recursos desta versão

- Interface dividida em três abas: **Partida**, **Professor** e **PGN**.
- Tabuleiro interativo com seleção de peças e realce de casas legais.
- Importação e exportação de partidas em PGN.
- Identificação dos jogadores a partir dos cabeçalhos `[White "..."]` e `[Black "..."]`, além de evento e data quando disponíveis.
- Histórico de lances clicável, com navegação para qualquer posição.
- Professor automático lance a lance: compara a jogada feita com a alternativa mais forte encontrada pelo Stockfish.
- Explicações em linguagem simples, classificação aproximada e linha sugerida.
- Seta no tabuleiro para ilustrar a melhor alternativa, destacando origem e destino.
- Análise de posição e botão para aplicar no tabuleiro o melhor lance sugerido.
- Revisão completa com gráfico de avaliação, momentos críticos e explicações contextuais.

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
- O professor automático realiza duas buscas curtas por lance; escolha entre velocidade rápida, equilibrada ou detalhada na aba Professor.
- A revisão completa continua oferecendo velocidades ajustáveis.
- O motor utiliza a edição Lite Single-Thread do Stockfish 19.0.1 para manter boa compatibilidade com aparelhos Android.

## Limitações conhecidas

- As explicações são baseadas na avaliação, nos lances candidatos e em alguns sinais objetivos da posição. Elas ajudam a estudar, mas não substituem a análise completa de um treinador.
- A identificação automática de padrões táticos específicos (garfo, cravada, ataque descoberto, peça pendurada) ainda está em evolução.
- A classificação por centipawns é aproximada e não representa uma métrica oficial de precisão de plataformas de xadrez.

## Dependências e licenças

- Stockfish.js 19.0.1: GPL-3.0.
- chess.js 1.4.0: BSD-2-Clause.
- AndroidX WebKit: Apache-2.0.

Preserve os avisos de licença das dependências ao redistribuir versões modificadas.
