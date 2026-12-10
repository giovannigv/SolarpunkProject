# Assets para gerar — versão 0.1

> **Data:** 09/12/2026 · **Para:** Giovanni (Nano Banana → PixelLab → Aseprite → Godot)
> **Base:** direção visual v0.2 (HD pixel art, estilo Kynseed), GDD v0.1, plano v0.4 (§4B, blocos B1 a B12).
> **Como usar:** comece pela **prioridade 1**. É o que já aparece na tela hoje com formas provisórias. Cada linha diz o tamanho, os quadros, o nome do arquivo e a pasta. Pode entregar aos poucos: cada PNG que chega, eu ligo no jogo.

---

## 1. Regras que valem para tudo

| Regra | Valor |
|---|---|
| Estilo | HD pixel art quente e detalhado, com o **clima** de Kynseed (sem copiar personagens, interface ou paleta) |
| Grade | Tiles de **32×32**. Detalhes pequenos em meia-grade de **16×16** |
| Vista | De cima, levemente inclinada (3/4), como Kynseed e Stardew |
| Luz no desenho | Luz vindo de cima e um pouco da esquerda. **Sem sombra projetada no chão** (o jogo desenha) |
| Fundo | **Transparente** (PNG com alfa). Nada de fundo branco |
| Contorno | Contorno escuro colorido (não preto puro), 1 px |
| Paleta | Base quente: ocre #C99A4A, terracota #B8643A, oliva #6B7A3A, madeira #8A5A36, musgo #4F7A3A, creme #F0E6D0. Até 48 cores no jogo todo |
| Cores de sistema | Cada uma só para uma coisa: Umbra #2B3555 · Strata #B9A6E0 e #6FF2E8 · Regeneração #9CFF6B · Ardium #B5D334 · Fumara #D9572B |
| Pés | Personagens e objetos: **pés (ou base) no meio da borda de baixo** do quadro |
| Animações | **Tira horizontal**: os quadros lado a lado, da esquerda para a direita, todos do mesmo tamanho |
| Direções | 4 direções: `down`, `up`, `left`, `right`. Se só fizer `right`, eu espelho para `left` |
| Nome do arquivo | `[categoria]_[nome]_[ação]_[direção]_[quadros]f.png`. Ex.: `char_caido_walk_down_6f.png` |
| Licença | Guarde o prompt e a ferramenta de cada imagem gerada com IA (plano §9) |

**Pastas no projeto:**

| Pasta | O que vai |
|---|---|
| `assets/art/tiles/` | Chão (o `chao.png`) |
| `assets/art/chars/` | Caídos, moradores, comerciantes |
| `assets/art/creatures/` | Inimigos e ninho |
| `assets/art/buildings/` | Construções da vila e de Riverfield |
| `assets/art/nature/` | Plantas, árvores, pedras, recursos no chão |
| `assets/art/props/` | Ruínas, túmulo, objetos soltos |
| `assets/art/icons/` | Ícones de itens, materiais e interface (16×16 ou 32×32) |
| `assets/art/portraits/` | Retratos 48×48 |
| `assets/art/ui/` | Logo, fundo do menu, capa |

**Quadros de animação (mínimo):**

| Animação | Quadros | Velocidade |
|---|---|---|
| Parado (`idle`) | 4 | lenta, respiração |
| Andar (`walk`) | 6 | um passo por 3 quadros |
| Golpe (`attack`) | 5 | o 3º quadro é o impacto |
| Ferramenta (`tool`: plantar, colher) | 5 | |
| Esquiva (`dodge`) | 4 | |
| Ferido (`hurt`) | 2 | |
| Morrer (`death`) | 5 | o último fica parado |
| Preparando ataque (`windup`, inimigos) | 3 | o jogador precisa **ver** que vem golpe |

---

## 2. Prioridade 1 — já está no jogo (troca as formas provisórias)

