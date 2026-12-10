# Plano de implementação em etapas — versão 0.1

> **Status:** proposta para o Giovanni aprovar. Nada aqui é canon até ele dizer sim.
> **Data:** 07/12/2026
> **Quem trabalhou:** producer (etapas, prazos, riscos), technical-director (requisitos técnicos e ordem da arquitetura), game-designer (o que cada etapa precisa provar) e community-manager (trilha do Instagram), seguindo as definições de `.claude/agents/`.
> **Base:** `design/narrative/narrativa-do-mundo.md` v0.5 (D1–D21, §19 Produção, §20 Riscos), `projeto-semente/03`, `05` e `06`.
> **Onde vive:** este arquivo em `production/`, uma lista por etapa no Trello e o frame "Plano de implementação" no Miro.

---

## 0. O que muda em relação à §19 da narrativa

A §19 foi escrita antes da D5 mudar. Agora **a V1 é só para um jogador**, então:

| Antes (§19) | Agora (este plano) | Por quê |
|---|---|---|
| Demo com co-op em 2 janelas locais | Demo **solo** | D5. O co-op era o maior risco técnico (§20, risco 2) |
| V1 com co-op de 2 a 4 jogadores | V1 **solo**; co-op vira a etapa "Depois" | D5 |
| Solenne visitável com "1 zona e 2 caminhos de subida" | Solenne visitável **só no Cais dos Volantes** (D21, recomendação da P5) | Escopo |
| — | **O código continua pronto para co-op:** comandos, simulação separada da tela, uma vila só no "host" | D5 manda pensar nisso desde já. Custa pouco agora e muito depois |

Efeito no prazo: tirar o co-op corta algo como **4 a 6 meses** da estimativa do producer. A faixa da V1 cai de 2–3 anos para **cerca de 18 a 26 meses** (ver §4).

---

## 1. Visão geral das etapas

Cada etapa termina num **marco**: uma versão que dá para jogar ou mostrar, com um teste claro de "passou ou não passou". Se não passou, ajustamos antes de seguir. Isso é o que protege um dev solo do maior risco do jogo, o escopo.

| # | Etapa | O que prova | Duração estimada* | Vira post? |
|---|---|---|---|---|
| 0 | **Fundação** | Que o projeto está montado para durar (repo, testes, idiomas, estilo) | 3 a 4 semanas | Sim: "começou" |
| 1 | **Protótipo 0: a grade ecológica** | Que ver o mapa ficar verde é gostoso | 4 a 6 semanas | Sim: vídeo do mapa verde |
| 2 | **Uma vida** (fatia vertical**) | Que andar, coletar, lutar e morrer é divertido por 10 minutos | 6 a 8 semanas | Sim: primeiro personagem |
| 3 | **Protótipo itch.io: a vila** | Que o loop vila ↔ expedição ↔ próximo caído prende | 8 a 12 semanas | Sim: build pública |
| 4 | **Demo (Steam Next Fest)** | Que o mundo tem variedade e a poluição pesa | 4 a 6 meses | Sim: página na Steam |
| 5 | **V1 (lançamento)** | Que o jogo inteiro aguenta horas e saves antigos abrem | 6 a 9 meses | Sim: lançamento |
| — | **Depois** | Co-op, vila voando, chefe NPC, mais vilas | — | Votações |

\* Supondo **15 a 20 horas por semana**. Se o seu ritmo for outro, as durações escalam na mesma proporção. São faixas, não promessas.
\** **Fatia vertical:** um pedaço pequeno do jogo feito com qualidade quase final, em vez do jogo todo feito pela metade. Serve para descobrir se a "sensação" funciona antes de multiplicar conteúdo.

---

## 2. As etapas em detalhe

Em cada etapa: **o que entra**, **requisitos técnicos**, **critério de saída**, **o que NÃO entra**, **perguntas que precisam estar respondidas** e **trilha da comunidade**.

### Etapa 0 — Fundação (3 a 4 semanas)

**O que entra**
- Repositório no GitHub (privado), com `git init` desta pasta, `.gitignore` do Godot e **Git LFS** para imagens e áudio.
- Estrutura do projeto Godot: código em `src/`, testes em `tests/unit/` e `tests/integration/`, dados em `assets/data/`.
- **gdUnit4** instalado (já é o comando `test` em `project.yaml`), com um teste bobo rodando.
- **Idiomas desde o primeiro texto:** todo texto na tela sai de uma chave (`tr("UI_PLANT")`) com tabela PT/EN. Barato agora, caro depois (§20, risco 7).
- **Teste de estilo de arte (D20):** o mesmo trecho (um caído, uma árvore, um tile de solo morto e vivo) em pixel 32 px e em ilustrado, feito com IA + limpeza. Você escolhe olhando os dois.
- Guia de estilo mínimo: paleta, resolução base, perspectiva, contorno. As cores de sistema da §18 já entram.
- Trello montado com uma lista por etapa (ver §5).

