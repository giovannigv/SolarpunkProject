# Plano de implementação — versão 0.5: um jogo que cresce

> **Status:** a v0.2 foi aprovada em 08/12. A v0.3 ajustou o plano às decisões de 09/12 (D24, D27, D29, D30). A v0.4 (09/12, noite) junta as decisões D31 a D40 e o GDD v0.1, e transforma o que falta do MVP num **roteiro de 12 blocos** (§4B). Pedido do Giovanni: "crie o plano para implementarmos as novidades e para continuarmos o dev".
> **Data:** 10/12/2026
> **Quem trabalhou:** producer (etapas, prazos, riscos), technical-director (arquitetura para crescer sem reescrever), game-designer (núcleo e camadas) e community-manager (trilha do Instagram), seguindo as definições de `.claude/agents/`.
> **Base:** `design/narrative/narrativa-do-mundo.md` v0.5 (D1–D21, §19, §20), `projeto-semente/03`, `05` e `06`.
> **0.2 (08/12):** o núcleo passa a ser o **MVP** (batalha, construção de base, tudo solarpunk). Pedido do Giovanni: o jogo deve ser **evolutivo**, começar básico e ir se transformando com o tempo. O plano deixa de ser "protótipo → demo → V1 num grande lançamento" e vira **núcleo + camadas**, com o jogo público desde cedo e uma atualização a cada camada. A v0.1 ficou guardada em `production/plano-de-implementacao-v0.1.md`.
> **0.5 (10/12):** o **Cais dos Volantes (C7) sai da V1** e vai para a última parte do projeto, só se valer a pena. A **próxima vila depois da 1.0 é o Vale Úmido**. A 1.0 passa a ser C1 a C6. A v0.4 ficou guardada em `production/plano-de-implementacao-v0.4.md`.
> **0.4 (09/12, noite):** entra a §4B, o roteiro de blocos com o que eu programo, o que você testa e a arte que cada bloco usa. Entram também as decisões D31 a D40 (§0) e a lista de assets em `production/assets-para-gerar.md`. A v0.3 ficou guardada em `production/plano-de-implementacao-v0.3.md`.
> **0.3 (09/12):** a V1 não tem final (D24): o foco é coletar recursos, achar coisas estranhas com níveis de identificação e crescer a vila. As regiões da V1 são Riverfield e Caldera; o Vale Úmido sai (D27). Morrer = virar outra pessoa, com permissão por lugar e o Sinete (D30). Problemas: 8 no MVP e 20 na V1 (D29). O MVP ganha a **Etapa 4, "A sociedade"**, e a lista da 1.0 encolhe (ver §0). A v0.2 ficou guardada em `production/plano-de-implementacao-v0.2.md`.

---

## 0. Onde estamos e o que mudou na v0.3 (resumo)

**Já feito (08/12):** Etapas 0, 1 e 2 inteiras; da Etapa 3, a vila, as construções, os ataques, os moradores, ensinar, a caravana, a Umbra, o HUD e o mundo infinito em pedaços (com regiões pintadas à mão). 88 testes automáticos.

| Mudança | Antes (v0.2) | Agora (v0.3) | Decisão |
|---|---|---|---|
| O que é a V1 | Lista de camadas C1 a C9, incluindo o caminho para rei | **Sem final.** Recursos, coisas estranhas com identificação e vila | D24 |
| Regiões da V1 | Riverfield, Caldera e Vale Úmido | **Riverfield e Caldera.** Vale Úmido vai para depois da 1.0 | D27 |
| Morte | O próximo caído continua tudo | **Outra pessoa:** sem cargos. Cada lugar da vila tem um responsável; o Sinete devolve as coisas, não os cargos | D30 |
| Achados | Só um número (XP) | Continuam sendo XP, e entram **coisas estranhas** que você identifica aos poucos (níveis 0 a 3) | D24 |
| Problemas | Não estavam no plano | **8 no MVP, 20 na V1**, resolvidos com diálogo ou ação | D29 |
| MVP | Etapas 0 a 3 | **Etapas 0 a 4** (✱ nova Etapa 4, "A sociedade") | — |
| Camadas da 1.0 | C1 a C9 | **C1 a C6**; Vale Úmido, rei e o Cais dos Volantes viram "depois da 1.0" | D24, D27, 10/12 |
| Como trabalhamos | — | Eu programo blocos grandes; peço a você só o que precisa de teste humano | 09/12 |
| Arte | Pixel 32 px | **HD pixel art** (estilo Kynseed): 640×360 ampliado em escala inteira, luz e texto em HD. Já aplicado no projeto | 08/12 |