### A1. Chão (tiles)
Já existe o modelo: **`assets/art/tiles/chao.png`** (512×256). O guia ampliado é o `chao_guia.png`. Pinte por cima **sem mover as peças**.

| O quê | Peças | Observação |
|---|---|---|
| Terra (morta e viva) | 4 variações de cada | A **metade esquerda** do atlas é o chão morto; a **direita**, o mesmo chão vivo. O jogo mistura em pontinhos conforme a ecologia |
| Terra ↔ água | 16 transições (14 desenhadas + água cheia na linha 7) | Desenhe a água **limpa**: a sujeira é uma cor que o jogo põe por cima |
| Água cheia | 4 quadros de animação (linha 7) | Ondinhas suaves, loop |
| Terra ↔ trilha | 16 transições | Terra batida, pedrinhas |
| Terra ↔ rocha | 16 transições | Topo da rocha, com sombra na borda de baixo |
| Frente do penhasco | 4 peças (linha 7) | Paredão visto de frente |
| Manchas de poluição | 3 (óleo, lodo, ferrugem) | Com transparência |

### A2. Natureza

| Arquivo | Tamanho | Quadros | O que é |
|---|---|---|---|
| `nature_planta_muda.png` | 32×32 | 1 | Broto (vegetação < 0,2) |
| `nature_planta_arbusto.png` | 32×64 | 1 | Arbusto (0,2 a 0,6) |
| `nature_arvore_adulta.png` | 64×96 | 1 (+ 3 de vento, opcional) | Árvore madura (≥ 0,6). Dá sementes |
| `nature_arvore_morta.png` | 64×96 | 1 | Tronco seco do vale morto |
| `nature_pedra_[1-3].png` | 16×16 e 32×32 | 1 | Pedras soltas, enfeite |
| `nature_detalhe_[1-6].png` | 16×16 | 1 | Flores, cogumelos, tufos de grama, galhos |

### A3. O caído (o jogador)
Quadro **32×48**. Corpo visível de 40 a 46 px. Roupa de trabalhador da superfície (D38), remendada, com algum toque do céu (ele caiu de Solenne).

| Arquivo | Quadros | Direções |
|---|---|---|
| `char_caido_idle_[dir]_4f.png` | 4 | 4 |
| `char_caido_walk_[dir]_6f.png` | 6 | 4 |
| `char_caido_attack_[dir]_5f.png` | 5 | 4 (com o **bastão de cobre**) |
| `char_caido_tool_[dir]_5f.png` | 5 | 4 (plantar, colher) |
| `char_caido_dodge_[dir]_4f.png` | 4 | 4 |
| `char_caido_hurt_down_2f.png` | 2 | 1 |
| `char_caido_death_down_5f.png` | 5 | 1 |

Dica: cada caído novo é **outra pessoa** (D30). Se der, faça 3 variações de cabeça e cabelo (`char_caido_cabeca_[1-3]`) que eu monto sobre o mesmo corpo.

### A4. Inimigos, ninho e túmulo

| Arquivo | Quadro | Animações | O que é |
|---|---|---|---|
| `creature_rato_ferrugem_*` | 32×32 | idle 4, walk 6, windup 3, attack 4, death 4 (4 direções ou só `right`) | Rato com placas de ferrugem. Rápido e fraco |
| `creature_sapo_cuspidor_*` | 32×32 | idle 4, walk 6, windup 3, attack 4 (cuspe), death 4 | Sapo que cospe lodo e suja o chão |
| `creature_javali_lodo_*` | 64×64 | idle 4, walk 6, windup 3, attack 5, death 5 | Javali coberto de lodo. Lento e forte |
| `creature_cuspe_lodo_3f.png` | 16×16 | 3 | O projétil do sapo |
| `creature_ninho_ativo_4f.png` | 64×64 | 4 (pulsando) | Ninho da fauna mutada |
| `creature_ninho_purificando_4f.png` | 64×64 | 4 | Brilho verde #9CFF6B subindo |
| `creature_ninho_purificado.png` | 64×64 | 1 | O ninho morto, com plantinhas |
| `props_tumulo.png` | 32×32 | 1 | Monte de terra com um marco |
| `icons_sinete.png` | 16×16 e 32×32 | 1 | O implante do pescoço (Strata: violeta-pérola e ciano) |