**Requisitos técnicos (technical-director)**
- ADR-001: "simulação em dados puros, separada da tela". *(ADR = registro curto de uma decisão técnica: o que decidimos, por quê e o que descartamos.)*
- ADR-002: "toda ação do jogador vira um comando" (dicionário tipo `{"type": "plant", "x": 10, "y": 5}`).
- ADR-003: "save versionado + aleatoriedade com semente" (mesma semente + mesmos comandos = mesmo mundo).
- `/setup-engine` e `/start` do template rodados, para os agentes saberem a engine.

**Critério de saída:** o projeto abre no Godot 4.7.2, `test` passa, um commit está no GitHub, e o estilo de arte está escolhido.

**Não entra:** nenhuma mecânica de jogo.

**Precisa estar respondido:** P6 (primeiro post) e o nome provisório + @ do Instagram. P1 (nome do mundo) ajuda, mas pode ir a voto.

**Comunidade**
- Checklist "antes do primeiro post" do doc 05: @ reservado, logo simples, template no Canva, idioma (recomendo **PT + EN na legenda**, porque o jogo já nasce bilíngue), 9 primeiros posts planejados.
- **Post 1:** o teste de estilo, pixel vs. ilustrado ("qual destes?"). É sabor, não sistema, então pode ir a voto.
- **Votação 1 (se quiser):** nome do mundo entre 3 opções já checadas (Verdigris, Ulterra, Orrery).

---

### Etapa 1 — Protótipo 0: a grade ecológica (4 a 6 semanas)

É a Fase 1 do roadmap, sem mudanças.

**O que entra**
- Mapa morto com um rio poluído.
- Clique para plantar.
- Grade com `fertilidade`, `umidade`, `poluição`, `vegetação`, `biodiversidade`, `luz` (0 a 1), atualizada 1x por dia de jogo.
- Regras simples: difusão de umidade e poluição, árvores limpam ao redor, poluição desce o rio, vegetação madura espalha mudas.
- Velocidade do tempo (pausa, 1×, 3×, 10×), save/load versionado.
- Primeira entrada da **Crônica**: "a primeira semente foi plantada".
- **Ferramenta de debug:** ver cada camada da grade como mapa de calor.

**Requisitos técnicos**
- Simulação em classes GDScript puras, sem nós, com `PackedFloat32Array`.
- Teste automático que simula **50 anos sem janela** e confere que nada explode (valores fora de 0..1, tudo verde ou tudo morto).
- Medir o tempo de 1 dia de simulação num mapa de 256×256. Meta: abaixo de 5 ms.

**Critério de saída:** ver o mapa ficar verde é satisfatório (você + 3 pessoas assistem ao vídeo e querem ver mais) e o teste de 50 anos passa.

**Não entra:** personagem, combate, moradores.

**Comunidade**
- **Post âncora:** timelapse do mapa ficando verde (Reels). É o vídeo que vende o tema.
- Devlog de bastidores: "como a poluição desce o rio" com o mapa de calor.
- Stories: "o que vocês plantariam primeiro?" (só engajamento, não gera trabalho).

---

### Etapa 2 — Uma vida (fatia vertical, 6 a 8 semanas)

Aqui entra o combate (a §19 manda o combate para a Fase 2).

**O que entra**
- Um caído andando na grade da Etapa 1: mover, coletar, plantar.
- **Vida + Fôlego** (recomendação da P3) e **Empenho** (segurar o botão para gastar Fôlego e baixar o Grau). *Grau = dificuldade de 0 a 10, mostrada em pips. Sem dados (D16).*
- 1 arma, **3 inimigos** de fauna mutada, 1 ninho para purificar.
- Material contaminado ao matar; Achados ao descobrir (D18: metade se perde na morte).
- **Morte → túmulo → próximo caído**, escolhendo entre 3 com frases sorteadas. Começar com 2 origens (o guarda da D3 e mais uma).
- 1 ruína pequena dos Strata para explorar.

