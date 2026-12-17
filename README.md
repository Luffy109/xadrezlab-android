# XadrezLab — Android v1.8

Aplicativo Android de xadrez com análise local do Stockfish, revisão guiada pelo Mestre Xeque e relatório pós-partida.

## Novidades da versão 1.8

- Corrigido o modo Jogar contra bots: o tabuleiro permanece visível durante a partida, enquanto o cartão do Mestre Xeque fica oculto para liberar espaço.
- Mantidos os controles do tabuleiro, a orientação das peças escolhida pelo jogador e a atualização dos lances contra o bot.

## Novidades da versão 1.7

- Mestre Xeque redesenhado como balão de conversa compacto ao lado de um retrato PNG próprio.
- Comparações e controles redundantes recolhidos para dar prioridade ao tabuleiro e à explicação do lance.
- Analisador com um único botão verde; analisa a partida inteira ou a posição atual se ainda não houver lances.
- Stockfish configurado na força máxima (Skill Level 20, sem limite de Elo, MultiPV 1), com orçamento de busca fixo mais alto e sem seletor de velocidade.
- Avaliação detalhada e melhor lance movidos para uma seção recolhida, mantendo as ferramentas disponíveis.

## Novidades da versão 1.6

- Novo modo Jogar contra bots, com cinco adversários originais: Pipoca, Bento, Faísca, Teca e Atlas.
- Perfis com níveis de habilidade diferentes e estilos próprios de seleção de lances usando o Stockfish local.
- Escolha de jogar de brancas, pretas ou aleatoriamente; respostas automáticas, desfazer o último turno, desistir e reiniciar.
- Partidas contra bots salvas na biblioteca local quando terminam.
- Os níveis são qualitativos, não ratings Elo calibrados. O modo funciona offline no aparelho e não inclui matchmaking online.

## Novidades da versão 1.5

- Revisão reorganizada para manter o Mestre Xeque imediatamente acima do tabuleiro em telas de celular.
- Cartão didático mais compacto, com comparação entre o lance jogado e a melhor alternativa, explicação principal e ações de navegação no mesmo lugar.
- Linha completa do motor recolhida por padrão para não empurrar o tabuleiro para baixo.
- Ao selecionar um momento crítico ou navegar entre lances revisados, o app leva o usuário de volta ao conjunto professor + tabuleiro.
- Controles de análise, relatório e importação continuam separados, em uma seção própria.

## Novidades da versão 1.4

- Pesquisa completa na Academia: a busca encontra termos em títulos, introduções, explicações, dicas, linhas de abertura, etiquetas e exercícios.
- Busca sem distinção de acentos, facilitando pesquisas como "oposicao" ou "tatica".
- Mantidas as 30 aulas, os filtros por categoria e nível, os exercícios interativos e o progresso salvo localmente.

## Novidades da versão 1.3

- Academia XadrezLab com biblioteca pesquisável de 30 aulas originais sobre fundamentos, aberturas, táticas, estratégia e finais.
- Aulas organizadas por nível, categoria e duração, com pesquisa por assunto e acompanhamento de progresso local.
- Exercícios interativos no tabuleiro: o aplicativo valida a legalidade do lance e confere a solução.
- Plano de estudo adaptativo a partir das últimas 30 partidas analisadas, considerando o lado escolhido pelo jogador.
- Textos didáticos escritos para o projeto; nomes e dados de aberturas baseados na coleção CC0 do Lichess. Regras conferidas com as Leis do Xadrez da FIDE.

## Novidades da versão 1.2

- Painel de desempenho com ratings atuais, recordes e retrospecto geral em Bullet, Blitz, Rápido e Diário.
- Resumo de vitórias, empates, derrotas e pontuação do mês de partidas selecionado.
- Filtro de partidas por modalidade (Bullet, Blitz, Rápida e Diária).
- Último nome de usuário público pesquisado lembrado localmente no aparelho.

## Novidades da versão 1.1

- Busca de perfil público do Chess.com pelo nome de usuário, sem senha ou autenticação.
- Lista de arquivos mensais públicos e importação individual de partidas em PGN.
- Integração com a API oficial somente de leitura; XadrezLab não é afiliado ao Chess.com.