### A5. Moradores e retratos

| Arquivo | Quadro | Animações | O que é |
|---|---|---|---|
| `char_morador_[1-6]_*` | 32×48 | idle 4, walk 6, tool 5 (4 direções) | 6 moradores diferentes (refugiados da Umbra, gente da superfície) |
| `char_caravana_*` | 64×64 | idle 4, walk 6 | Comerciante de Riverfield com carroça ou mula |
| `portrait_caido_[1-3].png` | 48×48 | 1 | Retratos do HUD (rosto e ombros) |
| `portrait_morador_[1-6].png` | 48×48 | 1 (+ 1 "preocupado", opcional) | Para o painel do lugar e os cartões de problema |

### A6. Construções da vila (já no jogo)
A base sempre alinhada à grade de 32. Cada uma com uma versão **"sem energia"** (luzes apagadas) quando faz sentido.

| Arquivo | Tamanho | Observação |
|---|---|---|
| `building_coracao.png` + `_fogo_4f` | 64×64 | O coração da vila: fogueira com marcos. O fogo é animado |
| `building_painel_solar.png` + `_umbra` | 32×64 | Painel em telhado de madeira; versão escura para a Umbra |
| `building_oficina.png` + `_sem_energia` | 96×96 | Bancada, ferramentas penduradas |
| `building_cisterna.png` | 64×64 | Tanque de madeira e argila |
| `building_estufa.png` + `_sem_energia` | 96×64 | Vidro remendado, verde dentro |
| `building_filtro.png` + `_sem_energia` | 64×64 | Torre com camadas de areia e carvão |
| `building_muro_[h/v/canto].png` | 32×32 | Muro de pedra e madeira, 3 peças que se encaixam |
| `building_obra_[1-3].png` | 32×32 | Andaime, para quando está sendo construído |
| `building_dano_[1-2].png` | 32×32 | Rachaduras e fumaça, por cima, quando leva dano |

### A7. Ícones dos materiais (já no HUD)

| Arquivo | Tamanho |
|---|---|
| `icons_sementes.png`, `icons_material_contaminado.png`, `icons_pecas.png`, `icons_comida.png`, `icons_energia.png`, `icons_achados.png`, `icons_vida.png`, `icons_folego.png` | 16×16 |

---

## 3. Prioridade 2 — fechar a Etapa 3 (blocos B1 e B2)

### A8. Riverfield (vila aberta, mesmo plano, D27)
Vila da superfície: porto no rio, moinhos, assembleia, casas com telhado vivo (narrativa §4.3). Honesta e modesta, "com brilho nos olhos" (D36).

| Arquivo | Tamanho | O que é |
|---|---|---|
| `building_rf_casa_[1-3].png` | 96×96 | Casas com telhado vivo (grama em cima) |
| `building_rf_moinho_4f.png` | 64×128 | Moinho de vento, pás animadas |
| `building_rf_porto.png` | 128×64 | Píer de madeira na beira do rio |
| `building_rf_assembleia.png` | 128×96 | Casa grande onde decidem juntos |
| `building_rf_barraca_troca.png` | 64×64 | Onde se troca (sem dinheiro, D35: balança e cestos) |
| `props_rf_[cerca, barril, cesto, varal]` | 32×32 | Enfeites de vila |

### A9. Interface e menu

| Arquivo | Tamanho | O que é |
|---|---|---|
| `ui_logo.png` | 320×96 | Logo do jogo (o nome do mundo ainda vai a voto, P1) |
| `ui_fundo_menu.png` | 640×360 | Cena da tela inicial: o vale morto com uma árvore viva e a sombra de Solenne no céu |
| `ui_capa_itch.png` | 630×500 | Capa da página do itch.io (para o B12) |

