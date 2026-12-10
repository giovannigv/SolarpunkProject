# Etapa 0 — o que já está pronto e o que falta

> Atualizado em 08/12/2026. Plano: `production/plano-de-implementacao.md` §4, Etapa 0.

## Pronto (feito pelo Claude, testado num Godot 4.7.2)

| O quê | Onde |
|---|---|
| Projeto 2D configurado para pixel art 32 px: tela base 640×360, escala inteira, filtro "nearest" | `project.godot` |
| Pastas: código em `src/core` (simulação) e `src/presentation` (tela), dados em `assets/data`, testes em `tests/` | — |
| Textos PT/EN por chave (`tr("UI_DAY")`). Para traduzir, edite a planilha CSV | `assets/localization/textos.csv` |
| Grade ecológica (6 camadas, 0 a 1), mundo gerado por semente | `src/core/sim/` |
| Comando de exemplo "plantar" e o registro de comandos/sistemas | `src/core/systems/` |
| Save versionado (F5 salva, F9 carrega) | `src/core/save/`, `src/presentation/save_store.gd` |
| Valores do mundo em JSON (tamanho, poluição inicial, quanto uma planta cresce) | `assets/data/core/world.json` |
| Testes automáticos (grade, comandos, determinismo, save) | `tests/unit/core/` |
| ADR-001, 002 e 003 | `docs/architecture/` |
| Git LFS para imagens e áudio | `.gitattributes` |

## O que o Giovanni faz

1. **Apagar a pasta `src/solarpunk/`** (ainda está lá em 08/12, 15h30). É um segundo projeto Godot vazio, criado pelo editor.
   O projeto do jogo é o da raiz (`Solarpunk/project.godot`).
2. **Abrir o projeto da raiz no Godot 4.7.2** (Importar → `Solarpunk/project.godot`) e apertar **F5**.
   Deve aparecer um mapa marrom-roxo (solo morto e poluído). Clique para plantar, Espaço passa o dia,
   WASD move, F5/F9 salva e carrega, F2 troca o idioma.
3. ✅ **gdUnit4 6.2.0 instalado.** Falta só ativar em *Projeto → Configurações do projeto → Plugins* e rodar a pasta `tests/` no painel dele.
4. **Git:** instalar o Git e o Git LFS, criar o repositório privado no GitHub e rodar na pasta:
   `git init`, `git lfs install`, `git add .`, `git commit -m "chore: Etapa 0"`, depois o `git remote add` e o `git push`
   que o GitHub mostrar. Me dê acesso ao repositório para os próximos commits.
5. ✅ **Estilo de arte escolhido:** pixel 32 px, inspirado em Kynseed (guia em `design/art/direcao-visual.md`).

## Ainda falta na Etapa 0
- Guia de estilo mínimo (paleta, contorno, perspectiva) depois da escolha do estilo.
- Trello "Solarpunk — Produção" com as listas do plano §10.
- Build automática para Windows (fica para a Etapa 3, quando houver itch.io).
