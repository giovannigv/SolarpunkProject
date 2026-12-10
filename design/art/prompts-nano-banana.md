# Prompts para o Nano Banana (teste de estilo D20)

Fluxo: gerar no Nano Banana → escolher a melhor → (pixel) converter e limpar no PixelLab, 32 px → notas de 0 a 3 no kit de teste.

Regras para todos os pedidos:
- Gere primeiro o **#0 (folha de estilo)** e anexe a imagem escolhida em todos os pedidos seguintes. É isso que mantém o mesmo traço e o mesmo personagem.
- Fundo liso **#FF00FF** (magenta) em peças soltas: fica fácil de recortar. O Nano Banana não faz fundo transparente de verdade.
- Peça 4 variações de cada e guarde todas, inclusive as ruins: elas contam na nota de "Acerto".
- No fim de cada prompt, cole o **sufixo** do estilo que está testando.

## Sufixos

**PIXEL (direção de 08/12: HD pixel art com o clima de Kynseed; converter no PixelLab depois):**
> Style: warm, richly detailed top-down 3/4 pixel art for a cozy-adventure game, 32x32 tiles with 16x16 small details, expressive characters about 32x48 pixels tall with visible faces and slightly large heads, dense layered foliage, tall grass, wildflowers and small handmade props everywhere, earthy saturated palette (ochre, terracotta, olive, moss, cream), crisp low-resolution pixel sprites combined with smooth high-definition dynamic lighting, soft glowing light sources and soft cast shadows, golden late-afternoon light from top-left, 3 to 5 shades per material, thin dark outline only on characters. Handcrafted rustic village feel.

(Não cite o nome do jogo no prompt. A versão antiga, mais simples, era: "clean flat game art meant to be converted to 32x32 pixel art, simple bold shapes, solid flat colors, no gradients".)

**ILUSTRADO:**
> Style: hand-painted 2D game asset, soft rounded shapes, painterly but clean edges, gentle light from top-left, warm and adventurous mood, inspired by 1980s hand-drawn animation films about nature and flying machines. Top-down 3/4 view.

**Paleta (colar em todos):**
> Use this world palette: shadow of the sky kingdom #2B3555, ancient alien ruins pearl-violet #B9A6E0 with cyan glow #6FF2E8, regrowth bright green #9CFF6B, toxic mineral acid-green #B5D334, fossil-fuel embers #D9572B. Earth tones: ochre, olive, terracotta.

## #0 — Folha de estilo (gerar primeiro)
> A game art style sheet on a plain light background for a 2D top-down solarpunk adventure set in the far future. Show, in a neat grid: a ground strip that goes from dead sooty soil on the left to lush regenerated grass on the right; a small river that is polluted brown on the left and clean blue on the right; one young tree; one small wooden house with a green roof and three solar panels; one fragment of a strange geometric ruin made of pearl-violet stone with cyan glowing lines; and one human character, a miner from an underground lava city wearing a copper-colored coat, ember-orange goggles pushed up on the forehead and ash tattoos on the arms. Consistent scale between all items.

## #1 — Tile de chão (vivo e morto)
> Using the attached style sheet: two square seamless tileable ground textures, side by side, seen straight from above. Left: dead dry soil with dark soot speckles and small cracks. Right: healthy short grass with tiny yellow and white flowers and a few bright green sprouts. Both must tile perfectly on all four edges. No objects, no shadows from outside the tile.

## #2 — Personagem Laval em 4 direções
> Using the attached character as reference, create a character turnaround sheet for a top-down 2D game: the same character facing down (toward camera), up (back view), left and right, standing idle, all four in one row, same height, same proportions, same colors. Copper coat with a darker belt, ember-orange goggles on the forehead, short copper-brown hair, dark trousers and boots, pale skin with grey ash tattoos on the forearms. Plain #FF00FF background.

## #3 — Andar (4 quadros)
> Using the attached character, a 4-frame walk cycle facing down (toward camera) for a top-down 2D game, frames in one row, evenly spaced, same size and position in each frame: contact, passing, contact (other leg), passing. Keep head height and colors identical in every frame. Plain #FF00FF background.

(Dica: no pixel, a animação costuma sair melhor gerada direto no PixelLab a partir do #2 já convertido. Teste as duas formas.)

## #4 — Árvore em 3 estágios
> Using the attached style sheet: the same tree in three growth stages in one row, for a top-down 2D game: (1) a small sprout with two leaves coming out of dark soil, (2) a young sapling about half height with a thin trunk, (3) a full adult tree with a round layered canopy and a few bright green new leaves on top. Same species, same lighting, the base of every stage aligned on the same ground line. Plain #FF00FF background.

## #5a — Ruína dos Strata
> Using the attached style sheet: a large fragment of an ancient ruin from an unknown civilization, partly buried in dead soil, seen from top-down 3/4 view. Impossible clean geometry: smooth pearl-violet stone, perfectly flat faces, sharp angles that do not look human-made, thin cyan glowing lines running across it. Only a piece is visible; it feels much bigger than the screen. A few dry weeds around the base. Plain #FF00FF background.

## #5b — Solenne vista de baixo (arte-chave, não é asset de jogo)
> Looking up from a dim village on the ground at a gigantic floating archipelago passing overhead and blocking the sun. The islands are cold gold and ivory with huge mirror-like sails catching the light; almost no green on them. Their enormous shadow (#2B3555) falls over the fields below, birds fleeing ahead of the shadow. Villagers small in the foreground looking up. Feeling: beautiful, distant, threatening. Wide 16:9 composition.

## #6 — Post do Instagram: "pixel ou ilustrado?"
> Square 1:1 image split vertically in two halves showing the same scene: a villager planting a seedling at the edge where dead grey soil turns into lush green grass beside a river. Left half in 32x32 pixel art, right half in soft hand-painted illustration. Clean thin divider line in the middle. No text.
