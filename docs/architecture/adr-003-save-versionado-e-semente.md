# ADR-003 — Save versionado e aleatoriedade com semente

- **Status:** Aceito (Etapa 0, 08/12/2026)
- **Depende de:** ADR-001, ADR-002

## Contexto
O jogo vai ser público desde cedo e crescer em camadas. Um jogador nunca pode perder o
mundo numa atualização. E bugs relatados precisam ser reproduzíveis.

## Decisão
- **Mesma semente + mesmos comandos = mesmo mundo.** Toda aleatoriedade da simulação sai do
  único `RandomNumberGenerator` de `WorldState`. Proibido `randi()`, `randf()` ou `shuffle()`
  soltos no código da simulação.
- O save é um JSON `{"game": "solarpunk", "version": N, "state": {...}}`
  (`SaveCodec`). O estado do gerador vai junto, então um jogo carregado continua os mesmos sorteios.
- Inteiros de 64 bits (semente, estado do gerador) vão como texto; camadas da grade vão como
  bytes em base64, para não perder precisão.
- **Mudou o formato?** Sobe `SaveCodec.CURRENT_VERSION`, escreve o passo em `_migrate_step`
  e um teste que abre um save da versão anterior. Saves de versão mais nova são recusados
  com mensagem clara (`SAVE_ERR_NEWER_VERSION`).
- `SaveCodec` não toca em disco; `SaveStore` (tela) grava em `user://saves/`.

## Alternativas descartadas
- **`ResourceSaver` / `.tres`:** prático, mas carrega scripts do arquivo (risco de segurança
  com saves trocados entre jogadores) e é difícil de migrar.
- **Binário próprio:** menor, porém ilegível para depurar. Dá para trocar depois, mantendo a versão.

## Consequências
- Todo campo novo do mundo entra em `WorldState.to_dict()`/`from_dict()` e no teste de ida e volta.
- Antes de cada versão pública, guardar um save dela em `tests/fixtures/saves/` para o teste de migração.
