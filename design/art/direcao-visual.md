# Direção visual — versão 0.2

> **Data:** 08/12/2026 (0.2: correção do Giovanni, HD pixel art) · **Dono:** art-director (definições de `.claude/agents/art-director.md`)
> **Status:** direção escolhida pelo Giovanni ("acho legal Kynseed, talvez podemos ir por aí"). Ainda falta confirmar com o teste de IA (kit em `prompts-nano-banana.md`).
> **Substitui:** a §18 da narrativa nos pontos de estilo e tamanho. As cores de sistema da §18 continuam valendo.

## 1. Decisão

**HD pixel art quente e detalhada, com o clima de Kynseed como referência.** "HD pixel art" quer dizer: os sprites e os tiles são pixel art de baixa resolução, ampliados em escala inteira, mas a **luz, as sombras, as partículas e o texto** são desenhados na resolução nativa do monitor, suaves e em alta definição. Usamos só a sensação de Kynseed: nada de personagens, folclore, interface, composições ou paletas copiadas.

## 2. Especificação técnica

### 2.1 As três camadas

| Camada | Tamanho | Observação |
|---|---|---|
| **Tiles do cenário** | **32×32 px** (grade principal) | Detalhes pequenos (flores, pedras, cogumelos, rachaduras) usam a meia-grade de **16×16 px** |
| **Personagens** | quadro de **32×48 px**; corpo visível de 40 a 46 px de altura | Altura de um tile e meio: dá para ver rosto, roupa e expressão |
| **Criaturas** | de 16×16 (pequenas) a 64×64 px (grandes) | Robôs Laval e monstros grandes podem ter 64×96 |
| **Construções** | múltiplos de 32 (casa 96×96 a 128×96) | A base sempre alinhada à grade |
| **Árvores** | 64×96 px (adulta) | Três estágios: 32×32, 32×64, 64×96 |

### 2.2 Tela e escala

| Item | Valor |
|---|---|
| Resolução base (o "mundo em pixels") | **640×360** |
| Escala | **sempre inteira:** 2× em 1280×720, 3× em 1920×1080, 4× em 2560×1440, 6× em 4K |
| O que cabe na tela | 20×11 tiles de 32 px |
| Monitor fora do padrão (1366×768, ultrawide) | maior escala inteira que cabe, com borda (letterbox) |

### 2.3 Como configurar no Godot 4.7

- `display/window/stretch/mode = "canvas_items"` (**muda**: hoje está `"viewport"`). Com `viewport`, a luz e o texto também ficam pixelados. Com `canvas_items`, os sprites ficam em pixel ampliado e a luz e o texto ficam em HD, que é o efeito que queremos.
- `display/window/stretch/aspect = "keep"` e `display/window/stretch/scale_mode = "integer"` (mantém).
- `display/window/size/viewport_width = 640`, `viewport_height = 360` (mantém). Janela de teste em 1280×720; tela cheia na resolução nativa.
- `rendering/textures/canvas_textures/default_texture_filter = Nearest` (mantém).
- `rendering/2d/snap/snap_2d_transforms_to_pixel = true` e `snap_2d_vertices_to_pixel = true`, para os sprites não ficarem "entre pixels".
- Câmera: posição arredondada para o pixel do mundo, para a tela não tremer.
- **Proibido:** girar ou escalar sprites em valores quebrados (cria pixels de tamanhos diferentes). Exceção: efeitos e partículas.

### 2.4 Luz e sombra em HD

- Ciclo do dia com `CanvasModulate`: manhã dourada, tarde âmbar, noite azul.
- `PointLight2D` com textura suave em janelas, fogueiras, lanternas e no Coração dos Laval.
- `LightOccluder2D` em casas, árvores e pedras para sombras dinâmicas.
- Brilho (glow 2D do `WorldEnvironment`) só nas cores de sistema: Strata (ciano), regeneração (verde), Ardium e brasa da Fumara.
- A Umbra é uma camada de sombra grande e suave que atravessa o mapa, com opção de intensidade (acessibilidade).
- Mais tarde, se valer o tempo: mapas de normais nos sprites principais para a luz "contornar" volumes.

### 2.5 Animação (mínimo)

| Animação | Quadros |
|---|---|
| Parado (idle) | 4 |
| Andar | 6, em 4 direções |
| Ferramenta (plantar, cavar) | 4 a 6 |
| Ataque | 4 a 6 |

## 3. O que levamos de Kynseed (a sensação)

1. **Cenário denso e vivo:** folhagem em camadas, grama alta, flores, pedras, cercas e objetos pequenos em todo canto.
2. **Paleta quente e terrosa,** saturada sem ser neon. As estações mudam a paleta inteira.
3. **Luz suave e colorida:** manhã dourada, tarde âmbar, noite azul e luz quente nas janelas.
4. **Personagens expressivos,** com rosto visível, cabeça um pouco grande e poses claras.
5. **Charme artesanal:** madeira, telhado de palha ou musgo e coisas remendadas.

## 4. A nossa assinatura (o que Kynseed não tem)

- **Orgânico × Strata:** a vila e a natureza são tortas, quentes e feitas à mão. As ruínas dos Strata são lisas, frias e de geometria perfeita (violeta-pérola e ciano). Esse contraste é a marca do jogo.
- **A Umbra é um evento de luz:** a tela inteira esfria para #2B3555 quando o reino passa.
- **Poluir tira a cor, regenerar devolve:** a terra poluída é dessaturada e cinza. A regeneração volta em onda, com o verde #9CFF6B nas bordas.
- **Tecnologia solarpunk artesanal:** painéis solares em telhado de madeira, moinhos remendados e cobre com pátina.

## 5. Paleta

- **Base quente (terra e vila):** ocre #C99A4A, terracota #B8643A, oliva #6B7A3A, madeira #8A5A36, musgo #4F7A3A, creme #F0E6D0.
- **Cores de sistema (cada uma significa uma coisa só, da §18):** Umbra #2B3555 · Strata #B9A6E0 e #6FF2E8 · Regeneração #9CFF6B · Ardium #B5D334 · Fumara #D9572B.
- Limite de trabalho: **até 48 cores** no jogo todo, com rampas de 3 a 5 tons por material.

## 6. Pipeline de arte

Nano Banana (conceito e folha de estilo) → PixelLab (conversão para 32 px, direções e animação) → Aseprite (limpeza, de 30 a 50% do tempo de arte) → Godot.
Nomes de arquivo: `[categoria]_[nome]_[variação]_[tamanho].png`, por exemplo `char_laval_idle_01.png`.

## 7. Próximos passos

- [ ] Aplicar a §2.3 no projeto Godot (thread do MVP).
- [ ] Refazer o #0 (folha de estilo) e o #2 (Laval em 4 direções) com o novo final PIXEL.
- [ ] Dar notas no kit de teste.
- [ ] Fechar a paleta de 48 cores a partir das melhores imagens.
- [ ] Atualizar o D20 na narrativa quando o teste confirmar.
