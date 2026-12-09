# XadrezLab — Android v0.7

Aplicativo Android para jogar, estudar e revisar partidas de xadrez. O tabuleiro, as regras e a análise do Stockfish funcionam localmente no aparelho.

## Recursos desta versão

- Tela única de análise: tabuleiro, histórico, avaliação e professor ficam juntos.
- Importação de PGN por texto ou arquivo, com nomes dos jogadores lidos das tags `White` e `Black`.
- Professor-personagem Mestre Xeque, que comenta todos os lances depois da análise da partida.
- Seta no tabuleiro para visualizar a melhor alternativa na posição selecionada.
- Navegação lance a lance; tocar no histórico atualiza o comentário do professor e a posição do tabuleiro.
- Análise de posição individual, análise completa da partida e resumo dos momentos críticos.
- Aplicação da melhor jogada sugerida no tabuleiro.

## Referências de design e arquitetura

A interface segue padrões de análise e aprendizagem presentes no Chess.com e no Lichess: tabuleiro sempre visível, navegação pelas jogadas, avaliação visual, variantes clicáveis e revisão de erros. O código do Lichess é público sob AGPL-3.0/GPL-3.0; o XadrezLab implementa seus próprios componentes e adapta ideias de interação à arquitetura Android WebView existente.

## Gerar o APK

O repositório contém um fluxo automático de compilação no GitHub Actions.

1. Abra a aba **Actions**.
2. Selecione **Build XadrezLab APK** e abra a execução mais recente.
3. Baixe **XadrezLab-Android-APK**.
4. Extraia o ZIP e instale `app-debug.apk` no Android.

O APK é uma compilação de depuração, não uma versão assinada para a Play Store. Como as compilações de depuração podem usar chaves diferentes, talvez seja necessário desinstalar uma versão antiga antes de instalar a nova.

## Desempenho e privacidade

- chess.js e os arquivos JavaScript/WebAssembly do Stockfish são incluídos no APK. Depois da instalação, a análise funciona sem downloads externos.
- As partidas são analisadas no próprio aparelho; o PGN não é enviado a um servidor do XadrezLab.
- A análise individual oferece limites de tempo de aproximadamente 0,9 s, 1,6 s e 3 s.
- A análise completa examina cada posição da partida com limites de tempo configuráveis. A classificação e as explicações são aproximadas.
- O motor utiliza Stockfish 19.0.1 Lite Single-Thread para manter boa compatibilidade com aparelhos Android.

## Limitações conhecidas e próximos passos

- As explicações são baseadas na avaliação do motor, na variante principal e em sinais objetivos simples; ainda não reconhecem todos os temas táticos específicos.
- A aba de aulas e o bot de treino de aberturas e finais estão planejados para versões futuras.
- A classificação por centipawns é aproximada e não representa uma métrica oficial de precisão de plataformas de xadrez.

## Dependências e licenças

- Stockfish.js 19.0.1: GPL-3.0.
- chess.js 1.4.0: BSD-2-Clause.
- AndroidX WebKit: Apache-2.0.

Preserve os avisos de licença das dependências ao redistribuir versões modificadas.