**Decisões D31 a D40 e onde entram:**

| Decisão | Em palavras simples | Onde entra |
|---|---|---|
| D31 Conquistar à força | Pode tomar uma vila com armas, mas depois os moradores trabalham mal, fogem ou se revoltam | Depois da 1.0 (junto com a história). Na V1, só a regra "Confiança cai com violência" na Etapa 4 |
| D32 Pardais | Rebeldes jovens de Solenne | Depois da 1.0 |
| D33 Ritmo dos problemas | Calmo, Ventania, Imprevisível | V1 só com Ventania (Etapa 4 e C5) |
| D34 Passado do mundo | Humanidade descentralizou, guerras, quase todos morreram | Textos das ruínas e coisas estranhas (Etapa 4 em diante) |
| D35 Sem dinheiro | Tudo é troca, favor e acordo | Já é assim no código. Toda troca nova segue isso (Etapa 4, C1) |
| D36 Três caminhos | Céu (Solenne), dentro da Terra (Laval), superfície | Regiões: superfície no MVP, Caldera na C2, Cais na última parte do projeto (10/12) |
| D37 Solenne e Caldera fechadas | Entrar é muito difícil | C2 e, mais tarde, o Cais: entrada em etapas (troca na Boca, prova, padrinho, aprendizado) |
| D38 Opções sempre abertas | O jogador é um trabalhador; pode entrar numa vila ou fazer a sua | Etapa 4: dá para ajudar Riverfield sem ter vila; nenhuma porta fecha para sempre |
| D39 O poder corrompe | Nenhuma cidade é utopia | Problemas sociais (Etapa 4 e C5); governo na C5 |
| D40 Relíquias corrompem | Corpo e ambiente pagam o preço | Etapa 4: usar uma coisa estranha suja a célula (+0,05 de poluição). Marcas no corpo na C4 |

---

## 1. A ideia: o jogo é uma semente

O tema do jogo é regenerar e crescer. O jeito de fazê-lo pode seguir a mesma lógica:

1. **Primeiro, um núcleo pequeno e completo.** Um jogo de verdade, curto, que já dá para jogar e mostrar: a grade ecológica, um caído, uma vila, morte e o próximo caído.
2. **Depois, camadas.** Cada camada é uma ideia do mundo (a Umbra, os Laval, a poluição, as relíquias...) que entra **por cima** do núcleo, sem reescrevê-lo. Cada camada vira uma **atualização pública**.
3. **As ideias ficam num "banco de sementes".** Tudo o que já imaginamos está guardado, com o que precisa antes, o tamanho e a quais pilares serve. Nada se perde, e nada entra antes da hora.
4. **A comunidade rega.** Entre as camadas já aprovadas, o Instagram ajuda a escolher a ordem e os detalhes. A história do mundo também avança a cada atualização (ver §6).

Jogos que cresceram assim: **Minecraft** (de um protótipo de blocos a um mundo enorme, atualização por atualização), **RimWorld** e **Dwarf Fortress** (sistemas somados por anos), **Terraria** e **Valheim** (núcleo pequeno, biomas e chefes entrando aos poucos). O que todos têm em comum: o núcleo era divertido sozinho antes de crescer.

**Vantagens para um dev solo:** você tem um jogo jogável em meses, não em anos; o retorno dos jogadores guia o que vem depois; cada atualização é um marco curto e um post (§20, risco 8: burnout); e se o tempo acabar, o que existe já é um jogo.

**O custo:** um jogo público tem jogadores esperando. Isso exige saves que nunca quebram, um ritmo de atualizações que dá para manter e honestidade sobre o que é provisório.

---

## 2. O que muda em relação à §19 e à v0.1