## Novidades da versão 1.0

- Navegação mobile com Início, Analisar, Partidas e Mais.
- Tela inicial redesenhada com atalhos funcionais para importar PGNs, abrir o tabuleiro, revisar partidas e acessar o Mestre Xeque.
- Biblioteca local das últimas 20 partidas importadas, com acesso rápido para reabrir cada PGN.
- Visual mobile-first com cartões, hierarquia de ações e navegação inferior.

## Destaques preservados da versão 0.9

- Identidade visual renovada em carvão e verde de xadrez, com tabuleiro verde clássico, controles mais claros e contraste ajustado para celular.
- O Mestre Xeque compara explicitamente a jogada realizada com a melhor alternativa encontrada pelo Stockfish.
- Explicação didática em dois níveis: leitura simples e explicação técnica com perda estimada, profundidade e variante principal.
- Reconhecimento heurístico de temas concretos: ataque descoberto/linha aberta, garfo ou ataque duplo, cravada absoluta, peça que pode ser capturada e captura ou xeque disponível.
- Botão para ver a consequência no tabuleiro depois do lance, com setas e casas destacadas; a alternativa recomendada continua visível antes do lance.
- Histórico de jogadas marcado pelas categorias Melhor, Excelente, Ótimo, Erro, Chance Perdida e Capivarada.
- Resumo pós-partida, gráfico, precisão e estatísticas da versão 0.8 foram preservados.
- O treinador reutiliza as avaliações, variantes e melhor resposta já armazenadas no objeto `analysisData`; trocar entre resumo e revisão não inicia uma nova busca do motor.

## Como o professor funciona

O Stockfish identifica as avaliações e as variantes candidatas. Uma camada didática separada lê os dados da posição com `chess.js` para localizar relações geométricas simples entre as peças. Por exemplo, se uma peça sai de uma diagonal e deixa uma dama sob ataque de um bispo, o professor pode explicar a linha revelada e mostrar a seta dessa ameaça.

O reconhecimento tático é deliberadamente apresentado como heurístico. A versão 0.9 não promete identificar todos os garfos, cravadas, ataques descobertos, peças sobrecarregadas ou planos posicionais. As linhas do motor e as marcações ajudam a conferir a explicação, mas não transformam toda inferência em uma prova completa de tática.

## Métricas

A precisão continua baseada em uma adaptação da curva Win%/Accuracy% publicada pelo Lichess; não reproduz integralmente a implementação deles nem a métrica do Chess.com. O Rating da Partida segue sendo um indicador experimental próprio do XadrezLab, não Elo e não calibrado contra uma base de jogadores.

As classificações dos lances usam limites heurísticos em centipawns definidos pelo projeto. Não são os rótulos oficiais de outra plataforma.

## Importar partidas públicas do Chess.com

Na aba **Partidas**, digite o nome de usuário público, escolha um mês disponível e toque em uma partida para carregá-la no analisador. O painel de desempenho consulta o endpoint público de ratings e registros por modalidade. A integração usa a PubAPI somente de leitura: partidas privadas não são disponibilizadas. O XadrezLab é um projeto independente e não é afiliado ao Chess.com.

## Compilar o APK

O GitHub Actions gera o APK automaticamente quando os arquivos de patch são atualizados:

1. Abra **Actions** no repositório.
2. Selecione **Build XadrezLab APK**.
3. Abra a execução correspondente ao commit mais recente.
4. Baixe **XadrezLab-Android-APK**, extraia e instale `app-debug.apk`.

O APK é de depuração e não está assinado para publicação na Play Store. Pode ser necessário desinstalar uma versão de depuração anterior antes de instalar esta compilação.

## Privacidade e dependências

- chess.js e Stockfish 19.0.1 Lite Single-Thread são empacotados localmente.
- As partidas são analisadas no aparelho; o PGN não é enviado a um servidor do XadrezLab.
- Stockfish.js: GPL-3.0. chess.js: BSD-2-Clause. AndroidX WebKit: Apache-2.0.

Preserve os avisos e obrigações das licenças ao redistribuir versões modificadas.