**Requisitos técnicos**
- Personagem e inimigos mandam comandos à simulação, como o jogador mandaria no co-op futuro.
- Combate roda no "tick" (~2x/s) para as decisões e no frame só para animação.
- Save guarda o túmulo, os Achados e o diário.

**Critério de saída:** 5 pessoas jogam 2 vidas seguidas e pelo menos 3 querem uma terceira. O combate é "pequeno e bom" (§20, risco 3).

**Não entra:** vila com moradores, Umbra, outras vilas.

**Precisa estar respondido:** P3 (barra de habilidades).

**Comunidade**
- **Votação:** a aparência do primeiro inimigo (3 rascunhos aprovados).
- Post: "o primeiro caído", com a frase da origem.
- Devlog: bugs engraçados do combate.

---

### Etapa 3 — Protótipo itch.io: a vila (8 a 12 semanas)

É o "Protótipo itch.io" da §19.

**O que entra**
- **A sua vila**, fundada onde você quiser num mapa aberto (D1, D8), e **Riverfield** como vizinha.
- 3 ou 4 construções (estufa, painel, cisterna, oficina).
- 3 a 5 moradores com necessidades e trabalhos simples.
- **Ensinar:** gastar Achados para dar uma habilidade permanente à vila.
- Comércio simples com Riverfield.
- **Uma passagem da Umbra** no ano (D14: ano de 3 a 4 h; neste protótipo pode ser acelerado).
- PT e EN funcionando.

**Requisitos técnicos**
- Moradores com "utility AI" simples: cada objeto anuncia o que oferece, o morador escolhe pelo peso. *(É o jeito do The Sims: a geladeira "grita" que tem comida.)*
- Simulação detalhada só perto do jogador; longe, um resumo.
- Save que migra: um save da Etapa 2 abre aqui (ou é recusado com mensagem clara).
- Build de Windows automatizada para o itch.io.

**Critério de saída (§19):** entre **10 e 20 testadores** jogam 2 vidas e querem continuar.

**Não entra:** Laval, Volantes, poluição com custo, relíquias.

**Precisa estar respondido:** P2 (como Solenne se move), porque define a passagem da Umbra.

**Comunidade**
- **Recrutar testadores** pelo Instagram (formulário simples).
- **Votação:** nome de 1 morador ou de uma construção.
- Post "vocês escolheram, aqui está".
- Quando chegar a ~100–200 seguidores engajados: abrir um **Discord** (doc 05) para os testadores.

---

### Etapa 4 — Demo para a Steam Next Fest (4 a 6 meses)

**O que entra**
- **Caldera**, a vila dos Laval dentro da montanha (D8), com a primeira energia diferente (vapor e lava).
- **5 origens.**
- Relíquias: **Faísca** (uso único) e **Enxerto** (no corpo).
- **Poluição com custo** (§12): máquinas fósseis rendem mais e sujam a grade; limiares por região disparam Reviravoltas. *(Reviravolta = um evento que o jogo oferece, como "a tempestade chega mais cedo, aceitar: +2 Achados".)*
- **Volantes** passando com a Umbra.
- **Crônica** registrando quem fez o quê.
- **1 chefe.**
- Ano completo com a duração real (3 a 4 h).
- Diretor de eventos simples.

**Requisitos técnicos**
- Teste que simula vários anos com moradores, poluição e eventos, e confere estabilidade.
- Performance medida numa máquina modesta (meta: 60 fps estáveis).
- Sistema de dados para eventos (`condições + peso + consequências`) em arquivos, não no código, para a comunidade poder virar evento sem reprogramar.

**Critério de saída (§19, sem co-op):** **metade dos jogadores termina a demo** e nenhum save corrompe.

**Não entra:** co-op, Solenne visitável, Lazara.

**Precisa estar respondido:** P4 (segunda vila de fora), mesmo que ela só entre na V1.

**Comunidade**
- **Página na Steam** com wishlist (taxa de US$100). Abrir assim que houver algo visual sólido, de preferência ao fim da Etapa 3.
- Inscrição na Steam Next Fest (as edições são em fevereiro, junho e outubro; a inscrição fecha semanas antes).
- **Escolhas dentro da história** começam aqui ("a vila aceita os refugiados?") e viram eventos no jogo (doc 05).
- Trailer curto.

---

### Etapa 5 — V1 (6 a 9 meses)

