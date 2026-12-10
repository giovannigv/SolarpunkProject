# ADR-001 — Simulação em dados puros, separada da tela

- **Status:** Aceito (Etapa 0, 08/12/2026)
- **Base:** `projeto-semente/03-arquitetura-e-simulacao.md`, plano de implementação v0.2 §8

## Contexto
O jogo é um mundo que se regenera sozinho: grade ecológica, moradores, Umbra, Crônica.
Precisamos testar anos de simulação em segundos, salvar tudo com facilidade e, no futuro,
ter co-op com o host simulando. Se a regra do mundo morar dentro de cenas e nós do Godot,
nada disso dá.

## Decisão
- Toda regra do mundo fica em **classes GDScript puras** (`extends RefCounted`), em `src/core/`.
  Elas não usam nós, cenas, `get_tree()`, `Input` nem arquivos.
- A tela (`src/presentation/`) só **lê** o estado e **transforma o input em comandos** (ADR-002).
- Valores de jogo ficam em `assets/data/` (JSON), nunca no código. A simulação recebe o
  dicionário já carregado, para os testes passarem dados próprios.
- Grade em `PackedFloat32Array`, uma por camada (fertilidade, umidade, poluição, vegetação,
  biodiversidade, luz), valores sempre entre 0 e 1.

## Alternativas descartadas
- **Lógica em nós (um nó por célula ou por planta):** simples no começo, mas um mapa 256×256
  teria 65 mil nós, e os testes precisariam abrir cenas.
- **C# ou GDExtension desde já:** mais rápido, mas mais lento de escrever sozinho. Fica como
  saída se a meta de 5 ms por dia (Etapa 1) não for batida.

## Consequências
- Testes rodam sem janela (`tests/unit/`).
- Quem escreve código de tela não pode mudar o mundo diretamente: tem de mandar um comando.
- Algumas coisas ficam duplicadas (posição na grade e posição do sprite). Aceitamos.