| Antes | Agora | Por quê |
|---|---|---|
| Protótipo itch.io → Demo → V1, cada um um pacote grande | **Núcleo** (privado + itch.io) → **camadas** públicas → **1.0** quando a lista da V1 estiver coberta | Pedido do Giovanni (jogo evolutivo) |
| Demo era uma etapa própria de 4 a 6 meses | A demo é **uma foto** do jogo no momento da Next Fest, com as camadas que existirem | Não para o crescimento para fazer um pacote à parte |
| Co-op na demo e na V1 | V1 **solo**; co-op vira camada futura, com o código pronto desde o início | D5 |
| Solenne visitável com 1 zona e 2 caminhos de subida | **Solenne fica fora da 1.0.** O Cais dos Volantes entra só na última parte do projeto, se valer a pena. Na V1, Solenne é a Umbra, a silhueta e os Volantes que descem | 10/12 (muda D21) |

---

## 3. Visão geral

| Fase | O que é | Público? | Duração estimada* |
|---|---|---|---|
| **Núcleo** | Etapas 0 a 4: fundação, grade ecológica, uma vida, a vila, a sociedade | Etapas 1 a 3 só em vídeo; Etapa 4 no itch.io | 5 a 7 meses (as Etapas 0 a 2 andaram muito mais rápido) |
| **Camadas** | Uma ideia do mundo por vez, cada uma com uma atualização | Sim, a cada 6 a 10 semanas | 12 a 18 meses |
| **1.0** | Quando as camadas C1 a C6 estão prontas e os saves migram. **Sem final de história** (D24) | Lançamento na Steam | — |
| **Depois** | Primeiro o **Vale Úmido**; depois a história principal e os finais (D23), o caminho para rei, co-op, a vila voando, o chefe NPC | Atualizações | sem fim |

\* Supondo **15 a 20 horas por semana**. São faixas, não promessas. O total até a 1.0 fica em **18 a 26 meses**, igual à v0.1, mas o jogo fica **jogável em público por volta do 6º mês** em vez de só no fim.

---

## 4. O núcleo é o MVP (Etapas 0 a 4)

O núcleo é a parte que **não muda depois**: a grade, o caído, a vila e a sucessão. Por isso ele vem primeiro e precisa ser divertido sozinho.

**O fim da Etapa 4 é o MVP** (na v0.2 era a Etapa 3) *(MVP = "produto mínimo viável": a menor versão que já é um jogo de verdade e mostra a ideia)*. Pedido do Giovanni em 08/12: algo bom para começar a jogar e entender a ideia, com **batalha**, **construção de base** e **tudo no tema solarpunk**.

| Pilar do MVP | O que o jogador faz | Como fica solarpunk |
|---|---|---|
| **Batalha** | Enfrenta 3 tipos de fauna mutada com 1 arma; purifica o ninho para a área parar de gerar monstros | Os monstros nascem da poluição; purificar rende mais que matar (pilar 2) |
| **Construção de base** | Funda a vila onde quiser e constrói estufa, painel solar, cisterna, filtro e um muro simples; a fauna ataca a base de vez em quando | Toda energia é limpa; as construções regeneram a grade em volta |
| **Regeneração** | Planta, e o mapa morto fica verde ao redor da base | É o espetáculo do jogo (Terra Nil) |
| **Sucessão** | Morre, escolhe o próximo caído entre 3; a base continua, mas o novo caído chega **sem cargos** e precisa ganhar o direito de mexer em cada lugar (D30) | O que você ensinou fica na vila (pilar 1); a vila é de todos, não de um herói |
| **Coisas estranhas** | Acha objetos que não entende e os identifica aos poucos na vila | Descobrir vale mais que acumular (D18, D24) |
| **O céu** | Uma passagem da Umbra tira a luz dos painéis por um tempo | Energia limpa não é energia justa (tema central) |

Uma partida do MVP dura de 1 a 2 horas e termina quando o jogador quiser. É a primeira versão pública, no itch.io, e a base sobre a qual todas as camadas crescem.

### Etapa 0 — Fundação (3 a 4 semanas)

