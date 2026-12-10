# Mundo em pedaços: como funciona e como pintar

## Em uma frase
O mundo não tem borda. Ele é dividido em **pedaços** (chunks) de 32 × 32 tiles. Os pedaços que você pintou à mão vêm da sua cena; os outros o jogo gera sozinho, com os mesmos tiles. Só os pedaços perto de você (e da vila) ficam "acordados".

| Palavra | O que é |
|---|---|
| Pedaço (chunk) | Um quadrado de 32 × 32 tiles (1024 × 1024 px). O pedaço (0, 0) vai da célula 0 até a 31 |
| Região | Uma cena (.tscn) onde você pinta o chão à mão. Pode cobrir vários pedaços |
| Acordado | Pedaço que roda a ecologia todo dia (3 × 3 em volta do caído e da vila) |
| Dormindo | Pedaço longe. Ele guarda o dia em que parou e, quando você volta, recupera até 20 dias de uma vez (o "resumo") |
| Carregado | Pedaço que já existe na memória (5 × 5 em volta). A tela só monta os que aparecem na câmera |

Os números estão em `assets/data/core/world.json`, nos blocos `world` (tamanhos e raios) e `worldgen` (rios, rochas e lagos do gerador).

## Arquivos novos

| Arquivo | Para que serve |
|---|---|
| `assets/art/tiles/chao.png` | O atlas dos tiles. **É aqui que você desenha** |
| `assets/art/tiles/chao_guia.png` | O mesmo atlas, ampliado, com o número e os cantos de cada peça |
| `assets/art/tiles/chao.tres` | O TileSet, com os Terrains já configurados (terra, água, rocha, trilha) |
| `world/regioes/inicio.tscn` | Região de exemplo: 3 × 3 pedaços em volta da chegada, com rio, lagoa, trilha e rochas |
| `src/core/sim/eco_world.gd` | O mundo em pedaços (simulação) |
| `src/core/sim/chunk_gen.gd` | O gerador dos pedaços não pintados |
| `src/core/sim/world_streaming.gd` | Decide quem acorda e quem dorme |
| `src/presentation/world/` | A tela: `world_view.gd` (monta e apaga pedaços), `region_library.gd` (lê suas regiões), `chao.gdshader` (mistura morto e vivo) |

## O atlas: morto e vivo
O `chao.png` tem duas metades iguais. A **esquerda é o chão morto**, como o mundo começa. A **direita é o mesmo chão vivo**. O jogo mistura as duas, célula por célula, conforme a ecologia melhora (em pontinhos, do jeito do pixel art). Você não precisa pintar a metade viva no editor: só desenhar.

| Linhas | O que tem |
|---|---|
| 0 | Terra (4 variações) e 3 manchas de poluição (óleo, lodo, ferrugem) |
| 1 e 2 | Transições terra ↔ água (as 16 combinações de cantos) |
| 3 e 4 | Transições terra ↔ trilha |
| 5 e 6 | Transições terra ↔ rocha |
| 7 | Água cheia (4 quadros de animação) e a frente do penhasco (4 peças) |

Regra de ouro: **mantenha cada peça no mesmo lugar**. Pode trocar todos os pixels, mas não mover peças. A sujeira da água, a cor da poluição e a sombra da Umbra são aplicadas pelo jogo, então desenhe tudo "limpo".

## Como pintar uma região
1. Abra `world/regioes/inicio.tscn` e clique no nó **Chao** (TileMapLayer).
2. No painel de baixo, abra a aba **TileMap** e depois **Terrains**.
3. Escolha o conjunto 0 e o terreno (terra, água, rocha ou trilha) e pinte. O Godot escolhe as transições sozinho.
4. A célula (0, 0) da cena é a (0, 0) do mundo. Os caídos chegam perto da célula (16, 16).
5. Salve e rode o jogo (F5).

Uma região nova: duplique `inicio.tscn`, pinte em outro lugar do mundo (por exemplo, perto de x = 300 para Riverfield) e acrescente o caminho em `world.json`, na lista `world.regions`.

| Cuidado | Por quê |
|---|---|
| Um pedaço com qualquer tile pintado é inteiro "seu" | As células vazias dele contam como terra. Pinte pedaços inteiros |
| Na borda entre o seu pedaço e um gerado, o rio pode não continuar | O gerador não sabe do seu rio. Leve o rio até a borda e, se quiser, pinte o pedaço vizinho também |
| Saves já existentes guardam o chão que já foi criado | Mudou a região? Comece uma partida nova para ver |
| Terreno de cada célula: 3 ou 4 cantos iguais decidem | Uma margem com metade água ainda é chão firme |

## O que cada terreno faz no jogo

| Terreno | Anda? | Planta? | Constrói? |
|---|---|---|---|
| Terra | sim | sim | sim |
| Água | devagar | não | não |
| Trilha | sim | não | sim |
| Rocha | não (bloqueia) | não | não |

## O que mudou por dentro
- O save foi para a **versão 5**. Saves antigos abrem como um mapa limitado (o mapa de antes, de um pedaço só).
- A tecla **Tab** agora mostra o mapa de calor por cima do chão de tiles.
- 88 testes passando (9 novos sobre o mundo em pedaços). Um dia de ecologia com 9 pedaços acordados custa uns 6 ms.

## Limites desta versão
- A ecologia não troca umidade e poluição entre pedaços vizinhos (cada pedaço é calculado sozinho). Quase não aparece, mas fica anotado.
- Plantas ainda são formas provisórias desenhadas em código (o próximo passo são os sprites de 4 estágios).
- O save guarda todos os pedaços visitados. Se o mundo explorado ficar enorme, o próximo passo é guardar só os que mudaram.
