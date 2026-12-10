# ADR-002 — Toda ação vira um comando

- **Status:** Aceito (Etapa 0, 08/12/2026)
- **Depende de:** ADR-001

## Contexto
Jogador, moradores, inimigos e (no futuro) outros jogadores do co-op mudam o mundo.
Queremos um único caminho para isso, que dê para registrar, repetir e mandar pela rede.

## Decisão
- Uma ação é um **dicionário simples**: `{"type": "plant", "x": 10, "y": 5}`.
- `Simulation.apply_command(cmd)` é a única porta de entrada. Responde
  `{"ok": true}` ou `{"ok": false, "error": "CHAVE"}`, onde a chave é de tradução
  (ex.: `CMD_ERR_TOO_POLLUTED`), para a tela mostrar em PT ou EN.
- Cada sistema **se registra**: `sim.register_command("plant", PlantingSystem.apply)`.
  Sistemas diários usam `sim.register_daily_system(...)`. As camadas futuras (C1–C9) fazem
  o mesmo, numa lista própria com chave liga/desliga, sem editar o núcleo.
- Comandos aceitos vão para `command_log`, com o dia em que aconteceram.

## Alternativas descartadas
- **Chamar métodos direto** (`grid.plant(x, y)`): mais curto, mas não dá para registrar,
  repetir nem mandar ao host.
- **Classes por comando:** mais tipado, porém mais arquivos e não vai pela rede sem conversão.

## Consequências
- Um comando novo = uma função `apply` + um registro + testes.
- Inimigos e moradores (Etapas 2 e 3) também mandam comandos.
