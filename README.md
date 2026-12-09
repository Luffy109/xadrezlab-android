# XadrezLab — Android v0.8

Aplicativo Android para jogar, estudar e revisar partidas de xadrez. O tabuleiro, as regras e a análise do Stockfish funcionam localmente no aparelho.

## O que há nesta versão

- Tela de análise com tabuleiro, histórico, avaliação e professor Mestre Xeque integrados.
- Importação de PGN por texto ou arquivo, com nomes dos jogadores lidos das tags `White` e `Black`.
- Revisão lance a lance com classificação, explicação, melhor alternativa e seta no tabuleiro.
- **Resumo pós-partida** com comentário contextualizado sobre acontecimentos reais da partida.
- Gráfico da avaliação do Stockfish com área preenchida, referência de equilíbrio, marcadores por classificação e pontos clicáveis para abrir a revisão na posição correspondente.
- Comparação de precisão, rating experimental e contagem de classificações para brancas e pretas.
- Estatísticas avançadas de abertura, táticas e estratégia, com detalhes adicionais expansíveis.
- Compartilhamento do resumo por meio do menu do Android ou cópia do texto; opção de iniciar nova partida.
- O resumo e o professor reutilizam o mesmo conjunto de avaliações do motor. Abrir o resumo ou navegar para a revisão não inicia uma segunda análise.

## Precisão e métricas

A precisão por lance usa a curva Win%/Accuracy% publicada pelo Lichess, que converte a perda de probabilidade de vitória entre a melhor continuação e a jogada realizada em um valor percentual. A agregação por partida do XadrezLab usa uma adaptação simplificada com ponderação por volatilidade e média harmônica; ela **não é idêntica** à implementação completa do Lichess nem à métrica de precisão do Chess.com.

As classificações desta versão usam limites heurísticos baseados na perda de avaliação em centipawns:

- **Melhor:** a jogada realizada coincide com a primeira escolha do motor.
- **Excelente:** perda de até 18 centipawns.
- **Ótimo:** perda acima de 18 e até 65 centipawns.
- **Erro:** perda acima de 65 e até 220 centipawns.
- **Capivarada:** perda acima de 220 centipawns.
- **Chance Perdida:** caso especial em que o motor encontra uma vantagem claramente vencedora, mas a jogada não a aproveita.

Os limites são escolhas de produto do XadrezLab, não classificações oficiais de outra plataforma.

O **Rating da Partida** é um indicador experimental próprio, separado de Elo: `100 + 24 × (0,75 × precisão + 0,25 × qualidade das classificações)`. A qualidade das classificações é calculada pela média dos pesos internos: Melhor 100, Excelente 94, Ótimo 84, Erro 43, Chance Perdida 28 e Capivarada 8. O resultado é limitado pela escala natural aproximada de 100 a 2.500. Ele não foi calibrado com uma base de jogadores, não estima o Elo permanente e não reproduz a fórmula proprietária do Chess.com.

Abertura, táticas e estratégia são indicadores educacionais aproximados. Abertura combina precisão dos primeiros lances com sinais de desenvolvimento, ocupação central, estrutura de peões e roque. Táticas considera lances com capturas, xeques e mudanças relevantes de avaliação. Estratégia combina precisão de lances não táticos com indicadores posicionais simples. Esses indicadores não substituem análise humana de planos, profilaxia, casas fracas ou cálculo de variantes.

## Compilar o APK

O repositório contém um fluxo automático no GitHub Actions:

1. Abra **Actions**.
2. Selecione **Build XadrezLab APK** e abra a execução mais recente.
3. Baixe o artefato **XadrezLab-Android-APK**.
4. Extraia o ZIP e instale `app-debug.apk` no Android.

O APK é uma compilação de depuração, não uma versão assinada para a Play Store. Como compilações de depuração podem usar chaves diferentes, talvez seja necessário desinstalar a versão anterior antes de instalar a nova.

## Desempenho e privacidade

- chess.js e os arquivos JavaScript/WebAssembly do Stockfish são incluídos no APK. Depois da instalação, a análise funciona sem downloads externos.
- As partidas são analisadas localmente; o PGN não é enviado a um servidor do XadrezLab.
- O motor utiliza Stockfish 19.0.1 Lite Single-Thread para manter compatibilidade com aparelhos Android.
- A profundidade e o tempo disponíveis influenciam as avaliações e, consequentemente, as métricas do relatório.

## Referências de metodologia e design

- [Lichess — Accuracy](https://lichess.org/page/accuracy): documentação pública da curva Win%/Accuracy% e considerações sobre a agregação por partida.
- [Chess.com — How is Game Rating calculated in Game Review?](https://support.chess.com/en/articles/10773754-how-is-game-rating-calculated-in-game-review): descrição pública do indicador de desempenho por partida. O XadrezLab não afirma reproduzir sua fórmula.
- A interface adapta padrões de análise e aprendizagem conhecidos em plataformas de xadrez, mantendo componentes e implementação próprios.

## Próximos passos

- Melhorar o reconhecimento de temas táticos específicos, como ataques descobertos, cravadas, garfos e peças sobrecarregadas.
- Refinar os indicadores posicionais com explicações que mostrem por que uma estrutura ou plano é bom ou ruim.
- Desenvolver um módulo separado de aulas e treino contra o bot para aberturas e finais.

## Dependências e licenças

- Stockfish.js 19.0.1: GPL-3.0.
- chess.js 1.4.0: BSD-2-Clause.
- AndroidX WebKit: Apache-2.0.

Preserve os avisos de licença das dependências ao redistribuir versões modificadas.