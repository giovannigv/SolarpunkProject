# Etapa 1 — a grade ecológica

> Atualizado em 08/12/2026. Plano: `production/plano-de-implementacao.md` §4, Etapa 1.

## O que entrou

| O quê | Onde |
|---|---|
| Vale morto com um **rio** que desce de norte a sul. A nascente (uma ruína dos Strata) vaza poluição sem parar | `src/core/sim/world_gen.gd` |
| **Regras diárias**: o rio leva a poluição rio abaixo; umidade e poluição se espalham; chuva e evaporação; cada célula sustenta até um tanto de vegetação; toda planta limpa um pouco o próprio solo; árvores limpam as vizinhas, seguram a umidade e adubam; árvores espalham mudas; a biodiversidade segue a vegetação | `src/core/systems/ecology.gd` |
| Todos os números das regras, com comentários | `assets/data/core/world.json` → `ecology` |
| **Tempo**: Espaço pausa, 1–4 escolhem pausa/1×/3×/10×, N avança um dia. Calendário de 120 dias por ano | `src/core/sim/game_clock.gd` |
| **Mapa de calor** (Tab): fertilidade, umidade, poluição, vegetação, biodiversidade, luz | `src/presentation/grid_view.gd` |
| Zoom com a roda do mouse (0,25× a 2×, em degraus que não borram o pixel) | `src/presentation/main.gd` |
| **Crônica**: "a primeira semente", "a primeira árvore", "o rio chegou limpo à foz" | barra de baixo da tela |
| Save versão 2 (terreno + rio). Saves da Etapa 0 abrem como mapa sem rio | `src/core/save/save_codec.gd` |
| 37 testes, incluindo **50 anos sem janela** e a medição de desempenho | `tests/` |

## Como a ecologia se comporta (números atuais)

Plantando 12 mudas perto do meio do rio, no mapa de 64×40:

| Ano | Árvores | Vegetação média | Poluição média | Rio na foz |
|---|---|---|---|---|
| 1 | 7 | 0,4% | 34% | sujo |
| 3 | 41 | 2% | 32% | sujo |
| 5 | 89 | 4% | 29% | quase limpo |
| 10 | 259 | 11% | 22% | limpo |
| 50 | 841 | 36% | 3% | limpo |

- Sem o jogador, o vale **não se cura sozinho** (teste automático).
- A floresta cresce em corredor ao longo do rio; longe da água, a terra seca só segura arbustos.
- Uma muda sozinha no meio do seco não vira floresta.
- Em 10× um ano dura 24 segundos; em 1×, 4 minutos (protótipo acelerado; o ano de 3 a 4 h da D14 vem na camada C1).

## Desempenho (meta: 1 dia < 5 ms)

| Mapa | ms por dia (medido aqui) | Meta |
|---|---|---|
| 64×40 (o mapa atual) | ~2,7 | ✅ |
| 256×256 | ~60 | ❌ 12× acima |

O GDScript dá conta do mapa atual. Para 256×256 há três caminhos, e a escolha pode esperar a
Etapa 3, quando o tamanho real do mapa for decidido:
1. **Simulação detalhada só perto do jogador** (já está no plano, Etapa 3).
2. Rodar o dia numa thread separada (`WorkerThreadPool`), para a tela não travar.
3. Passar só o laço da ecologia para **C++ (GDExtension)**, ~20 a 50× mais rápido.

## O que o Giovanni faz
1. Abrir o projeto e apertar F5. Afastar o zoom (roda do mouse), plantar perto do rio, apertar 4 (10×).
2. Rodar os testes no painel do gdUnit4 (pasta `tests/`). Os 37 devem passar.
3. Gravar o timelapse para o post âncora: OBS ou a gravação do próprio Windows (Win+Alt+R).
4. Critério de saída da Etapa 1: você e mais 3 pessoas assistem ao vídeo e querem ver mais.
