# 03 — Arquitetura e simulação

## Regra de ouro
**A simulação é dados puros e não conhece a tela.** A apresentação (cenas, sprites, som) só lê
o estado e transforma o input do jogador em **comandos**.

```
┌─────────────────────────────────────────┐
│  SIMULAÇÃO (dados puros, roda no host)  │
│  • Grade ecológica (dia a dia)          │
│  • NPCs: necessidades + trabalhos       │
│  • Facções / cultura (estações)         │
│  • Diretor de eventos                   │
│  • Crônica (registra tudo)              │
└──────────────▲──────────────┬───────────┘
        comandos│              │estado
┌──────────────┴──────────────▼───────────┐
│  APRESENTAÇÃO (Godot: cenas, sprites)   │
│  • Desenha, anima, toca som             │
│  • Captura o input → vira comando       │
└─────────────────────────────────────────┘
```
Benefícios: co-op mais simples, testes automáticos (simular 100 anos em segundos), save trivial.

## Técnicas dos jogos grandes e como usaremos

### 1. Tempo em camadas ("ticks")
Referências: RimWorld (Tick / TickRare / TickLong), Stardew (plantas crescem 1x por dia), Paradox (dias e meses), Minecraft (random ticks).

| Camada | Frequência | O que roda |
|---|---|---|
| Frame | 60x/s | Animação, movimento, câmera (só visual) |
| Tick | ~2x/s | Decisões dos NPCs, trabalho, construção |
| Dia | 1x por dia de jogo | Plantas, solo, água, economia |
| Estação/Ano | Raro | Gerações, cultura, eventos grandes, Crônica |

### 2. Simulação detalhada só perto do jogador
Referências: Minecraft (chunks), série X (combate fora de vista por fórmula), Factorio (máquinas paradas "dormem").
Perto dos jogadores: simulação completa. Longe: resumo estatístico, expandido de volta ao chegar.

### 3. Mundo como grade de números (ecologia)
Referências: Oxygen Not Included, Dwarf Fortress.
Cada célula guarda `fertilidade`, `umidade`, `poluição`, `vegetação`, `biodiversidade`, `luz` (0..1).
Regras simples, 1x por dia:
- Umidade e poluição se espalham para as vizinhas (difusão).
- Árvores aumentam umidade e fertilidade ao redor e reduzem poluição.
- Poluição desce pelos rios e contamina margens.
- Vegetação madura espalha mudas para vizinhas limpas o bastante.
- Biodiversidade alta atrai fauna e polinizadores.
Resultado: **a regeneração se espalha sozinha**, e o jogador vê o mapa ficar verde.

### 4. NPCs: necessidades + objetos que se anunciam
Referências: The Sims (utility AI, objetos anunciam o que oferecem), RimWorld (lista de trabalhos com prioridade).
Nosso diferencial: **valores culturais** mudam os pesos (comunidade que valoriza natureza prioriza cuidar da floresta).

### 5. Diretor de eventos
Referências: narradores do RimWorld, AI Director de Left 4 Dead, eventos com condições e pesos da Paradox.
Eventos escritos como `condições + peso + consequências`; o diretor escolhe conforme a tensão do mundo.
**As escolhas da comunidade do Instagram viram novos eventos.**

### 6. História gerada antes de jogar
Referência: Dwarf Fortress.
Simular rapidamente o colapso do mundo antigo e os primeiros anos de recuperação, para que ruínas,
saberes perdidos e facções tenham origem real.

### 7. Multiplayer: host autoritativo
| Modelo | Quem usa | Para nós? |
|---|---|---|
| Lockstep determinístico | Factorio, RTS | ❌ Difícil demais solo (ponto flutuante precisa ser idêntico) |
| **Host autoritativo** | Maioria dos co-ops de sobrevivência | ✅ O host simula; clientes mandam comandos e recebem estado |
Conexão via **GodotSteam** (lobby e convites), sem servidor dedicado.

### 8. Dados separados de nós (orientado a dados)
No Godot:
- Simulação em **classes GDScript puras** (sem nós), com `PackedFloat32Array` etc.
- Tela só lê e desenha; muitos sprites com `TileMapLayer` / `MultiMesh`.
- Pesou? Esse pedaço vai para `WorkerThreadPool`, depois C# ou GDExtension (C++).

## Comandos
Dicionários simples, ex.: `{"type": "plant", "x": 10, "y": 5}`. No co-op os clientes enviam os mesmos dicionários ao host.

## Save versionado
- Estado inteiro serializável, com campo `"version"`.
- Mudou o formato: subir versão + passo de migração + teste que carrega save antigo.
- Toda aleatoriedade com semente: **mesma semente + mesmos comandos = mesmo mundo**.

## Primeiro protótipo sugerido
**Grade ecológica:** um mapa morto com um rio poluído; o jogador planta, e a vegetação cresce,
espalha e limpa o solo ao longo dos dias. Prova o coração do tema e rende o primeiro vídeo.
