# Plano de implementação — versão 0.2: um jogo que cresce

> **Status:** proposta para o Giovanni aprovar. Nada aqui é canon até ele dizer sim.
> **Data:** 08/12/2026
> **Quem trabalhou:** producer (etapas, prazos, riscos), technical-director (arquitetura para crescer sem reescrever), game-designer (núcleo e camadas) e community-manager (trilha do Instagram), seguindo as definições de `.claude/agents/`.
> **Base:** `design/narrative/narrativa-do-mundo.md` v0.5 (D1–D21, §19, §20), `projeto-semente/03`, `05` e `06`.
> **0.2 (08/12):** o núcleo passa a ser o **MVP** (batalha, construção de base, tudo solarpunk). Pedido do Giovanni: o jogo deve ser **evolutivo**, começar básico e ir se transformando com o tempo. O plano deixa de ser "protótipo → demo → V1 num grande lançamento" e vira **núcleo + camadas**, com o jogo público desde cedo e uma atualização a cada camada. A v0.1 ficou guardada em `production/plano-de-implementacao-v0.1.md`.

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
| Solenne visitável com 1 zona e 2 caminhos de subida | Só o **Cais dos Volantes** na 1.0 | D21, P5 |

---

## 3. Visão geral

| Fase | O que é | Público? | Duração estimada* |
|---|---|---|---|
| **Núcleo** | Etapas 0 a 3: fundação, grade ecológica, uma vida, a vila | Etapas 1 e 2 só em vídeo; Etapa 3 no itch.io | 5 a 7 meses |
| **Camadas** | Uma ideia do mundo por vez, cada uma com uma atualização | Sim, a cada 6 a 10 semanas | 12 a 18 meses |
| **1.0** | Quando as camadas da lista da V1 estão prontas e os saves migram | Lançamento na Steam | — |
| **Depois** | Mais camadas: co-op, a vila voando, o chefe NPC, mais vilas | Atualizações | sem fim |

\* Supondo **15 a 20 horas por semana**. São faixas, não promessas. O total até a 1.0 fica em **18 a 26 meses**, igual à v0.1, mas o jogo fica **jogável em público por volta do 6º mês** em vez de só no fim.

---

## 4. O núcleo é o MVP (Etapas 0 a 3)

O núcleo é a parte que **não muda depois**: a grade, o caído, a vila e a sucessão. Por isso ele vem primeiro e precisa ser divertido sozinho.

**O fim da Etapa 3 é o MVP** *(MVP = "produto mínimo viável": a menor versão que já é um jogo de verdade e mostra a ideia)*. Pedido do Giovanni em 08/12: algo bom para começar a jogar e entender a ideia, com **batalha**, **construção de base** e **tudo no tema solarpunk**.

| Pilar do MVP | O que o jogador faz | Como fica solarpunk |
|---|---|---|
| **Batalha** | Enfrenta 3 tipos de fauna mutada com 1 arma; purifica o ninho para a área parar de gerar monstros | Os monstros nascem da poluição; purificar rende mais que matar (pilar 2) |
| **Construção de base** | Funda a vila onde quiser e constrói estufa, painel solar, cisterna, filtro e um muro simples; a fauna ataca a base de vez em quando | Toda energia é limpa; as construções regeneram a grade em volta |
| **Regeneração** | Planta, e o mapa morto fica verde ao redor da base | É o espetáculo do jogo (Terra Nil) |
| **Sucessão** | Morre, escolhe o próximo caído entre 3; a base continua | O que você ensinou fica na vila (pilar 1) |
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

### Etapa 3 — A vila: o MVP, primeira versão pública no itch.io (8 a 12 semanas)

É o "Protótipo itch.io" da §19.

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

**Critério de saída (§19):** entre **10 e 20 testadores** jogam 2 vidas e querem continuar, e conseguem explicar a ideia do jogo com as próprias palavras.

**Não entra:** Laval, Volantes, poluição com custo, relíquias.

**Precisa estar respondido:** P2 (como Solenne se move), porque define a passagem da Umbra.