**O que entra**
- Repositório no GitHub (privado), com `git init` desta pasta, `.gitignore` do Godot e **Git LFS** para imagens e áudio.
- Estrutura do projeto Godot: código em `src/`, testes em `tests/unit/` e `tests/integration/`, dados em `assets/data/`.
- **gdUnit4** instalado (já é o comando `test` em `project.yaml`), com um teste bobo rodando.
- **Idiomas desde o primeiro texto:** todo texto na tela sai de uma chave (`tr("UI_PLANT")`) com tabela PT/EN. Barato agora, caro depois (§20, risco 7).
- **Teste de estilo de arte (D20):** o mesmo trecho (um caído, uma árvore, um tile de solo morto e vivo) em pixel 32 px e em ilustrado, feito com IA + limpeza. Você escolhe olhando os dois.
- Guia de estilo mínimo: paleta, resolução base, perspectiva, contorno. As cores de sistema da §18 já entram.
- Trello montado com as listas da §10.

**Requisitos técnicos (technical-director)**
- ADR-001: "simulação em dados puros, separada da tela". *(ADR = registro curto de uma decisão técnica: o que decidimos, por quê e o que descartamos.)*
- ADR-002: "toda ação do jogador vira um comando" (dicionário tipo `{"type": "plant", "x": 10, "y": 5}`).
- ADR-003: "save versionado + aleatoriedade com semente" (mesma semente + mesmos comandos = mesmo mundo).
- `/setup-engine` e `/start` do template rodados, para os agentes saberem a engine.

**Critério de saída:** o projeto abre no Godot 4.7.2, `test` passa, um commit está no GitHub, e o estilo de arte está escolhido.

**Não entra:** nenhuma mecânica de jogo.

**Precisa estar respondido:** P6 (primeiro post). O Instagram usa a conta do estúdio, @studios_brotherhood (plano em `design/marketing/instagram-plano-v0.1.md`). P1 (nome do mundo) ajuda, mas pode ir a voto.

**Comunidade**
- Checklist "antes do primeiro post" do doc 05: logo simples, template no Canva, 9 primeiros posts planejados. Legendas em português com resumo em inglês (decidido em 07/12).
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

### Etapa 3 — A vila (quase pronta)

**Feito em 08/12:** fundar a vila, 6 construções (painel solar, oficina, cisterna, estufa, filtro, muro), ataques do ninho, moradores com utility AI, ensinar (4 saberes), caravana de Riverfield, uma passagem da Umbra, HUD novo, mundo infinito em pedaços com regiões pintadas à mão, modo HD pixel art.

**Falta:** Riverfield pintada no mapa (região própria), menu e pausa, os sprites do Giovanni, e o balanço.

O texto original da v0.2 fica abaixo para referência.

**O que entra**
- **A sua vila**, fundada onde você quiser num mapa aberto (D1, D8), e **Riverfield** como vizinha.
- 4 ou 5 construções (estufa, painel solar, cisterna, filtro, oficina) e um muro simples.
- **Defesa da base:** a fauna mutada do ninho mais próximo ataca a vila de vez em quando, mais forte se a área estiver poluída.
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

**Critério de saída:** você joga 2 vidas com a vila e acha que "já é um jogo". Os 10 a 20 testadores passaram para a Etapa 4.

**Não entra:** Laval, Volantes, poluição com custo, relíquias.

**Precisa estar respondido:** P2 (como Solenne se move), porque define a passagem da Umbra.

**Comunidade**
- **Recrutar testadores** pelo Instagram (formulário simples).
- **Votação:** nome de 1 morador ou de uma construção.
- Post "vocês escolheram, aqui está".
- Quando chegar a ~100–200 seguidores engajados: abrir um **Discord** (doc 05) para os testadores.

---

## 4B. Roteiro de blocos (o que fazemos agora, na ordem)

Cada bloco é um pacote que eu programo inteiro, com testes automáticos, e te entrego para testar no editor. Cada um termina com **"o que você testa"** (uns 10 minutos de jogo) e lista a **arte** que ele usa (ver `production/assets-para-gerar.md`). Enquanto a sua arte não chega, uso formas provisórias, e trocar depois é só colocar o PNG no lugar.

### Fechar a Etapa 3

