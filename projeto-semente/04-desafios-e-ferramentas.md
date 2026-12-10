# 04 — Desafios e ferramentas

## Desafios (do mais perigoso ao menos)
| # | Desafio | Solução |
|---|---|---|
| 1 | **Escopo** — o maior risco de jogo solo | Núcleo mínimo divertido primeiro; só expandir quando ele for divertido |
| 2 | **Simulação chata ou caótica** | "Diretor" que ajusta o ritmo + ferramentas de debug para ver a simulação |
| 3 | **Multiplayer multiplica o trabalho** | Comandos + estado separado desde o dia 1; testar com 2 janelas locais com frequência |
| 4 | **Save e compatibilidade** | Save versionado com migração; testes que carregam saves antigos |
| 5 | **Performance da simulação** | Ticks, simulação resumida longe do jogador, medir cedo |
| 6 | **Consistência da arte com IA** | Guia de estilo antes (paleta, resolução, perspectiva, contorno); mesmas referências; retoque manual |
| 7 | **Motivação e burnout** | Marcos curtos, versões jogáveis frequentes, devlog público |

## Ferramentas

### Essenciais
| Ferramenta | Para quê | Status |
|---|---|---|
| Godot 4.7.2 | Engine (versão fixada) | ✅ instalado |
| Git | Histórico e backup | ✅ instalado |
| GitHub (repo privado) | Backup remoto, quadro de tarefas | a configurar |
| Git LFS | Imagens e áudio sem inchar o repo | a instalar |
| Claude Code + MCP do Godot | IA lê/edita o projeto, roda cenas, vê erros | a configurar |
| GUT ou gdUnit4 | Testes automáticos (simulação, save) | a escolher |
| VS Code (opcional) | Editor de código | opcional |

### Arte e áudio
- Aseprite (pago) ou LibreSprite/Krita (grátis)
- Gerador de imagens com IA, sempre seguindo o guia de estilo
- Audacity; Bfxr/jsfxr para efeitos
- Música com IA ou bibliotecas com licença clara — **guardar a licença de cada asset**

### Multiplayer e lançamento (planejar, fazer depois)
- GodotSteam (lobby, convites)
- Steamworks: taxa única de US$100 por jogo
- itch.io para protótipos

### Organização
- Quadro de tarefas (GitHub Projects, Trello ou Notion)
- Pasta `docs/` no repositório com estes documentos

## Antes da primeira linha de código
1. 3 pilares ✅ (ver 01-visao.md)
2. Loop central (rascunho feito, refinar)
3. Estilo visual (2D vista de cima ✅; pixel art ou ilustrado: em aberto)
4. Escopo do primeiro protótipo
5. Arquitetura base ✅ (ver 03-arquitetura-e-simulacao.md)