**Comunidade**
- **Recrutar testadores** pelo Instagram (formulário simples).
- **Votação:** nome de 1 morador ou de uma construção.
- Post "vocês escolheram, aqui está".
- Quando chegar a ~100–200 seguidores engajados: abrir um **Discord** (doc 05) para os testadores.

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
| C1 | **O ano e a Umbra** | Ano completo de 3 a 4 h, Solenne passa, a sombra corta a luz, os Volantes chegam e comerciam | Núcleo | M | A passagem da Umbra é o momento mais lembrado pelos testadores |
| C2 | **Caldera e os Laval** | Vila dentro da montanha, energia de vapor e lava, novos moradores e saberes | C1 | G | Jogadores visitam a Caldera e trazem algo útil para casa |
| C3 | **Poluição com custo e a Fumara** | Máquinas fósseis rendem mais e sujam a grade, limiares por região, a facção Fumara | C2 | M | Pelo menos um testador escolhe poluir e se arrepende |
| C4 | **Relíquias** | Faísca, Engenho, Enxerto, Marca e Curio; pesquisa na vila | Núcleo | G | Jogadores trocam de estratégia por causa de uma relíquia |
| C5 | **A Crônica e as Reviravoltas** | Diretor de eventos, Crônica completa, escolhas da comunidade viram eventos | C1 | M | Dois jogos seguidos contam histórias diferentes |
| C6 | **Origens e herança** | 10 a 15 origens, aposentar, Lazara e Rediva | Núcleo | M | Jogadores comentam a origem que tiraram |
| C7 | **Subir: o Cais dos Volantes** | Solenne visitável no Cais, 1 ou 2 caminhos de subida | C1, C2 | G | Chegar lá em cima é sentido como conquista |
| C8 | **Vale Úmido** | Segunda vila de fora, floresta e biogás | C3 | M | Há um motivo claro para ir ao Vale |
| C9 | **O caminho para rei** | Reputação com os povos, tomar ou reinar | C7 | G | Pelo menos um final de partida de "rei" acontece |

**Tamanho:** P = até 4 semanas, M = 6 a 8, G = 10 a 12.

**Ponto de decisão: Early Access.** Depois da C2 ou da C3, o jogo pode ir para o **Acesso Antecipado da Steam** (venda de uma versão ainda em crescimento) em vez de esperar a 1.0. Isso dá retorno e dinheiro mais cedo, mas aumenta a cobrança e não tem volta. A Steam Next Fest (fevereiro, junho e outubro) serve para mostrar uma demo do jogo antes disso.

**A 1.0** sai quando C1 a C9 estiverem prontas (é a lista da V1 da D8 e da D21) e os saves de todas as versões públicas migrarem.

**Depois da 1.0, mais camadas:** co-op de 2 a 4 (o código já está pronto), a vila voando, o chefe NPC (D10), Deserto, Costa, outros caminhos de subida. A ordem vai a voto.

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

**Trello:** um quadro "Solarpunk — Produção" com as listas **Banco de sementes**, **Núcleo (Etapas 0 a 3)**, uma lista por camada à medida que ela começa, **Em andamento (máx. 3)** e **Feito**. Cada tarefa cabe em 1 a 3 dias.

**GitHub:** um "milestone" por etapa do núcleo e por camada; issues para bugs e código, com link para o cartão do Trello. Cada atualização pública vira uma "release" com as notas.

**Miro:** frame "Plano de implementação" (núcleo + camadas), "Banco de sementes" e "Crônica pública".

---

## 11. Próximos passos imediatos (Etapa 0, semana 1)

1. Criar o repositório no GitHub e me dar acesso, para eu fazer o primeiro commit desta pasta.
2. Rodar `/start` e `/setup-engine` do template.
3. Instalar Git LFS e o gdUnit4.
4. Fazer o teste de estilo (pixel 32 px vs. ilustrado).
5. Preparar o primeiro post na conta do estúdio.

## Atualizar documentos
- `narrativa-do-mundo.md` §19: trocar a tabela de versões por "núcleo + camadas" (§3 e §5 deste plano).
- `projeto-semente/06-roadmap.md`: apontar para este plano; Fase 4 (co-op) vira camada futura.
- Miro: frame "Plano de implementação" refeito; frame "Geladeira" vira "Banco de sementes".
- Trello: quadro com as listas da §10.