| # | Bloco | O que eu faço | O que você testa | Arte que usa |
|---|---|---|---|---|
| B1 | **Menu, pausa e gravações** | Tela inicial (Novo jogo, Continuar, Opções, Sair), pausa com Esc, 3 espaços de save, volume e escala da tela | Abrir, salvar, sair e voltar no mesmo ponto | Logo provisório; fundo do menu (A9) |
| B2 | **Riverfield no mapa** | Região pintada a uns 3 pedaços da chegada, com porto, moinhos e casas como objetos; a caravana sai de lá de verdade | Andar até Riverfield, trocar com a caravana | Tiles (A1), Riverfield (A8) |
| B3 | **Sprites no jogo** | Leitor de tiras de animação: caído, inimigos, ninho, moradores, construções, plantas. Ordenação por altura (quem está mais embaixo fica na frente) | Ver tudo com a sua arte, andando em 4 direções | Tudo da prioridade 1 |
| B4 | **Balanço do MVP** | Robô que joga sozinho centenas de partidas; ajuste de custos, ataques e crescimento | Uma partida de 30 min: dá vontade de continuar? | — |

### Etapa 4: a sociedade (o MVP público)

| # | Bloco | O que eu faço | O que você testa | Arte que usa |
|---|---|---|---|---|
| B5 | **Responsáveis por lugar** | Cada construção tem um responsável; lugar vago para; quem constrói é responsável; painel do lugar (quem cuida, quem pode usar, o que produz). Save v6 com migração | Morrer e ver a oficina parar; construir uma nova e ser o dono dela | Ícone "vago" e "responsável" (A10) |
| B6 | **Confiança e conseguir gente** | Confiança 0 a 100 com cada morador; ganhar acesso por amizade; convencer (2 a 4 dias) e treinar (3 Achados + 3 dias) um morador | Ganhar a confiança de um morador e ele te autorizar | Retratos dos moradores (A5) |
| B7 | **O Sinete** | O Sinete fica no túmulo; levar à vila devolve a mochila por 1 dia de trabalho ou 1 favor; a vila guarda por 1 ano | Morrer longe, buscar o Sinete, recuperar as coisas | Sinete e túmulo (A4) |
| B8 | **Coisas estranhas** | 8 objetos em `assets/data/core/estranhos.json`; níveis ??? → Notado → Entendido → Dominado; estudar na oficina; usar no nível 0 é risco; cada uso suja a célula (D40) | Achar uma coisa numa ruína e identificar até o nível 2 | 8 ícones e ruínas menores (A11) |
| B9 | **Materiais e ferramentas básicas** | Fibra, pedra, bambu-vivo, sucata e vidro de ruína; faca de lasca, machadinha, pé-de-cabra e lente de leitura; mochila de 12 espaços. Se a G3 for "sim", o filtro de pano limpa o material contaminado | Fazer a lente e usar para identificar | Materiais, ferramentas e recursos no chão (A12) |
| B10 | **Os 8 problemas** | Gerador por semente com os 8 fatores e o ritmo Ventania; cartão do problema com 2 respostas (diálogo e ação); marcos na Crônica | Ver 3 problemas diferentes numa partida e resolver de jeitos diferentes | Ícone de alerta no lugar; retratos (A5) |
| B11 | **Riverfield como lugar** | Moradores de Riverfield, contratar um responsável lá (troca ou favor, D35), ajudar Riverfield sem ter vila (D38) | Contratar alguém de Riverfield para a sua oficina vaga | Moradores de Riverfield (A5) |
| B12 | **Pacote itch.io** | Tutorial curto (origem do Guarda, D3), build de Windows, página do itch.io, formulário dos testadores | Baixar do itch.io e jogar do zero | Capa e capturas (A9) |

**Dependências:** B5 vem antes de B6, B7 e B11. B8 vem antes de B9. B10 usa B5 e B6. B3 pode entrar a qualquer momento, assim que houver arte.

**Perguntas abertas que mudam blocos (ninguém decidiu ainda):**

| Pergunta | Bloco | Se for "sim" | Se for "não" |
|---|---|---|---|
| G1 duração do dia (2 s hoje; o GDD sugere ~1,75 min) | B4 | Reequilibro tudo para o dia longo e entram dia e noite | Fica 2 s até a camada C1 |
| G3 limpar o material contaminado | B9 | O filtro de pano limpa antes de construir | Continua indo direto para a obra |
| G4 lugar vago para de funcionar | B5 | Para de vez | Funciona a 50% |
| G8 quantos moradores (12 a 20?) | B6 | Sobe o teto de 5 | Fica 5 no MVP |