**O que entra**
- **Vale Úmido** (recomendação da P4) como segunda vila de fora.
- **Solenne visitável no Cais dos Volantes** (D21).
- **10 a 15 origens** (D3).
- Todas as relíquias (Faísca, Engenho, Enxerto, Marca, Curio).
- **Lazara** (D19) e **Rediva**.
- O caminho para **virar rei** (D10).
- Os grandes estados do mundo da §17 (Céu vence, Fumara vence, Pacto renovado...).
- Polimento: menus, acessibilidade (intensidade da Umbra), tutorial.

**Requisitos técnicos**
- Saves de todas as versões públicas anteriores migram.
- Build estável na Steam, com conquistas básicas.
- Ainda pronto para o co-op: a vila vive num "host" único.

**Critério de saída:** lançamento estável e saves que migram (§19).

**Comunidade**
- Calendário de lançamento: anúncio da data, trailer, contagem regressiva.
- Créditos para quem votou e testou.

---

### Depois da V1
Co-op (2 a 4 jogadores, host autoritativo via GodotSteam), outros caminhos de subida, a vila voando, o chefe NPC (D10), mais vilas (Deserto, Costa). A ordem vai a voto da comunidade.

---

## 3. Requisitos que valem em todas as etapas

| Área | Requisito |
|---|---|
| Arquitetura | Simulação em dados puros, ações como comandos, save versionado com semente (doc 03) |
| Testes | Toda regra da simulação tem teste automático; todo formato de save novo tem teste que abre o save antigo |
| Idiomas | Nenhum texto escrito direto no código: sempre chave + tabela PT/EN |
| Arte | Seguir o guia de estilo; **guardar a licença** de cada asset feito com IA ou baixado |
| Jurídico | Nada de nomes ou textos de Numenera; nomes novos passam por checagem de PT/EN e de marcas |
| Escopo | Um povo novo só entra quando o anterior estiver fechado (§20, risco 1) |
| Ritmo | Marcos de 4 a 8 semanas, cada um com um post (§20, risco 8) |
| Documentos | Toda decisão nova atualiza o `.md`, o `.xlsx` **e o Miro** |

---

## 4. Prazo total (producer)

| Etapa | Mínimo | Máximo |
|---|---|---|
| 0 Fundação | 3 sem | 4 sem |
| 1 Grade | 4 sem | 6 sem |
| 2 Uma vida | 6 sem | 8 sem |
| 3 Vila (itch.io) | 8 sem | 12 sem |
| 4 Demo | 4 meses | 6 meses |
| 5 V1 | 6 meses | 9 meses |
| **Total** | **~17 meses** | **~23 meses** |

Mais uma folga de 10 a 15% para imprevistos: **cerca de 18 a 26 meses** até a V1, a 15–20 h por semana. Os dois maiores riscos de atraso são o combate (Etapa 2) e a largura de conteúdo (Etapas 4 e 5).

---

## 5. Como fica no Trello, no GitHub e no Miro

**Trello (tarefas):** um quadro "Solarpunk — Produção" com uma lista por etapa (0 a 5), mais "Em andamento (máx. 3)", "Feito" e "Geladeira". Cada tarefa cabe em 1 a 3 dias (regra do producer). Etiquetas: código, arte, design, comunidade.

**GitHub (código):** issues só para bugs e tarefas de código, ligadas ao cartão do Trello pelo link. Um "milestone" do GitHub por etapa.

**Miro (visão):** frame "Plano de implementação" com a linha das etapas, os critérios de saída e a trilha da comunidade. Frames da §19 continuam (Votações, Pedidos da comunidade, Geladeira).

**Fluxo de uma ideia da comunidade (§19):** chega como pedido → triagem semanal (pilares 0–3, custo P/M/G, etapa-alvo) → **só o Giovanni aprova** → vira cartão no Trello → feita, vira post creditando quem pediu.

---

## 6. Próximos passos imediatos (Etapa 0, semana 1)

1. Criar o repositório no GitHub e me dar acesso, para eu fazer o primeiro commit desta pasta.
2. Rodar `/start` e `/setup-engine` do template.
3. Instalar Git LFS e o gdUnit4.
4. Fazer o teste de estilo (pixel 32 px vs. ilustrado).
5. Reservar o @ do Instagram e preparar o primeiro post.

## Atualizar documentos
- `narrativa-do-mundo.md` §19: trocar a tabela de versões pela §1 deste plano (sem co-op na demo e na V1).
- `projeto-semente/06-roadmap.md`: apontar para este plano; Fase 4 (co-op) vira "Depois".
- Miro: frame "Plano de implementação".
- Trello: quadro com as listas da §5.
