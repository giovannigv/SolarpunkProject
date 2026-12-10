# Origem da arte gerada com IA (plano §9)

Ferramenta: **PixelLab** (MCP), conta do Giovanni, plano trial. Data: 09/12/2026.
Depois da geração: recorte, pés no meio da borda de baixo, e (no chão) ajuste de cor por script.

## Chão (tiles/chao.png)
7 tilesets Wang "standard", 32 px, encadeados pela mesma terra:
- água turva ↔ terra rachada seca (morto) · trilha de terra batida ↔ terra seca · terra seca ↔ platô de rocha cinza (0,25 de altura)
- terra seca ↔ grama de campo · água limpa azul ↔ grama · trilha ↔ grama · grama ↔ rocha com musgo
Montado no molde antigo (morto à esquerda, vivo à direita) pelo script backup/build_chao.py. A metade viva tem a cor puxada para musgo/oliva.
Água animada: deslocamento de 8 px por quadro (script). Frente do penhasco e manchas de poluição: feitas por script.

## Objetos (create_map_object, 1 geração cada)
| Arquivo | Prompt (resumo) |
|---|---|
| nature_arvore_adulta | large leafy oak tree, warm green canopy, thick trunk with roots, cozy storybook |
| nature_arvore_morta | dead leafless tree, dry cracked trunk, twisted branches |
| nature_planta_muda | small sapling sprout, two leaves, mound of soil |
| nature_planta_arbusto | small round leafy bush with tiny berries |
| building_coracao | stone-ringed campfire with four carved marker posts and leaf banners |
| building_painel_solar | blue solar panel on a wooden frame, mossy shingle base, copper wires (versão _umbra escurecida por script) |
| building_oficina | handmade workshop hut, mossy roof, workbench, hanging tools |
| building_cisterna | wooden barrel tank with copper bands on clay brick base |
| building_estufa | patched greenhouse, recycled glass panes, plants inside |
| building_filtro | tower with layers of sand, gravel and charcoal, dripping pipe |
| building_muro | fieldstone wall topped with wooden stakes |
| building_rf_casa_1, _2 | riverside cottage / two-story house with living grass roof (casa_3 = casa_1 espelhada e recolorida) |
| building_rf_moinho | wooden windmill with canvas sails (parado; falta a tira de 4 quadros) |
| building_rf_porto | wooden river pier with rowboat, crates, lantern |
| building_rf_assembleia | long assembly hall with grass roof, benches, council table |
| building_rf_barraca_troca | barter stall with awning, balance scale, baskets (sem moedas) |

## Inimigos, ninho e túmulo (10/12, create_map_object, 1 geração cada)
| Arquivo | Prompt (resumo) |
|---|---|
| creature_rato_ferrugem_idle_right_1f | mutant rust rat with rusty metal plates, glowing orange eye |
| creature_sapo_cuspidor_idle_right_1f | fat warty toad covered in dripping sludge, throat sac |
| creature_javali_lodo_idle_right_1f | heavy wild boar caked in sludge, broken tusks (espelhado para olhar à direita) |
| creature_ninho_ativo | pulsing mound of rusty scrap, roots and sludge, orange cracks, eggs |
| creature_ninho_purificado | calm mossy mound with green sprouts and white flowers |
| props_tumulo | earth mound with carved wooden marker and faded sky-blue scarf |

## Caído (09/12, create_character standard, 1 geração)
char_caido_idle_[down/right/up/left]_1f: young surface worker, patched ochre tunic, faded sky-blue scarf. Recortado em 32x48 com os pés embaixo.