---

## 4. Prioridade 3 — Etapa 4, a sociedade (blocos B5 a B11)

### A10. Lugares e responsáveis

| Arquivo | Tamanho | O que é |
|---|---|---|
| `icons_responsavel.png` | 16×16 | Chave ou faixa: "tem responsável" |
| `icons_vago.png` | 16×16 | Ponto de interrogação: "lugar parado, sem responsável" |
| `icons_alerta_problema.png` | 16×16 | Exclamação que aparece sobre um lugar com problema |
| `icons_confianca_[1-3].png` | 16×16 | Coração vazio, metade, cheio |

### A11. Coisas estranhas (8 objetos) e ruínas
Cada objeto tem **duas versões**: a "???" (só a silhueta, borrada, mistério) e a identificada. Os nomes e efeitos vêm dos agentes de design; dá para começar pelos formatos.

| Arquivo | Tamanho | Exemplo |
|---|---|---|
| `icons_estranho_[1-8].png` | 32×32 | Cilindro morno que zumbe, luva com ímã, caco de vidro que guarda luz, semente de metal… (Strata: liso, frio, violeta-pérola e ciano) |
| `icons_estranho_[1-8]_oculto.png` | 32×32 | A mesma silhueta, sem detalhe |
| `props_ruina_strata_[1-6].png` | 32×32 a 96×96 | Pedaços de ruína: pilar, arco, painel quebrado, console apagado. Geometria perfeita e fria |
| `props_ruina_brilho_4f.png` | 32×32 | Brilho ciano para coisa estranha no chão |

### A12. Materiais novos e ferramentas (bloco B9)

| Arquivo | Tamanho |
|---|---|
| `icons_fibra.png`, `icons_pedra.png`, `icons_bambu.png`, `icons_sucata.png`, `icons_vidro_ruina.png`, `icons_resina.png` | 16×16 |
| `icons_faca_lasca.png`, `icons_machadinha.png`, `icons_pe_de_cabra.png`, `icons_lente_leitura.png`, `icons_filtro_pano.png` | 32×32 |
| `nature_bambu_vivo.png` (64×96), `nature_fibra.png` (32×32), `nature_pedra_grande.png` (32×32), `props_sucata_[1-2].png` (32×32) | Recursos no chão, para coletar |

---

## 5. Prioridade 4 — depois do MVP (só para saber o que vem)

| Para quando | O quê |
|---|---|
| C1 (o ano e a Umbra) | Silhueta grande de Solenne no céu; Volantes; Cais. Luzes: janelas, lanternas (texturas suaves de luz) |
| C2 (Caldera) | Laval (32×48), robôs Laval desviados (64×96), a Boca, forja de cobre, vapor e lava (tiles novos) |
| C3 (Fumara) | Mercenários, máquinas fósseis, poços, fumaça |
| C6 (gerações) | Crianças (32×32), casais, retratos mais velhos |

---

## 6. Áudio (opcional agora; guarde a licença)

| Prioridade | Som |
|---|---|
| 1 | Golpe e dano · esquiva · Empenho carregando (3 tons, um por estágio) · plantar e brotar · purificar (onda) |
| 2 | Aviso de ataque · aviso da Umbra · cliques da interface · passos em terra, água e trilha |
| 3 | Música da superfície (violão, kalimba, flauta de bambu), em camadas que crescem quando a terra se cura |

---

## 7. Ordem recomendada (para não travar)

1. **Caído** (A3): andar e parado em 4 direções. É o que mais muda a cara do jogo.
2. **Chão** (A1): só a terra morta e viva, depois a água.
3. **Árvore adulta e muda** (A2).
4. **Os 3 inimigos e o ninho** (A4).
5. **Coração da vila e painel solar** (A6).
6. Resto da prioridade 1, depois a 2.

Mande os PNGs para a pasta certa (ou para mim aqui), que eu ligo no jogo no bloco **B3**.