---

### Etapa 4 — A sociedade: o MVP, primeira versão pública no itch.io (6 a 8 semanas) ✱

É a Etapa nova da v0.3. Traz para o MVP o que a D24 e a D30 dizem que é o coração da V1.

**O que entra**
- **Responsáveis por lugar (D30):** cada construção tem um morador responsável. Lugar sem responsável não funciona. Quem constrói vira o responsável. Ao morrer, o novo caído chega sem cargo e ganha acesso de 3 jeitos: amizade com o responsável, construindo um lugar novo, ou a vila escolhendo.
- **Conseguir gente:** contratar em Riverfield (troca ou favor) e treinar um morador gastando Achados. As crianças e a nova geração ficam para a camada C6.
- **O Sinete (D30):** fica no túmulo; quem o leva à vila recupera a mochila do anterior, pagando tempo ou um favor. Não devolve cargos.
- **Coisas estranhas com identificação (D24):** objetos achados em ruínas e ninhos começam como "???" (nível 0). Estudar na oficina, gastando tempo e Achados, revela os níveis seguintes, com os nomes da narrativa §7.5 (Notado, Entendido, Dominado; "???" na tela para o Estranho). Começar com uns 8 objetos.
- **8 problemas (D29):** situações que a semente sorteia, resolvidas com diálogo ou com ação. Usar os 8 da narrativa §13.3 (#1, 2, 4, 7, 8, 9, 13, 14), como o GDD v0.1 recomenda.
- **Riverfield como lugar** de verdade no mapa, com comércio e contratação.

**Requisitos técnicos**
- Responsável e permissão guardados por construção no save (save v6, com migração: lugares antigos ficam com o morador mais próximo).
- Coisas estranhas e problemas em arquivos de dados (`assets/data/core/`), para entrar coisa nova sem programar.
- Diálogo simples com chaves de tradução (sem árvore complexa ainda).

**Critério de saída (§19):** entre **10 e 20 testadores** jogam 2 vidas e querem continuar, e conseguem explicar a ideia do jogo com as próprias palavras. Pelo menos metade comenta a morte "virar outra pessoa" como algo interessante, não como castigo.

**Não entra:** Laval, Volantes, poluição com custo, relíquias completas, crianças.

**Comunidade**
- Recrutar testadores pelo Instagram (formulário simples).
- Votação: o nome de uma coisa estranha.

---

## 5. As camadas

Depois do núcleo, o jogo cresce **uma camada por vez**. Cada camada:
- entra por cima do núcleo, sem reescrevê-lo;
- vira uma **atualização pública** com nome, notas e um post;
- tem seu próprio "passou se";
- só começa quando a anterior estiver fechada (§20, risco 1: um povo novo só entra quando o anterior estiver pronto).

A ordem abaixo é a recomendada. Entre camadas do mesmo grupo, **a comunidade pode votar a ordem**.

| # | Camada | O que entra | Precisa antes | Tamanho | Passou se |
|---|---|---|---|---|---|
| C1 | **O ano e a Umbra** | Ano completo de 3 a 4 h, luz do dia e da noite, Solenne passa, os Volantes chegam e comerciam | Núcleo | M | A passagem da Umbra é o momento mais lembrado pelos testadores |
| C2 | **Caldera e os Laval** | Vila dentro da montanha, energia de vapor e lava, contratar gente de lá | C1 | G | Jogadores visitam a Caldera e trazem algo útil para casa |
| C3 | **Poluição com custo e a Fumara** | Máquinas fósseis rendem mais e sujam a grade, a facção Fumara | C2 | M | Pelo menos um testador escolhe poluir e se arrepende |
| C4 | **Relíquias** | Faísca, Engenho, Enxerto, Marca e Curio, sobre a identificação da Etapa 4 | Núcleo | G | Jogadores trocam de estratégia por causa de uma relíquia |
| C5 | **A Crônica e os 20 problemas** | Diretor de eventos, Crônica completa, de 8 para 20 problemas (D29) | C1 | M | Dois jogos seguidos contam histórias diferentes |
| C6 | **Origens, famílias e gerações** | 10 a 15 origens, relações, crianças que crescem e assumem lugares (D30), Lazara e Rediva | Núcleo | G | Um lugar da vila passa para alguém nascido na partida |
| ~~C7~~ | ~~Subir: o Cais dos Volantes~~ | Saiu da V1 (10/12): vai para a **última parte do projeto**, só se valer a pena | — | — | — |
| ~~C8~~ | ~~Vale Úmido~~ | Saiu da V1 (D27): é a **primeira vila depois da 1.0** (10/12) | — | — | — |
| ~~C9~~ | ~~O caminho para rei~~ | A V1 não tem final (D24): vai para depois da 1.0, junto com a história principal | — | — | — |

**Tamanho:** P = até 4 semanas, M = 6 a 8, G = 10 a 12.

**Ponto de decisão: Early Access.** Depois da C2 ou da C3, o jogo pode ir para o **Acesso Antecipado da Steam** (venda de uma versão ainda em crescimento) em vez de esperar a 1.0. Isso dá retorno e dinheiro mais cedo, mas aumenta a cobrança e não tem volta. A Steam Next Fest (fevereiro, junho e outubro) serve para mostrar uma demo do jogo antes disso.

**A 1.0** sai quando C1 a C6 estiverem prontas e os saves de todas as versões públicas migrarem. Ela não tem final de história (D24).

**Depois da 1.0, mais camadas:** primeiro o **Vale Úmido** (a próxima vila, decidido em 10/12); depois a história principal e os finais (D23), o caminho para rei, Rizoma e Prospera (D27), a escolha de "narrador" (ritmo dos problemas), co-op de 2 a 4 (o código já está pronto), a vila voando, o chefe NPC (D10), Deserto, Costa, outros caminhos de subida. A ordem vai a voto. **Por último, se valer a pena:** o Cais dos Volantes, Solenne visitável (10/12).

---

## 6. O mundo também evolui (história ao vivo)

Para o jogo parecer vivo, a história do mundo pode avançar junto com as atualizações:
- **Cada atualização é um "ano do mundo".** A nota da atualização abre com uma entrada da Crônica: "No ano 3, os Laval abriram as portas da Caldera."
- **As escolhas da comunidade viram canon.** O resultado de uma votação de história ("a vila aceita os refugiados?") entra como evento no jogo e fica na Crônica pública.
- **O que é canon não vai a voto** (§19): a comunidade escolhe caminhos e sabores, não as revelações centrais.
- No Miro, um frame "Crônica pública" guarda a linha do tempo das atualizações e dos votos.

---

## 7. O banco de sementes (ideias guardadas)

Cada ideia que surge, sua ou da comunidade, vira uma **semente** no banco. Ela tem três estados, como o próprio jogo:

| Estado | Quer dizer |
|---|---|
| **Semente** | Ideia guardada, ainda sem lugar |
| **Broto** | Aprovada por você, já tem camada-alvo |
| **Árvore** | Está no jogo |

Cada semente leva: pilares (0 a 3), tamanho (P/M/G), o que precisa antes e quem sugeriu. A triagem é semanal, e **só o Giovanni aprova**. No Trello, o banco é uma lista própria; no Miro, é o frame "Geladeira" da §19, que passa a se chamar "Banco de sementes".

Sementes que já existem (da narrativa): a vila voando, o chefe NPC onipotente, a Rota Justa, as Velas-Espelho, o Deserto, a Costa, a máquina voadora feita na vila, o Gnomon restaurado, os grandes estados do mundo (§17).

---

## 8. Requisitos técnicos para crescer sem reescrever (technical-director)

Um jogo evolutivo só funciona se cada camada se encaixar sem quebrar o resto. Isso pede, desde a Etapa 0:

| Requisito | Por quê |
|---|---|
| **Núcleo pequeno e estável**, com testes | Tudo se apoia nele |
| **Cada camada é um módulo** que se registra no núcleo, com uma chave liga/desliga | Dá para testar a camada isolada e desligá-la se der problema |
| **Conteúdo em dados**, não em código (construções, inimigos, origens, eventos em arquivos) | Uma origem nova não exige programar |
| **Save versionado com migração**, e um teste por versão pública | Jogador nunca perde o mundo numa atualização |
| **Mesma semente + mesmos comandos = mesmo mundo** | Reproduzir bugs que jogadores relatam |
| **Notas de atualização geradas a cada versão** (`/patch-notes` do template) | Ritmo público sem trabalho extra |

---

## 9. Requisitos que valem em todas as etapas

| Área | Requisito |
|---|---|
| Arquitetura | Simulação em dados puros, ações como comandos, save versionado com semente (doc 03) |
| Testes | Toda regra da simulação tem teste automático; todo formato de save novo tem teste que abre o save antigo |
| Idiomas | Nenhum texto escrito direto no código: sempre chave + tabela PT/EN |
| Arte | Seguir o guia de estilo; **guardar a licença** de cada asset feito com IA ou baixado |
| Jurídico | Nada de nomes ou textos de Numenera; nomes novos passam por checagem de PT/EN e de marcas |
| Escopo | Um povo novo só entra quando o anterior estiver fechado (§20, risco 1) |
| Ritmo | Marcos de 4 a 8 semanas, cada camada com uma atualização e um post (§20, risco 8) |
| Documentos | Toda decisão nova atualiza o `.md`, o `.xlsx` **e o Miro** |

---

## 10. Como fica no Trello, no GitHub e no Miro

**Trello:** um quadro "Solarpunk — Produção" com as listas **Banco de sementes**, **Núcleo (Etapas 0 a 4)**, uma lista por camada à medida que ela começa, **Em andamento (máx. 3)** e **Feito**. Cada tarefa cabe em 1 a 3 dias.

**GitHub:** um "milestone" por etapa do núcleo e por camada; issues para bugs e código, com link para o cartão do Trello. Cada atualização pública vira uma "release" com as notas.

**Miro:** frame "Plano de implementação" (núcleo + camadas), "Banco de sementes" e "Crônica pública".

---

## 10A. Pontos do GDD v0.1 que afetam o código (09/12)

| Ponto | Estado | O que muda no código |
|---|---|---|
| **G1, duração do dia** (hoje 2 s; D14 pede ano de 3 a 4 h; GDD sugere ~1,75 min por dia) | **Aguarda o Giovanni** | Só um número em `world.json` (`seconds_per_day`). Até a decisão fica 2 s, para testar rápido. Os números por dia (fome, crescimento, ataques) vão precisar de rebalanço quando mudar |
| **G3, material contaminado precisa ser limpo?** | **Aguarda o Giovanni** | Se sim: a oficina limpa o material antes de ele servir para construir (passo a mais na Etapa 4) |
| **G8, 12 a 20 moradores na V1** (hoje o máximo é 5) | **Aguarda o Giovanni** | Só o limite em `village.json`; o custo de desempenho dos moradores é baixo |
| **D35, sem dinheiro** | Decidido | O código já é só troca (a caravana troca material por material). Nada a mudar; a regra vale para todo comércio novo |
| **D37, Caldera e Solenne fechadas, entrada difícil** | Decidido | Entra na C2 (Caldera) e, na última parte do projeto, no Cais: a entrada passa por etapas (troca na Boca, prova, padrinho, aprendizado) |

## 11. Próximos passos imediatos (09/12, noite)

| Quem | O quê |
|---|---|
| Eu | B1 (menu e pausa) e B2 (Riverfield no mapa), depois B5 (responsáveis) |
| Você | Gerar a arte da **prioridade 1** de `production/assets-para-gerar.md` (tiles, caído, 3 inimigos, plantas) |
| Você | Responder G1, G3, G4 e G8 quando puder (mudam os blocos B4, B5, B6 e B9) |
| Você | Criar o repositório no GitHub (ainda sem backup) |
| Agentes de design | Detalhar os 8 objetos estranhos (nomes, efeitos, riscos) para o B8 |

## Atualizar documentos
- `narrativa-do-mundo.md` §19: trocar a tabela de versões por "núcleo + camadas" (§3 e §5 deste plano).
- `projeto-semente/06-roadmap.md`: apontar para este plano; Fase 4 (co-op) vira camada futura.
- Miro: frame "Plano de implementação" refeito; frame "Geladeira" vira "Banco de sementes".
- Trello: quadro com as listas da §10.
- v0.3: Miro (frame "Plano de implementação") e Trello ganham a Etapa 4 e perdem C8 e C9 da 1.0.
