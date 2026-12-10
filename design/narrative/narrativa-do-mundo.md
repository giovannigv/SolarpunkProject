# Narrativa e design do mundo — versão 0.7.1

> **Status:** Provisório. Só a §1 é canon, porque são decisões do próprio Giovanni. Todo o resto é texto de trabalho.
> **Data:** 09/12/2026
> **Quem trabalhou:** narrative-director (estrutura, temas, consolidação), world-builder (mundo, contradições, linha do tempo, nomes), game-designer com systems-designer e economy-designer (loop, sistema de personagem, combate, poluição, fases, problemas), art-director (direção visual) e producer (escopo, versões, board). Todos seguiram as definições de `.claude/agents/`.
> **Fontes do projeto:** GDD_SolarPunk (2024), mini documento "SolarPunk" (Riverfield / Velha Tumis), `projeto-semente/00–06`, as mensagens do Giovanni de 07/12 a 09/12 e `historia-3-fases-ideias.md` (09/12).
> **0.5 (07/12, 17h):** entram as respostas do Giovanni (D16–D21 e mudanças em D5, D8, D10, D13, D14).
> **0.6 (09/12, 12h30):** entram as respostas do Giovanni às perguntas H (D23–D33).
> **0.7 (09/12): reorganização.** O documento foi reordenado e as ideias aprovadas de `historia-3-fases-ideias.md` entraram aqui. Ver §0.3.
> **Substitui:** as versões 0.1 a 0.6. As contradições entre elas estão resolvidas na §17.

---

## 0. Como ler este documento

### 0.1 Legenda
| Marca | Quer dizer |
|---|---|
| **Canon** | Decidido pelo Giovanni. Está na §1 (D1–D33). Só muda se ele mudar |
| **Proposta** | Ideia da equipe, ainda não aprovada. Pode mudar ou sair |
| *(prov.)* | Nome provisório, fácil de trocar |
| **V1** | A primeira versão do jogo à venda (ver §3) |
| **Depois** | Fica para atualizações depois da V1 |
| ★ | Item recomendado para a V1 (na lista de problemas, §13) |

Cada seção traz no título, ou logo abaixo dele, se é **Canon**, **Proposta** ou uma mistura. Quando é mistura, cada linha cita a decisão (por exemplo, "D27") ou diz "Proposta".

### 0.2 Onde ficam as outras coisas
| O quê | Onde |
|---|---|
| Tabelas completas (nomes, origens, perguntas) | `narrativa/mundo-tabelas.xlsx` |
| Mapa visual de ideias e conexões | Miro (D15): [Solarpunk, Mapa do mundo](https://miro.com/app/board/uXjVEF-2b5s=/) |
| Ideias de 09/12 com mais detalhe | `narrativa/historia-3-fases-ideias.md` |
| Guia de arte | `design/art/direcao-visual.md` |
| Plano de produção | `production/plano-de-implementacao.md` |
| Tarefas | Trello e GitHub (D15) |

### 0.3 O que mudou na 0.7
- **Ordem nova:** primeiro o canon e o resumo, depois o que entra na V1, o mundo, a história, os personagens e os sistemas.
- **Entraram as ideias aprovadas de 09/12:** comunidades e formas de governo (§4.4), 15 personagens (§6), as 3 fases de jogabilidade (§8), responsáveis por lugar (§9.2), o Sinete (§10.3), energia cinética (§11.3) e o gerador de problemas com a lista completa dos 34 (§13).
- **História principal (D23):** a seção antiga "Arcos do mundo (no lugar de atos e finais)" foi reescrita. Agora existe uma história com fim, depois da V1. Os 3 atos aparecem como esqueleto possível, ainda como Proposta (§5).
- **Morte (D30):** a "Legitimidade 0–100" saiu. No lugar dela entram os **responsáveis por lugar** (§9.2 e §10).
- **Arte:** o estilo foi corrigido para **HD pixel art**, com tiles de 32 px (§14). O texto antigo falava em 16 px.
- **Escopo:** a tabela de versões foi alinhada com D5 (V1 só para um jogador), D24 (V1 sem final) e D27 (V1 com duas vilas). Ver §3.
- **Sistema de personagem:** as três reservas (Fôlego, Reflexo, Juízo) e a trilha de dano saíram, por D17. Ficou "vida + Fôlego" como Proposta.
- **0.7.1 (09/12, 14h): D34–D40 e a seção 4A.** Entraram as decisões D34 a D40 (a Trama, sem dinheiro, três caminhos, Solenne e Caldera fechadas, o jogador como trabalhador, o poder corrompe, relíquias que corrompem). Nova §4A com os três caminhos por dentro, a vida sem dinheiro, as opções do jogador e os exploradores com dez relíquias. Menções a dinheiro e a Solenne e Caldera abertas foram ajustadas no resto do documento (ver §17).

### 0.4 Glossário rápido (termos que podem confundir)
| Termo | Em palavras simples |
|---|---|
| **Caído** | O personagem que você controla. Sempre é alguém que saiu de Solenne |
| **Semente** | Um número que gera o mundo de uma partida. Mesma semente = mesmo mundo |
| **Determinístico** | O jogo não sorteia se a sua ação dá certo. Se você tem a força ou a ferramenta, funciona (D16) |
| **Achados** | A "experiência" (XP) deste jogo. Vem de descobrir, não de matar |
| **Grau** | A dificuldade de algo, de 0 a 10, mostrada na tela |
| **Empenho** | Esforço extra que você gasta para baixar o Grau |
| **Umbra** | A sombra que Solenne joga no chão quando passa |
| **Strata** | As civilizações antigas que já sumiram |
| **Loop** | O que o jogador repete: o ciclo de jogar |
| **Canon** | O que vale de verdade na história e no jogo |

---

## 1. Decisões do Giovanni (canon)

**Canon.** Tabela copiada da 0.6 sem mudanças. Só o Giovanni muda estas linhas.

| # | Decisão |
|---|---|
| D1 | **O centro do jogo é a vila que você constrói** e as pessoas que traz para ela. Os moradores pesquisam, dão ideias e constroem máquinas com você. |
| D2 | **É uma aventura sem fim, com sucessão de personagens.** Quando um personagem morre, você continua com outro, sem penalidade para a vila. Cada um começa sem nada e **não herda os cargos do anterior** (D30). |
| D3 | **Há de 10 a 15 motivos diferentes para alguém sair do céu**, e não só "cair". O primeiro personagem pode ser um guarda. |
| D4 | **O objetivo é livre.** O jogador pode subir, ficar embaixo, juntar-se ao reino, descobrir as verdades dele ou trazer a escuridão com os do fóssil. Subir é sempre uma opção, nunca uma obrigação. |
| D5 | **A primeira versão é só para um jogador.** O co-op fica para o futuro, mas o código já é pensado para ele: uma vila só, mantida pelo host; quem sai do jogo vira morador controlado pela IA e retoma ao voltar. |
| D6 | **O combate existe e alimenta a construção:** monstros, coleta e farm, no espírito de State of Decay. |
| D7 | **Os Laval são humanos**, com roupas e visual próprios, porque sai mais barato. |
| D8 | **Primeira versão:** uma vila dentro da montanha (Caldera, dos Laval), uma vila fora da montanha (Riverfield, onde acontecem os negócios), talvez uma segunda vila de fora com outros recursos (Vale Úmido; **saiu da V1 pela D27**), e **a sua vila onde você quiser começar, do tamanho que quiser, num mapa aberto**. |
| D9 | **O tom é de aventura, no meio-termo:** nem cozy como Stardew, nem sombrio. |
| D10 | **Virar rei é um objetivo válido.** Virar onipotente é o caminho do vilão; o personagem que vira chefe NPC fica como **ideia para o futuro**. |
| D11 | **Numenera é a inspiração forte:** reinos caídos, mutações e relíquias que você instala no corpo, como base do combate e da exploração. |
| D12 | **A poluição é reversível, mas exige trabalho constante.** Muito progresso vem com ela e muita coisa se perde por causa dela, como na nossa sociedade. O jogo se passa num futuro distante. |
| D13 | **Os nomes têm que funcionar em PT e EN.** Aprovados: Solenne, Umbra, Fumara, Ardium, Volantes, Strata, Gnomon, Lazara, Rediva. **Pangea foi recusado** (real demais): o nome do mundo continua em aberto. |
| D14 | **O reino passa uma vez por ano, e um ano de jogo dura de 3 a 4 horas.** Ele é levado pelos ventos (D22). |
| D15 | **Ferramentas:** Miro para visualizar ideias e conexões, Trello para as tarefas, GitHub para o projeto, Instagram para chamar a comunidade. |
| D16 | **Sem dados:** o resultado das ações é previsível (determinístico). |
| D17 | **Vida normal**, como em qualquer RPG de aventura (a "trilha de dano" entre três barras foi descartada). |
| D18 | **Achados não gastos perdem metade na morte.** |
| D19 | **Lazara usa uma máquina dos Strata, sem magia; cada volta custa uma memória.** |
| D20 | **Arte:** HD pixel art com o clima de Kynseed (atualizada pela D56; antes: "pixel 32 px ou ilustrado, a decidir"). |
| D21 | **Solenne já é visitável na primeira versão** (ajustada pela D52: só o Cais, na última parte do projeto) (o Cais dos Volantes), além da Umbra e da silhueta. |
| D22 | **Solenne é levada pelos ventos, como uma ave que migra.** A Umbra passa uma vez por ano, numa data que varia um pouco (decidido em 08/12). |
| D23 | **Existe uma história principal.** Ela pode terminar acabando com o poder de Solenne (a vila de cima) ou com os poderes de baixo (Fumara e Ardium), ou com um jeito de conviver. O sentido é deixar o mundo como o solarpunk deveria ser, e isso também pode gerar problemas. Os finais serão detalhados depois (09/12). |
| D24 | **A V1 não tem final.** O foco da V1 é: coletar recursos, achar coisas estranhas com **níveis de identificação** (você vai entendendo o que a coisa é aos poucos) e crescer uma vila. A história entra nas atualizações seguintes (09/12). |
| D25 | **Quem empurrou o primeiro guarda é sorteado** entre os três suspeitos (Ismera, Severin, Kesta) (09/12). |
| D26 | **"Deixar melhorar" tem 3 respostas** (permitir, fazer junto, negar), e o jogo favorece **fazer junto** (09/12). |
| D27 | **V1 com duas vilas de duas regiões:** Riverfield, no mesmo plano, e Caldera, a termal. Vale Úmido, Rizoma e Prospera ficam para depois (09/12). |
| D28 | **Solenne tem verde de estufa por dentro e ouro e espelho por fora.** Vamos gerar uma imagem com IA para pensar o visual (09/12). |
| D29 | **Problemas:** 8 no protótipo e 20 na V1, resolvidos às vezes com diálogo e às vezes com ações. O desenho fica com os agentes de game design (09/12). |
| D30 | **Morrer = virar outra pessoa.** O novo caído não é responsável por nada: para mexer nas coisas, precisa fazer parte da sociedade, como alguém que chega numa vila nova. A permissão é **por lugar** (forja, horta, oficina), e não por item. Um lugar sem responsável precisa de alguém: contratar de outra vila, convencer, treinar ou criar a próxima geração ao longo dos anos. Tudo gasta tempo. Para recuperar os itens do anterior existe uma **identidade no corpo** (nome provisório: Sinete), medida para não ficar fácil demais (09/12). |
| D31 | **Conquistar à força é sempre possível.** É mais rápido, mas depois os moradores trabalham mal, fogem ou se revoltam (09/12). |
| D32 | **Os Pardais ficam para depois da V1.** A história deles: são jovens de Solenne que percebem a falta de harmonia entre o que o reino diz e o que ele faz e aplica (09/12). |
| D33 | **O ritmo dos problemas é escolhível** (Calmo, Ventania, Imprevisível), como a dificuldade em RimWorld, para manter o jogo vivo. Entra depois da V1; na V1 fica só o Ventania (09/12). |
| D34 | **O passado do mundo (ideia do Giovanni, 09/12, 14h):** depois de muito tempo e de muitas mudanças, a humanidade decidiu se **descentralizar**: cooperativismo, ajuda mútua e cuidado com o ambiente, porque a poluição estava forte demais. Durante essa transformação aconteceram muitas guerras, e a tecnologia foi usada pensando em melhorias, mas tudo tem problema. No fim, a humanidade quase acabou. Sobraram poucas pessoas em vilarejos, que sobrevivem usando essa tecnologia agora junto do ambiente. O nome do mundo foi escolhido por todos, pela rede (detalhes em §4.6). |
| D35 | **Depois do colapso nasceu uma cultura solarpunk:** as pessoas se acostumaram aos problemas e formaram comunidades autossuficientes, que produzem só o que precisam. **Não existe dinheiro:** tudo é na base da troca, e a sociedade gera ela mesma o que precisa (09/12, 14h). |
| D36 | **A humanidade seguiu três caminhos.** Um grupo foi para o **céu** (Solenne): criou um terreno que aproveita sol e vento e levantou voo, guiado pelas correntes de ar. Outro foi para **dentro da Terra** (Laval, Caldera), atrás da energia termal, para decidir a própria evolução e tecnologia. O povo da **superfície** é mais honesto, prefere ficar onde está e vive de forma modesta, mas com brilho nos olhos (09/12). |
| D37 | **Solenne e Caldera são fechadas.** São tão autossuficientes e cuidadas que cada pessoa a mais é um possível problema. Têm controle rígido de natalidade. Entrar é um processo muito difícil, e elas não aceitam quem não tem a evolução e o ensinamento delas (09/12). |
| D38 | **O jogador é um trabalhador que pode mudar o mundo:** conversar, escolher alternativas e fazer o mundo do jeito que quiser. Pode construir a própria vida ou entrar numa vila. **As opções ficam sempre abertas**, porque nunca se sabe se dá para fazer aliados (09/12). |
| D39 | **Nenhuma cidade é um sonho.** O ideal é todos terem o mesmo poder, mas comunidades grandes escolhem quem comanda. Nem sempre funciona: há quem não quer largar o cargo e quem mata pelo poder. **O poder corrompe** (09/12). |
| D40 | **Relíquias** são coisas do passado que ninguém entende. Umas melhoram o corpo, outras são itens para jogar ou usar. Elas **corrompem o corpo e o ambiente**, e por isso ninguém foi ao máximo. Exploradores vão atrás delas e vivem aventuras malucas (ex.: alguém que queria um rabo de macaco e usou a relíquia errada). Inspiração: o modelo de itens de uso único do Numenera, só como ideia, com nomes nossos (09/12). |
| D41 | **Duração do dia:** começar com **1,75 min por dia** (ano de cerca de 3,5 h), noite curta e dormir pula a noite. O valor final sai dos testes jogando. (GDD G1, 10/12) |
| D42 | **A vila continua viva quando o caído está longe.** Se não tiver defesa ou se a defesa for fraca, **ela pode ser atacada**. (GDD G2, 10/12) |
| D43 | **Material contaminado precisa ser limpo antes de construir** (pela oficina ou pelo filtro). (GDD G3, 10/12) |
| D44 | **Lugar e vila sem gente depende da situação:** podem seguir um tempo sozinhos e depois parar, ou morrer tudo e perder a população. (GDD G4, 10/12) |
| D45 | **Gastar Achados é um dilema do jogador:** ensinar a vila (para sempre) ou evoluir o caído (some com ele). A tela mostra a comparação. (GDD G5, 10/12) |
| D46 | **O jogo nunca termina.** Se a vila cair, a ideia é sobreviver, mesmo recomeçando do zero. O jogador decide se vale continuar no mesmo lugar ou mudar. O aviso vem **dentro do mundo**, sem quebrar a imersão (ex.: um morador, a Crônica, um sinal na paisagem). (GDD G6, 10/12) |
| D47 | **A balança de troca** mostra 3 níveis por item ("precisam muito / um pouco / não precisam"), e o número só aparece na dica do mouse. (GDD G7, 10/12) |
| D48 | **V1 com 12 a 20 moradores**, testando 12 primeiro na Etapa 4 (GDD G8, 10/12) |
| D49 | **O nome do mundo será decidido pela comunidade, na página do Instagram** (P1, 10/12). |
| D50 | **Além da vida, existe uma barra de Fôlego** para habilidades e Empenho (P3, 10/12). |
| D51 | **Depois da V1, a próxima vila é o Vale Úmido** (P4, 10/12). |
| D52 | **De Solenne, só o Cais dos Volantes é visitável**, e ele fica para a **última parte do projeto**: vamos ver se vale a pena (P5, 10/12; ajusta a D21). |
| D53 | **O primeiro post do Instagram é um vídeo explicando o que é o solarpunk**; depois seguimos (teste visual, votação do nome) (P6, 10/12). |
| D54 | **Jogos de referência para conversar sobre a história:** Frostpunk, Against the Storm e Kynseed, os três (P7, 10/12). |
| D55 | **Empenho em inglês é Effort** (P8, 10/12). |
| D56 | **A arte é HD pixel art** com o clima de Kynseed (tiles de 32 px, personagens 32×48, base 640×360), como decidido em 08/12. A D20 foi atualizada (P9, 10/12). |
| D57 | **Os Garimpeiros são uma guilda própria, com a sua base de sobrevivência.** Todo mundo no mundo está ligado a alguma comunidade (P10, 10/12). |
| D58 | **O controle de natalidade aparece numa missão secundária** que mostra o tema; design em `missoes-secundarias.md` (M01) (P11, 10/12). |
| D59 | **A Prospera manda pelo direito à energia:** cada pessoa tem um **tempo de energia** liberado, e isso controla o que ela pode fazer e aonde pode ir. É o poder sobre as pessoas sem dinheiro (P12, 10/12). |
| D60 | **A recusa vale para os outros, não para o nosso herói.** O caído é visto como alguém especial ("foda"), e as pessoas tendem a ajudá-lo a entrar (P13, 10/12; ajusta a D37 para o jogador). |

**Decisões herdadas do Projeto Semente que continuam valendo:** Godot 4.7.2 com GDScript, 2D vista de cima, PC/Steam, dev solo com IA, devlog no Instagram com votações e os três pilares:
1. Tudo que você faz deixa marca.
2. Regenerar é mais forte que destruir.
3. Juntos vamos mais longe.

> **Nota sobre D20 (arte):** o estilo foi fechado em 08/12 como **HD pixel art** (ver §14 e `design/art/direcao-visual.md`). A linha D20 acima foi mantida como estava; vale o Giovanni confirmar se quer atualizá-la.

---

## 2. O jogo em uma página

**Canon na essência (D1, D2, D4, D9, D12, D23, D24). O texto é de trabalho.**

**Premissa:** num futuro muito distante, sobre as ruínas de civilizações esquecidas, um reino flutuante colhe a luz do sol e deixa na sombra as vilas por onde passa. Você é alguém que saiu de lá, por vontade própria ou não. Chega sem nada, funda uma vila, atrai gente, estuda coisas estranhas e decide o que fazer com o céu: voltar, mudá-lo, reinar sobre ele ou derrubá-lo. Quando o seu personagem morre, você vira outra pessoa, e a vila continua.

**História principal (D23):** existe uma história com fim. Ela pode terminar com o poder de cima caindo (Solenne), com os poderes de baixo caindo (Fumara e Ardium) ou com um jeito de conviver. O sentido é deixar o mundo como o solarpunk deveria ser, e isso também traz problemas novos. Os finais serão detalhados depois.

**A V1 não tem final (D24):** na primeira versão, você coleta recursos, acha coisas estranhas que vai entendendo aos poucos (níveis de identificação) e faz uma vila crescer. A história principal entra nas atualizações seguintes.

**Tema central:** *energia limpa não é o mesmo que energia justa.* Solenne não polui nada e, mesmo assim, destrói, porque tira a luz de quem está embaixo. O jogo pergunta **de quem é o sol**.

**O lado punk:** Solenne é bonita, mas o poder está em poucas mãos. E o jogador pode virar aquilo que combatia.

**Temas de apoio:**
- **Todo império vira ruína para o próximo.** Solenne é a camada de agora. A sua vila pode ser a próxima.
- **Poluir é emprestar do futuro.** Dá resultado rápido e cobra depois.
- **Quem sofre a sombra pode lançar a sua.** Subir ao topo não significa ser melhor.
- **O que não é ensinado se perde.** O conhecimento passa de caído para caído pela vila.
- **Ninguém é autossuficiente.** O reino arrogante depende, em segredo, do chão.
- **Ninguém herda poder só por chegar** (D30). O novo caído precisa ganhar o seu lugar.

**Tom (D9):** aventura no meio-termo, com humor, calor humano e perigo real. Nem cozy como Stardew, nem sombrio. A natureza bonita está ao lado de ruínas estranhas. Referências de tom: Nausicaä, Eastward e a sensação de descoberta de Numenera.

**Fórmula:** *a vila de Necesse/Stardew + a comunidade e as expedições de State of Decay + as camadas e as relíquias de Numenera + a regeneração de Terra Nil + o tempo em anos de Kynseed.*

**Os três pilares (canon, do Projeto Semente):**
1. Tudo que você faz deixa marca.
2. Regenerar é mais forte que destruir.
3. Juntos vamos mais longe.

---

## 3. O que entra na V1 e o que vem depois

**Canon onde cita uma decisão. O resto é Proposta do producer.**

| Assunto | Protótipo | V1 | Depois da V1 | Base |
|---|---|---|---|---|
| Jogadores | 1 | 1 (código pensado para co-op) | Co-op: uma vila no host, quem sai vira morador da IA | D5 |
| História principal | Não | **Não tem final.** Só pistas e mundo | História principal com finais | D23, D24 |
| Foco | Coletar, construir, morrer e continuar | Coletar, identificar coisas estranhas, crescer a vila | Expandir, conquistar, convencer, transformar | D24 |
| Vilas do mundo | Sua vila + Riverfield | Sua vila + **Riverfield** (mesmo plano) + **Caldera** (termal, dos Laval) | Vale Úmido, Rizoma, Prospera, outras | D8, D27 |
| Solenne | Umbra e silhueta | Umbra e silhueta | **Cais dos Volantes** visitável, na última parte do projeto (se valer a pena) | D21, D52 |
| Pardais e Kesta | Não | Não | Sim | D32 |
| Problemas sociais | **8** | **20** | Os outros 14 e novos | D29 |
| Ritmo dos problemas | Ventania | Só **Ventania** | Escolher Calmo, Ventania ou Imprevisível | D33 |
| Morte | Próximo caído, sem cargos | Responsáveis por lugar e Sinete | Runas de reviver (a testar) | D2, D30 |
| Conquistar à força | — | Possível, com custo | Mais formas | D31 |
| "Deixar melhorar" | — | 3 respostas, "fazer junto" favorecido | — | D26 |
| Origens | 2 | 10 a 15 | Mais | D3 |
| Virar rei | Não | Proposta: não (precisa da história) | Sim | D10, D24 |
| Chefe NPC criado pelo jogador | Não | Não | Ideia para o futuro | D10 |
| Lazara e Rediva | Não | Proposta: sim, como renascer raro | — | D19 |

### 3.1 Marcos de produção (Proposta do producer, ajustada na 0.7)
| Versão | Conteúdo | Passou se… |
|---|---|---|
| **Protótipo 0** (vídeo no Instagram) | A grade ecológica (Fase 1 do roadmap) | Ver o mapa ficar verde é satisfatório e 50 anos de simulação não colapsam |
| **Protótipo itch.io** | Sua vila + Riverfield, 2 origens, coleta, 3 ou 4 construções, 3 a 5 moradores, 1 arma, 3 inimigos, **morte → próximo caído**, **uma** passagem da Umbra, os **8 problemas**. Só solo. PT/EN prontos no código | Entre 10 e 20 testadores jogam 2 vidas e querem continuar |
| **Demo** (Steam Next Fest) | + Caldera, 5 origens, Faísca e Enxerto, níveis de identificação, poluição com custo, Volantes, Crônica, 1 chefe | Metade dos jogadores termina a demo |
| **V1** | Sua vila + Riverfield + Caldera, Cais dos Volantes, 10 a 15 origens, relíquias com identificação, responsáveis por lugar, Sinete, 20 problemas, ritmo Ventania. Só solo | Lançamento estável e saves que migram |
| **Depois** | História principal e finais, co-op, Pardais, Vale Úmido, Rizoma, Prospera, ritmo escolhível, caminhos de subida, a vila voando, virar rei, chefe-onipotente | Votação e dados de jogo |

> **Mudou na 0.7:** a tabela antiga punha co-op na demo e na V1, 3 vilas + Laval, Lazara e o caminho para rei na V1. Isso brigava com D5, D24 e D27 e foi ajustado.

---

## 4. O mundo

### 4.1 Nomes (PT/EN)

**Canon para os nomes aprovados em D13. O resto é Proposta, todos provisórios.**

Critério: mesma grafia nas duas línguas, pronunciável, sem conflito óbvio com outros jogos e sem nenhum termo da Monte Cook Games. Os conflitos foram checados de memória, então vale uma busca antes de fechar.

| O quê | Nome | Status | Alternativas | Observação |
|---|---|---|---|---|
| Reino do céu | **Solenne** | Canon (D13) | Helion, Alteria | "Sol" + "solene" |
| O mundo | **em aberto** | P1 | Verdigris, Ulterra, Quimera, Orrery | Pangea foi recusado (D13). Verdigris é a pátina verde do cobre velho: tecnologia antiga virando natureza |
| Facção do fóssil | **Fumara** | Canon (D13) | Carbona | Ecoa fumaça e fumarola |
| Pedra radioativa | **Ardium** | Canon (D13) | Oklite, Brasium | De "arder" |
| Comerciantes do céu | **Volantes** | Canon (D13) | Ventanos | O mesmo nome em EN |
| Civilizações antigas | **os Strata** | Canon (D13) | Lamina, Sedima | Camadas, como na geologia |
| A sombra do reino | **a Umbra** | Canon (D13) | Eclipse | Termo da astronomia |
| Monumento da paz | **Gnomon** | Canon (D13) | Meridiana | Peça do relógio de sol |
| A Necromante | **Lazara** | Canon (D13) | Revena | O título se traduz; o nome não |
| Bebida que faz renascer | **Rediva** | Canon (D13) | Nectara | Do latim *rediviva*, "a que revive" |
| Povo subterrâneo | **Laval** | Mantido | — | — |
| Cidade dos Laval | **Caldera** | Usado em D8 e D27 | — | Cidade termal na cratera |
| Vila inicial / região | **Riverfield / Old Tumis** | Mantido | — | "Velha Tumis" em PT |
| Velas coletoras | **Velas-Espelho / Mirror-Sails** | *(prov.)* | — | — |
| Identidade no corpo | **Sinete / Signet** | *(prov.)* (D30) | — | Selo que prova quem você é |
| Jovens rebeldes de Solenne | **Pardais / the Sparrows** | Nome *(prov.)*; grupo é canon (D32) | — | Depois da V1 |
| Esforço extra | **Empenho / Effort** | Canon (D55) | — | — |

O conjunto forma um eixo simples: **a luz (Solenne) contra a fumaça (Fumara)**, com a Umbra que a própria luz projeta.

### 4.2 Regras do mundo

**Canon:** futuro distante (D12), Solenne levada pelos ventos (D22), passa uma vez por ano (D14), Lazara com máquina Strata sem magia (D19). **O resto é Proposta.**

**O mundo e os Strata**
- O mundo (nome em aberto) é a Terra, muito tempo no futuro. **Pelo menos três civilizações (os Strata) já subiram e caíram.** Cada uma caiu por excesso, de energia ou de controle.
- A tecnologia dos Strata **funciona e ninguém de hoje a entende**. Todo mundo usa coisas que não sabe construir.
- Restos dos Strata: os **Núcleos** que mantêm Solenne no ar, o **Coração Adormecido** dos Laval, o **Gnomon**, a máquina da **Necromante Lazara** e o **Sinete** que todos usam no pescoço.
- A exposição a relíquias, ao Ardium e a enxertos mal feitos causa **mutações**.
- **Visual:** a arquitetura dos Strata tem geometria limpa e impossível, numa escala gigante, e o jogador nunca vê uma peça inteira.

**Como Solenne flutua e por que destrói**
- As ilhas ficam no ar por **câmaras aquecidas pelo sol** e pelos **Núcleos**. Os Laval **reacenderam** os Núcleos com o seu calor no passado, mas não sabem fabricá-los.
- As **Velas-Espelho** concentram a luz e projetam no chão **a Umbra**. Onde ela demora, as plantas morrem, os painéis param e a vila esfria.
- **O segredo (escondido):** os Núcleos estão morrendo e **não podem ser consertados, só substituídos**. Quanto mais fracos ficam, mais luz pedem e mais tempo a Umbra fica parada.

**O ciclo anual (D14, D22: canon)**
- Solenne segue correntes de vento sazonais, como uma ave que migra, e chega numa *janela* do ano. A data varia um pouco.
- Um ano de jogo dura de 3 a 4 horas.
- O antigo **Pacto da Rota Justa**, gravado no Gnomon, dizia onde o reino podia parar e por quanto tempo. É um rito esquecido sobre uma física real.
- Os Núcleos fracos e a fuligem desviam a rota. **Prever os ventos** vira pesquisa da vila (Proposta).

| Modelo que foi considerado | Por que não |
|---|---|
| A. Segundo sol que dá a volta no planeta | Rígido, a rota nunca muda e a Fumara perde peso |
| **B. Migra com os ventos + resquício de rito** | **Escolhido (D22)** |
| C. Peregrinação ritual | Por que um reino arrogante seguiria um rito? |

### 4.3 Povos e facções

**Canon:** Laval são humanos (D7); Fumara é a facção do fóssil (D4, D13); Pardais (D32). **O resto é Proposta.**

**Solenne — o reino do céu**
- **Conceito:** arquipélago flutuante, isolado e arrogante, que vive de sol e de vento. Pela D36, é o caminho de quem foi para o céu: criou um terreno que aproveita sol e vento e levantou voo.
- **Sociedade:** não gosta de se relacionar com ninguém. Chama a terra de "o Raso" e quem mora nela de gente de segunda. Acredita ser o povo mais limpo do mundo e não acha que a Umbra seja culpa sua.
- **Governo:** o **Conselho do Zênite**, com dois tipos de cadeira (ver §4.4): as **Casas** e os **Curadores**.
- **Fechada (D37):** controle rígido de natalidade e entrada quase impossível. A troca com o chão passa pelo Cais dos Volantes (D21). Proposta de como se entra: §4A.2.
- **Hipocrisia:** depende em segredo do chão, de onde vêm comida fresca, metais, água pura e minério dos Laval.
- **Para o jogador:** é a origem de todos os caídos, o destino possível, a coroa possível e "as verdades daquele sistema" para descobrir.

**Fumara — a facção do fóssil (dentro de Solenne)**
- **Conceito:** engenheiros e nobres que querem queimar carvão, petróleo e gás para manter o reino no ar.
- **A lógica que seduz:** "Ar quente sobe. Queimando, flutuamos sem depender do sol e sem ficar parados sobre ninguém." Eles se vendem como a solução **para a própria Umbra**. **E têm razão num ponto:** os Núcleos estão mesmo morrendo.
- **O que escondem:** precisam minerar a terra e trocar carvão com os Laval. A fuligem cobre as Velas-Espelho e reduz a energia solar, o que aumenta a dependência do fogo (uma espiral). O calor cria tempestades acima das nuvens.
- **Se vencer:** as ilhas, mais pesadas e sem sol, **caem**, a sociedade lá de cima morre e a terra é envenenada (ideia original do Giovanni). O jogo continua no mundo que sobrou.
- **Como age:** célula conspiratória com patronos. Arma e abastece mercenários (combustível, comida, Faíscas) para sabotarem vilas e abrirem poços.
- **Para o jogador:** é o caminho de "trazer a escuridão" (D4). A fumaça dela **é poluição na grade ecológica**.

**Os Pardais (D32, depois da V1)**
- Jovens de Solenne que percebem a falta de harmonia entre o que o reino diz e o que ele faz e aplica.
- Proposta: são serventes e riggers (quem cuida das cordas e velas) que pixam os espelhos e dizem "o sol não tem dono". A líder secreta é **Kesta** (§6).

**Povo da Terra — Riverfield e Old Tumis**
- **Caminho (D36):** é o povo que ficou na superfície. Mais honesto, prefere ficar onde está e vive de forma modesta, mas com brilho nos olhos.
- **Conceito (do mini documento):** gente humilde, que aceita ajuda e vive simples.
- **Aberta (Proposta, a partir de D36 e D37):** é o único dos três caminhos sem controle de natalidade e sem processo de entrada. Entra quem chega e ajuda; a assembleia vota depois de uma estação (§4A.4). Nem por isso é um sonho (D39). Pequenos computadores gerenciam a energia do rio e dos moinhos.
- **Riverfield:** vila sem nada de especial, mas estratégica. Gera muita energia e é o principal porto da região baixa de Old Tumis. Por isso a Umbra passa por lá, e por isso a Fumara cobiça o subsolo dela. É onde acontecem os negócios (D8).
- **Inspiração real:** Feldheim (Alemanha), com rede própria, eólica, solar e biogás; e Samsø (Dinamarca), onde os agricultores viraram donos das turbinas. O valor deles é **energia comunitária**.
- **Culturas regionais** do mesmo povo, para depois da V1: Deserto, Costa e Floresta/Vale Úmido (§11).
- **Para o jogador:** o primeiro chão, a fonte de vizinhos, saberes e refugiados.

**Laval — o povo do subsolo (humanos, D7)**
- **Conceito:** cidade de vapor, geotermia e lava (Caldera). São muito trabalhadores e têm tecnologia forte.
- **Caminho (D36):** desceram para dentro da Terra atrás da energia termal, para decidir a própria evolução e tecnologia.
- **Fechada (D37):** controle rígido de natalidade e entrada muito difícil. Não aceitam quem não tem a evolução e o ensinamento deles. A troca com quem é de fora continua possível na entrada da cratera (Proposta: a Boca, §4A.3).
- **A encruzilhada:** estão a um passo de queimar o carbono das camadas profundas e de usar o **Ardium**.
- **O Coração Adormecido:** inspirado no reator nuclear natural de Oklo (Gabão). Ali, há uns 2 bilhões de anos, a água subterrânea entrava no minério de urânio, a fissão começava, a água fervia, a reação parava e a água voltava, num ciclo que pulsava sozinho. Os Laval acharam algo assim e não entendem como funciona. É bom e ruim ao mesmo tempo.
- **Inspiração real:** Larderello (Itália), onde o vapor da terra acendeu as primeiras lâmpadas geotérmicas da história, em 1904.
- **História:** reacenderam os Núcleos de Solenne e foram apagados da memória do céu e excluídos do Pacto. Daí vem o ressentimento. **Do GDD:** construíram robôs para atacar o céu, e mercenários os desviaram, de modo que os robôs atacam todos.
- **Para o jogador:** a grande escolha de energia do mundo: geotermia limpa, carvão ou Ardium.

**Volantes — os comerciantes**
- **Conceito:** aeronautas mercadores entre o céu e o chão. Uma guilda de contratos, neutra por interesse.
- **Por que existem:** o reino depende de baixo e não admite. Lá em cima, os Volantes são malvistos e indispensáveis.
- **Para o jogador:** são um caminho de subida, de comércio e de espionagem, além de uma origem. São os únicos que falam com todos, e a Fumara os infiltra. Talvez a paz venha deles, e não dos governantes.

**Inimigos (alinhados ao GDD)**
| Inimigo | O que é |
|---|---|
| Robôs Laval desviados | Ameaça para todos |
| Mercenários | Trabalham para a Fumara em troca de combustível, armas e Faíscas (não há dinheiro, D35) |
| Monstros | Fauna mutada pela poluição e pelo Ardium. A poluição dá origem aos monstros |
| Guardas territoriais | Bloqueiam a passagem até você ter influência |

### 4.4 Comunidades e formas de governo: quem decide sobre a energia?

**Proposta**, com a versão definida pela D27 (canon) e pela D32 (canon).

Cada comunidade é uma resposta diferente à pergunta "quem decide sobre a energia?".

| Comunidade | Como se governa | Ponto fraco | Versão |
|---|---|---|---|
| **Solenne** | Conselho do Zênite com dois tipos de cadeira. **As Casas** herdam a cadeira de pai para filho e decidem a rota. **Os Curadores** são os "CEOs da ideia": cada um se diz dono de uma ideia que mantém o reino (as Velas, a água, o ar puro) | Quem faz o reino voar não tem voz. Daí nascem os Pardais | V1 só o Cais (D21). Pardais depois (D32) |
| **Riverfield** | Assembleia do rio: cada família tem cota dos moinhos e um voto. A moderadora troca a cada ano | Lenta. Quem tem mais cotas pode tomar as dos outros em troca de favores, na hora do aperto | **V1** (D27) |
| **Caldera** (Laval) | **O Turno:** mestres de oficina eleitos pela produção (quem entrega mais, manda mais) | Empurra a cidade para o carvão e o Ardium, que "rendem mais" | **V1** (D27) |
| **Sua vila** | Assembleia, Conselho ou Coroa (você escolhe, §9.4) | Depende da escolha | **V1** |
| **Vale Úmido** | Conselho das raízes: quem plantou uma árvore que viveu 10 anos ganha assento | Muito estável e muito fechado | **Depois** (D27) |
| **Rizoma** | Comuna anarquista solarpunk numa ruína tomada por figueiras. Sem líder, tarefas em rodízio | Difícil de defender. Decide tarde | **Depois** (D27) |
| **Prospera** | Cooperativa de Riverfield que virou empresa: dono, turno trocado por ração e energia (no lugar da partilha), patente dos computadores, acordo fechado com os Volantes | Produz energia demais, quer "expandir as trocas" e é a porta da Fumara | **Depois** (D27) |

> **Nota:** as ideias de 09/12 sugeriam Prospera "na V1 só como ameaça" e o Vale Úmido "V1 opcional". A D27 pôs os dois para depois. Se o Giovanni quiser, Prospera ainda pode aparecer na V1 só como boato em Riverfield (Proposta).

**Três eixos de mentalidade de cada comunidade** (Proposta, usados na fase Mundo, §8.3):
| Eixo | De um lado | Do outro |
|---|---|---|
| Poder | Centralizada | Distribuída |
| Natureza | Extrai | Regenera |
| Contato | Fechada | Aberta |

### 4.5 Arquitetura solarpunk de cada lugar (Proposta, para a arte)
| Lugar | Como é | Versão |
|---|---|---|
| **Solenne** | Ilhas como cones de pedra clara, com raízes aéreas penduradas. Pomares em cúpulas de vidro, cercas-vivas em forma de brasão, cascatas que voltam por bomba. **De fora e de baixo: ouro e espelho. Por dentro: verde de estufa, sem insetos** (D28) | V1 (Cais) |
| **Cais dos Volantes** | O verde some: andaimes, roldanas, musgo. Depois da V1, os grafites dos Pardais | V1 |
| **Riverfield** | Casas de taipa com **telhados vivos** de capim e horta, moinhos de pás de tecido, aquedutos de bambu, porto de barcaças amarradas. Depois de uma Umbra, os telhados ficam marrons em faixas | V1 |
| **Caldera** | Anéis escavados na cratera, canos de cobre, estufas a vapor com samambaias gigantes e fungos que brilham, cascatas de névoa. Quanto mais fundo, mais metal | V1 |
| **Sua vila** | Cada povo ensina uma peça (telhado vivo, estufa a vapor, palafita, torre de vento). A poluição tira o verde dos telhados primeiro | V1 |
| **Vale Úmido** | Palafitas presas às árvores antigas, pontes de corda, biodigestores que parecem cabaças gigantes, lanternas de fungo. Uma arquitetura que cresce | Depois |
| **Rizoma** | Ruína Strata rachada por figueiras, ninhos de madeira, torres de vento remendadas, painéis velhos em forma de flor | Depois |
| **Prospera** | Solarpunk "de catálogo": fileiras iguais de painéis, telhados verdes padronizados, um logo nas torres. Nos fundos, baterias, um rio quente e fuligem | Depois |

### 4.6 Linha do tempo (Proposta)
| Quando | Evento | O jogador… |
|---|---|---|
| Éons antes | As eras dos Strata sobem e caem | descobre por fragmentos |
| A última era (D34) | **A Trama** *(prov., EN: The Weave)*: a humanidade se descentraliza (cooperativas, ajuda mútua, cuidado com o ambiente contra a poluição). Guerras na transição; tecnologia feita para melhorar, mas com efeitos ruins. Quase todos morrem. O nome do mundo é votado por todos pela rede | descobre por ruínas, arquivos e pelos Volantes |
| Logo depois | Sobram vilarejos que sobrevivem usando a tecnologia da Trama junto da natureza: são os povos da terra de hoje. Pela D36, as sociedades evoluíram por três caminhos: uma subiu ao céu (Solenne), outra desceu para dentro da Terra (Laval) e a da superfície ficou | descobre |
| Muito antes | Os Laval reacendem os Núcleos e nasce Solenne. O Pacto da Rota Justa é gravado no Gnomon | descobre |
| Séculos | Os Laval são apagados da história do céu e o Pacto é esquecido | descobre |
| Décadas | Os Núcleos enfraquecem, a rota desvia e a Umbra demora mais | não sabe (revelado tarde) |
| Anos | Os Laval acham o Coração e o Ardium. Os robôs são desviados | descobre |
| Meses | A Fumara junta combustível em segredo, trocando com Caldera | descobre (pela origem 1) |
| Ano 1 | O primeiro caído, um guarda das Velas-Espelho, é empurrado e cai perto de Riverfield. Quem empurrou é sorteado (D25) | sabe que foi empurrado, não por quem |
| Verdade final | Os Núcleos só podem ser substituídos | não sabe (é o grande mistério) |


**Proposta de encaixe da D34 (09/12):**
- A Trama é **a mais recente das eras dos Strata**. Ela é a ponte entre o nosso mundo e o jogo.
- **Isso dá ao tema um espelho.** A Trama tentou a descentralização e quase morreu na transição. Solenne nasceu dessa mesma cultura, mas, de tão fechada e cuidada, voltou a concentrar poder (D37, D39). A sua vila é a nova chance de fazer a ideia dar certo, sem repetir os erros.
- **O nome do mundo:** dentro da história, foi votado por todos na rede da Trama. Fora do jogo, fazemos o mesmo: **a comunidade vota o nome no Instagram** (liga com P1 e P6).
- **Em aberto:** a Trama é uma das três eras Strata ou uma quarta, mais nova? Recomendo que seja a última das três.

### 4.7 Solenne: o visual (D28 canon; detalhes Proposta)
- **Canon (D28):** verde de estufa por dentro, ouro e espelho por fora. Uma imagem gerada por IA vai ajudar a pensar o visual.
- **Para não parecer com Solarpunk (2025):** mostrar Solenne quase sempre **de baixo e como ameaça** (ouro frio e espelho, quase nenhum verde). O verde de estufa só aparece para quem sobe.
- **Prompt para a imagem (Nano Banana):**
  > Floating sky city carried by winds like a migrating bird, solarpunk. Outside: gold and mirror panels, elegant towers, huge solar sails catching sunlight. Inside: lush greenhouse gardens, glass domes, green terraces. Below it, a wide shadow falling on dry farmland. Beautiful but cold and elitist. Painterly concept art, warm sunset light, wide shot.
- Depois de gerar, o resultado passa para pixel art no PixelLab, como no guia visual.

---

## 4A. Os três caminhos por dentro (Proposta, a partir de D35–D39)

**Canon:** D34 a D40 (§1). **Tudo o que está nesta seção é Proposta**, salvo quando cita uma decisão. Nomes novos são *(prov.)*.

**A ideia em uma frase (D36):** depois da Trama (D34), a humanidade seguiu três caminhos: o **céu** (Solenne), o **dentro da Terra** (Laval, Caldera) e a **superfície** (Riverfield e as vilas). Nenhum deles é um sonho (D39). Ninguém usa dinheiro (D35).

### 4A.1 Os três caminhos lado a lado

| | **Solenne** (céu) | **Caldera / Laval** (dentro da Terra) | **Superfície** (Riverfield e vilas) |
|---|---|---|---|
| **Energia** | Sol e vento: Velas-Espelho e Núcleos dos Strata. Não polui, mas faz a Umbra | Vapor e calor da terra (geotermia). O Coração Adormecido. A tentação do carvão e do Ardium | Rio, moinhos, um pouco de sol, energia cinética (§11.3). Pouca, mas de todos |
| **Como decidem** (o ideal) | "Todos iguais sob o sol": cada ilha cuida de si e todos cuidam do reino | "Quem trabalha decide": todos têm voz no Turno | Assembleia: cada família tem um voto |
| **Quem manda** (na prática, D39) | O Conselho do Zênite. As Casas herdam a cadeira, os Curadores se dizem donos das ideias. Quem faz o reino voar não tem voz | Os mestres do Turno, eleitos pela produção. Quem entrega mais manda mais, e alguns maquiam a entrega para não largar o cargo | Quem tem mais cotas dos moinhos pesa mais. A moderadora devia trocar todo ano, mas ninguém quer o cargo, e ele fica com quem tem tempo e favores |
| **Trabalho e trabalhadores** | Riggers, serventes, cuidadores de estufa e das Velas. Quase todos nascidos lá. O ofício é escolhido cedo, pela ilha | Turnos de oficina, forja, canos, mineração de vapor, engenharia do Coração. O trabalho é a identidade: "você é o que entrega" | Agricultores, barqueiros, moleiros, operadores dos pequenos computadores. Cada um faz um pouco de tudo. Refugiados chegam e ajudam |
| **Troca: oferecem** (D35) | Sementes de estufa, vidro e espelho, remédios, saber de voo (raríssimo) | Metal, ferramentas, peças de cobre, conserto de máquinas. Carvão às escondidas | Comida fresca, fibra, água limpa, energia do rio, mão de obra, abrigo |
| **Troca: querem** | Comida fresca, metal, água pura, minério Laval. Tudo pelo Cais dos Volantes (D21), sem descer | Comida, madeira, fibra, ar fresco (filtros), e acima de tudo **reconhecimento** do céu | Ferramentas, remédios, peças, relíquias identificadas, proteção contra a Umbra |
| **Natalidade** (D37) | Cota fixa por ilha. Um filho só nasce quando abre uma vaga: alguém morreu, saiu ou caiu | Licença de filho dada pelo Turno. Quem entrega mais ganha licença primeiro | Sem controle. Famílias grandes, muitas crianças |
| **Quem pode entrar** (D37) | Quase ninguém. Só por convite, com padrinho e com vaga na cota (§4A.2) | Muito difícil. Anos de aprendizado, padrinho e licença (§4A.3) | Quem chega e ajuda. Depois de uma estação, a assembleia vota se a pessoa fica (§4A.4) |
| **O que acham dos outros** | O chão é "o Raso", gente de segunda. Os Laval são mão de obra esquecida. Os Volantes, malvistos e indispensáveis | Solenne é ingrata: "roubaram o nosso fogo". A superfície é gente "de mão mole", mas boa de comida | Solenne é a sombra no céu. Os Laval são desconfiados, mas trabalham sério. Os dois são "os fechados" |
| **Relíquias** (D40) | Guardadas em arquivo. Só os Curadores usam. Os Núcleos são quase sagrados. Enxertos de beleza viram sinal de posição | Estudam, desmontam e copiam. Têm o Coração e o Ardium. São quem mais tem Marcas | Usam o que acham, sem entender. Trocam com exploradores. Mais acidentes, mais criatividade |
| **Virtude** | Limpa, bonita, organizada, sabe cuidar de tudo o que tem | Trabalhadora, técnica, solidária dentro do turno | Honesta, acolhedora, modesta, "com brilho nos olhos" (D36) |
| **Defeito** | Arrogante. Tira a luz de baixo. Poder herdado | Mede gente pela produção. Corre para o fóssil e o Ardium | Lenta, frágil, depende dos outros para ferramentas. Fácil de enganar (Fumara, Prospera) |

### 4A.2 Solenne por dentro

**Um dia comum (uma rigger do Cais):**
1. Sobe às Velas antes do sol e limpa a fuligem que vem de baixo.
2. Ajusta as cordas com os navegadores, conforme o vento.
3. Come na estufa comum. As Casas comem antes, em outra sala.
4. À tarde, conserta o que o vento quebrou. Não pode passar do Anel de cima.
5. À noite, na **Hora do Zênite** *(prov.)*, todos ouvem o Conselho anunciar a rota. Ninguém pergunta nada.

**Como alguém de fora entra (D37):**
| Etapa | O que é | Quanto demora |
|---|---|---|
| **1. Ser notado** | Trazer algo que Solenne não tem: uma relíquia rara, um saber, uma semente perdida | — |
| **2. Padrinho** | Uma Casa ou um Curador assina por você. Se você errar, ele perde prestígio, então ele cobra caro em favores | Uma conversa, mas difícil de conseguir |
| **3. Quarentena no Cais** | Você fica longe das estufas. Provas: corpo **sem Marcas**, sem fuligem e sem Ardium; respirar o ar alto sem desmaiar; saber as regras das Velas | 1 estação |
| **4. Aprendizado** | Servir na casa do padrinho, sem voz. É aqui que se aprende "o ensinamento" de Solenne (D37) | 1 ano de jogo |
| **5. Vaga na cota** | Só se entra se houver vaga na cota de natalidade da ilha. **Você ocupa a vaga de um filho** | Pode esperar anos |

**Quem é recusado:** volta pelo Cais com um sinal de "recusado" no Sinete (§10.3). Pode tentar de novo depois de um ano, com outro padrinho. Muitos não voltam para baixo e ficam no Cais como trabalhadores sem direitos.

**O que pode acontecer com o jogador lá dentro (a maior parte é depois da V1; na V1 só o Cais, D21):**
| Tipo | Exemplo | Liga com (§13) |
|---|---|---|
| Missão | Levar sementes do chão escondidas numa carga, para uma Curadora que finge não precisar delas | #12, #26 |
| Dilema | Para você entrar, uma família perde a vaga de um filho. A família descobre quem você é | #30 Choque cultural |
| Conflito | Um Curador oferece cargo se você "não falar da Umbra lá embaixo" | #15 "CEO da ideia", #18 Cooptação |
| Problema social | Uma relíquia que "vê tudo" é instalada nas estufas | #27 Vigilância |
| Problema social | O Conselho espalha que a sua vila é perigosa | #32 Propaganda |
| Problema social | Um herdeiro de 19 anos recebe a cadeira da rota | #3 Herança de cargos |

**Nas bordas (quem foi recusado ou expulso):**
- **Os de Cais** *(prov.)*: recusados e filhos nascidos fora da cota que vivem nos andaimes. Trabalho pesado, sem voto. São a semente dos Pardais (D32).
- **Nascidos sem vaga** *(prov.)*: quando nasce um filho além da cota, a família precisa mandar alguém para baixo. É mais um motivo para alguém sair do céu e pode virar uma origem (D3, §7.2).
- **Exilados** chegam ao chão como caídos, e os Volantes sabem quem são.

**Conflito interno de poder (D39), exemplo:** o **Curador do Ar** *(prov.)* decide quem ganha as vagas da cota. Há 30 anos ele dá as vagas às famílias que votam com ele no Conselho. Uma Casa descobre e ameaça contar. Na semana seguinte, o herdeiro dessa Casa "cai" do Anel durante uma tempestade. Ninguém investiga. O jogador pode achar a prova no Cais, e decidir para quem entregá-la.

### 4A.3 Caldera por dentro

**Um dia comum (uma forjadora do terceiro anel):**
1. Acorda com o apito do vapor. Não há sol lá dentro: o dia é marcado pelo vapor.
2. Faz um turno de 6 h na forja.
3. No fim do turno, a entrega é marcada na **Parede do Turno** *(prov.)*, com placas de cobre. Todos veem quem entregou mais.
4. Come na estufa a vapor comum, com samambaias e fungos que brilham.
5. À noite, banho na fonte quente. Quem entregou mais fica com o lugar melhor.

**Como alguém de fora entra (D37):**
| Etapa | O que é | Quanto demora |
|---|---|---|
| **1. A Boca** *(prov.)* | A entrada da cratera. As trocas com quem é de fora acontecem só ali | — |
| **2. Prova do Calor** | Fazer o pior serviço da borda: limpar canos, carregar escória. Aguentar a câmara de vapor. Quem não aguenta pode pedir um **Enxerto do Calor** Laval, com risco de Marca. É a "evolução" que eles exigem (D36, D37) | 1 estação |
| **3. Padrinho** | Um mestre de oficina aceita você como aprendiz. Ele responde pelos seus erros | Depende da Confiança |
| **4. Aprendizado** | Aprender um ofício Laval. No fim, um exame: fazer sozinho uma peça que funciona | 2 anos de jogo |
| **5. Licença** | O Turno só aceita gente nova se houver licença sobrando. **Você usa uma licença de filho** de alguém | Pode esperar anos |

**Quem é recusado:** recebe a **ficha de borda** *(prov.)*. Pode trabalhar na Boca e trocar com a cidade, mas não pode morar lá dentro nem ter filhos lá. Pode tentar de novo depois de um ano, com outro mestre.

**O que pode acontecer com o jogador lá dentro:**
| Tipo | Exemplo | Liga com (§13) |
|---|---|---|
| Missão | Ajudar Ivo a achar a chave dos robôs desviados | — |
| Missão | Descobrir para onde vai o carvão que some da Parede do Turno (Halden) | #6 Greenwashing, #11 Corrupção |
| Dilema | Iska quer acordar o Coração. Ajudar dá energia limpa ou uma Marca para a cidade inteira | #28 Ardium barato |
| Conflito | Os aprendizes param porque nunca chegam a mestre | #4 Greve |
| Problema social | Uma máquina Strata faz o serviço de cinco forjadores. O que eles entregam agora? | #16 Automação |
| Problema social | O único que sabia consertar a bomba de vapor morreu sem ensinar | #17 Saber perdido |
| Problema social | Só uma oficina sabe fazer cobre fino e exige o que quer por ele | #2 Monopólio |

**Nas bordas (quem foi recusado ou expulso):**
- **A Borda** *(prov.)*: aldeias em volta da cratera. Os Laval chamam de "a Escória". Vive do calor que escapa e dos restos de metal.
- Lá vaza Ardium. Muita gente tem Marcas.
- É uma fonte de moradores para a sua vila, e de mercenários para a Fumara.
- Quem é expulso de Caldera perde o direito à licença de filho e quase sempre vai para a Borda.

**Conflito interno de poder (D39), exemplo:** Halden é mestre do Turno há anos porque é quem "entrega mais". Parte da entrega é carvão que ele troca com a Fumara por peças, e quem conta as placas da Parede é o sobrinho dele. Uma mestra rival tenta contar a verdade na reunião do Turno. Dois dias depois, um cano de vapor "estoura" na oficina dela. O jogador pode provar a fraude, ficar calado em troca de uma licença para entrar, ou usar o segredo para negociar com Halden.

**Missão secundária "Uma Placa a Mais" (prov., D58):** o controle de natalidade de Caldera vira uma missão na C2. Design completo em `missoes-secundarias.md` (M01).

### 4A.4 A superfície por dentro

**Um dia comum (um moleiro de Riverfield):**
1. Acorda cedo e cuida da horta do telhado.
2. Conserta as pás de tecido do moinho.
3. Troca farinha por peixe e pano no porto.
4. Uma vez por semana, vai à assembleia do rio.
5. À noite, festa na beira do rio. Quando a Umbra passa, a festa vira o **Baile da Umbra** (§11.3).

**Como alguém de fora entra:**
- A superfície é **o único caminho aberto** (D36). Não há cota nem licença.
- Aberto não quer dizer sem regra:

| Etapa | O que é |
|---|---|
| Chegar e ajudar | Trabalhar sem pedir nada |
| Uma estação | A assembleia vê como você se comporta |
| Votação | A assembleia vota se você fica |
| Cota | Para ter cota dos moinhos, alguém precisa responder por você |

- Caídos são malvistos (Nina). É aqui que a D30 acontece do jeito mais natural: o novo caído chega como qualquer um.

**O que pode acontecer com o jogador:**
| Tipo | Exemplo | Liga com (§13) |
|---|---|---|
| Missão | Defender o rio de um ataque da Fumara durante a Umbra | #14, #9 |
| Missão | Ajudar Edda a contar votos numa assembleia dividida | #10 Burocracia |
| Dilema | Tobias quer abrir um "poço de estudo" com peças da Fumara | #6 Greenwashing |
| Problema social | O rio dividido com a sua vila é usado demais | #8 Tragédia dos comuns |
| Problema social | Uma onda de refugiados chega de uma vez | #9 Migração pela Umbra |
| Problema social | Volantes com muita carga trocam pelas melhores casas do bairro que você regenerou | #5 Gentrificação verde |
| Problema social | Uma família junta lotes na seca e passa a decidir a água | #24 Especulação de terra |

**Fora das vilas:**
- **Bandos:** refugiados que ninguém acolheu (#9) e expulsos da assembleia.
- **Vilarejos sem nome:** três ou quatro famílias numa ruína. Podem virar moradores, aliados ou alvo.
- **Exploradores** (§4A.7), que passam com relíquias e histórias.
- **Ruínas dos Strata**, robôs desviados e ninhos de mutados.

**Conflito interno de poder (D39), exemplo:** numa seca, a família Dorne *(prov.)* empresta água das suas cisternas em troca de cotas dos moinhos. No fim da seca, tem metade das cotas e decide quem será a próxima moderadora. Edda continua no cargo porque a família Dorne gosta dela: ela não incomoda. Ninguém matou ninguém, mas a assembleia virou de uma família só. O jogador pode ajudar a devolver as cotas, propor um limite, ou fazer acordo com os Dorne.

### 4A.5 A vida sem dinheiro (D35)

**Regra de base (Proposta):** não existe moeda. Nenhum item vale para tudo. Cada lugar dá valor a coisas diferentes: o que é raro lá vale mais.

| Forma de troca | Como funciona no jogo | Exemplo | Parecido em outros jogos |
|---|---|---|---|
| **Troca direta** | Uma tela com uma **balança** *(prov.)*: cada lado põe coisas até a balança equilibrar. O peso de cada coisa muda por lugar | Caldera dá muito metal por comida fresca. Solenne dá pouco por metal, porque já tem | Valor que muda por região, como em Kenshi e Mount & Blade, mas sem moeda |
| **Favor** | Alguém fica "devendo uma". O favor fica anotado e pode ser cobrado depois: um morador emprestado, ajuda num ataque, uma porta aberta | Você salva o barco de Nina. Depois, ela atravessa uma carga sua de graça | Os favores de Crusader Kings |
| **Acordo** | O Livro de Acordos (§8.2) vale também entre vilas: "dou X por estação e você me dá Y". Quebrar custa Confiança com todos que souberem | "Dez cestos de peixe por estação, e a forja de Caldera fica aberta para nós" | Acordos por turnos de Civilization |
| **Crédito de confiança** | A Confiança (0 a 100) com cada povo funciona como crédito: com Confiança alta, você leva agora e devolve depois. Não dá para passar para outra pessoa | Riverfield te empresta sementes antes da colheita | Reputação com facções, como em Kenshi |
| **Trabalho trocado** | Emprestar moradores, ou você mesmo, para trabalhar em outro lugar por um tempo | "Uma semana na forja por uma ferramenta de cobre" | O **mutirão** da vida real, em que todos ajudam na obra de um e depois na de outro |
| **Saber trocado** | Ensinar uma técnica ou identificar uma relíquia (nível 3, §7.5) | Ensinar a fazer telhado vivo em troca de ensinar a fazer estufa a vapor | — |

**Os problemas "capitalismo" sem moeda.** O problema nunca foi a moeda. É o **acúmulo**: alguém junta o que todos precisam e passa a mandar.
| Problema (§13) | Sem moeda, fica assim |
|---|---|
| #2 Monopólio | **Monopólio de troca:** quem controla a única forja exige o que quiser por cada peça, e escolhe com quem troca |
| #23 Dívida com os Volantes | **Dívida de favores:** os Volantes dão peças agora e, a cada estação, pedem mais. Não devolver fecha a rota |
| #24 Especulação de terra | Juntar lotes em troca de favores, na hora do aperto, e deixá-los vazios para ter mais cotas e mais voto |
| #26 Cartel dos Volantes | **Cartel de rotas:** os Volantes combinam quanto pedem por carga. Sem rota própria, você sempre troca perdendo |
| #5 Gentrificação verde | Quem chega com muita carga troca pelas melhores casas, e os antigos moradores saem |
| #25 Mercado negro | Troca do que é proibido: Ardium, Faíscas, e até **licenças de filho** de Caldera e **vagas na cota** de Solenne |
| (novo, Proposta) | **A coisa que vira moeda:** um item começa a valer para tudo (Faíscas, sementes de estufa). Quem tem muito dele manda. Pode entrar como variação do #7 Dependência de um recurso |

### 4A.6 O jogador como trabalhador (D38)

**A regra (D38):** as opções ficam sempre abertas. Nenhuma porta fecha para sempre: toda recusa tem volta, mas custa tempo (D30). E quando o caído morre, o próximo é outra pessoa, sem a fama do anterior.

| Caminho | Como | Ganha | Perde | V1? |
|---|---|---|---|---|
| **Construir a própria vida** | Fundar a sua vila onde quiser (D1, D8) | Liberdade e o centro do jogo | Começa sem nada | Sim |
| **Ser só um trabalhador** | Viver numa vila sem liderar: cuidar de um lugar (§9.2) e deixar outro decidir | Calma, relações, aprender um ofício | Voz nas grandes decisões | Sim |
| **Entrar em Riverfield** | Chegar, ajudar e passar pela votação (§4A.4) | Vizinhos, saberes e o porto | Fica preso às regras da assembleia | Sim |
| **Entrar em Caldera** | O processo longo (§4A.3) | Ofício Laval, ferramentas, o Coração | Anos de tempo e talvez uma Marca | Proposta: começa na V1, termina depois |
| **Entrar em Solenne** | O processo quase impossível (§4A.2), ou subir pelos caminhos da §5.5 | As verdades do reino (D4) | Ocupa a vaga de um filho. Vira "um deles" | Depois (na V1, só o Cais) |
| **Explorar** | Viver de ruína em ruína, como os exploradores (§4A.7) | Relíquias, Achados, histórias | Marcas no corpo, sem casa fixa | Sim |
| **Aliar-se** | Com os Volantes, com Caldera, com a Fumara, depois com os Pardais | Acesso, proteção, troca melhor | A confiança dos inimigos do aliado | Parte |
| **Não se aliar** | Ficar neutro, trocar com todos | Ninguém te odeia de vez | Ninguém te defende de vez | Sim |
| **Mudar de caminho** | Largar um caminho e pegar outro, a qualquer hora | O mundo continua aberto | O tempo e parte da Confiança | Sim |

### 4A.7 Exploradores e relíquias (D40)

**Quem são os exploradores (Proposta):** uma guilda solta, os **Garimpeiros** *(prov., EN: Delvers)*. Não são os Volantes, mas dependem deles para levar e trazer cargas. Vêm dos três caminhos: recusados de Solenne e de Caldera, gente da superfície com brilho nos olhos e caídos que nunca fundaram vila. Têm mais Marcas que qualquer um. Contam histórias exageradas, e às vezes elas são verdade.
- **Na V1:** aparecem em Riverfield e nas ruínas. Trocam relíquias e boatos por comida, podem virar moradores. O ofício Andarilho (§7.1) combina com eles.
- **Por que ninguém foi ao máximo (D40):** cada relíquia deixa um resto **no corpo** (vira Marca) e **no ambiente** (vira mancha de poluição na grade). Quem usa muito vira outra coisa. Isso liga com a Carga e a Instabilidade (§7.5).

**Dez relíquias malucas (Proposta):** só o *conceito* de itens de uso único vem da inspiração (D11, D40). Nomes, efeitos e textos são nossos.
| # | Nome PT / EN *(prov.)* | Tipo | O que faz | Efeito colateral ou corrupção |
|---|---|---|---|---|
| 1 | **Semente de Cauda / Tail Seed** | Enxerto | Faz crescer uma cauda que segura coisas e ajuda a escalar | **O caso do rabo de macaco:** um Garimpeiro queria um rabo de macaco e usou a semente errada. Veio um rabo de lagarto: solta quando ele se assusta e nasce de novo. Cada rabo solto vira um bichinho que foge e come a horta |
| 2 | **Pedra Calma / Still Stone** | Faísca | Para tudo em volta por 3 segundos. Só você se mexe | A área fica "atrasada": as plantas param de crescer por uma estação |
| 3 | **Luva de Ímã / Magnet Glove** | Engenho | Puxa metal de longe: ferramentas, armas, sucata | O corpo fica magnético. Ferramentas grudam em você e os pequenos computadores de Riverfield erram quando você chega perto. Piora a cada uso |
| 4 | **Olho de Vidro / Glass Eye** | Enxerto | Vê no escuro e através de paredes finas. Ótimo na Umbra | De dia, você deixa de ver cores. Com o tempo, vira Marca, e os moradores estranham o seu olhar |
| 5 | **Caixa de Chuva / Rain Box** | Faísca | Faz chover numa área por um dia. Salva uma colheita na seca (#13) | A chuva é um pouco ácida. E a vila vizinha fica sem chuva na estação seguinte: você roubou a chuva dela |
| 6 | **Broto Rápido / Quick Sprout** | Faísca | Faz uma árvore crescer adulta em segundos | Suga o solo em volta. Os tiles ao redor ficam mortos por uma estação. Às vezes a árvore anda |
| 7 | **Voz de Eco / Echo Voice** | Enxerto | Você entende e fala qualquer língua, e conversar fica mais fácil (baixa o Grau) | Às vezes a sua voz repete, sem querer, coisas que outras pessoas disseram baixinho. Segredos vazam e a Confiança cai |
| 8 | **Concha de Ar / Air Shell** | Engenho | Uma bolha de ar limpo: respirar na fumaça e debaixo d'água | O ar limpo é tirado do lugar. Fora da bolha, a poluição fica mais densa. A Fumara quer uma de qualquer jeito |
| 9 | **Asa de Folha / Leaf Wing** | Engenho | Planar longe, saltando de qualquer altura | Cada voo tira um pouco do seu peso. Com muito uso, você fica leve demais e o vento te leva. É preciso carregar pedras na mochila |
| 10 | **Relógio ao Contrário / Backward Clock** | Curio | Ninguém sabe. Os ponteiros mostram onde você estava há uma hora | Quem dorme perto sonha com a Trama (pistas da história, D34). E ele atrai os robôs Laval desviados |

**Três aventuras de Garimpeiro (para boatos e Reviravoltas, Proposta):**
- "O Garimpeiro do rabo de lagarto" quer a semente certa e oferece em troca um mapa de ruína. Os bichinhos de rabo já estão na horta de Riverfield.
- Uma Garimpeira usou a Asa de Folha demais e está presa no alto de uma torre Strata, leve como papel.
- Dois Garimpeiros brigam por uma Caixa de Chuva. Um quer salvar a própria vila, o outro quer trocá-la com Solenne.

**Quem trata as relíquias como (resumo):** Solenne guarda e controla, Caldera estuda e copia, a superfície usa sem entender, e os Garimpeiros arriscam por todos.

---

## 5. História principal

### 5.1 O que já está decidido (Canon: D23, D24, D25)
| Ponto | Decisão |
|---|---|
| Existe uma história principal? | **Sim** (D23) |
| Como pode terminar | Acabando com o poder de cima (**Solenne**), acabando com os poderes de baixo (**Fumara e Ardium**) ou achando **um jeito de conviver** (D23) |
| Qual o sentido | Deixar o mundo como o solarpunk deveria ser. E isso também pode gerar problemas (D23) |
| Os finais | **Detalhar depois** (D23) |
| Na V1 | **Sem final.** A história entra nas atualizações (D24) |
| Quem empurrou o primeiro guarda | Sorteado entre Ismera, Severin e Kesta (D25) |
| A história é "da vila, com 3 atos"? | **Não.** O Giovanni recusou essa forma (resposta a H1). Ver 5.3 |

### 5.2 Os dois poderes (Proposta, a partir de D23)
| | Poder de cima | Poderes de baixo |
|---|---|---|
| **Quem** | Solenne: o Conselho do Zênite, as Casas e os Curadores | A Fumara (fóssil) e o Ardium (radioativo, ligado aos Laval) |
| **O que faz de errado** | Tira a luz de quem está embaixo (Umbra) e concentra poder | Envenena o ar e a terra e gera mutações |
| **O que diz de si** | "Somos o povo mais limpo do mundo" | "Somos a solução para a Umbra" |
| **Meia verdade** | Não polui mesmo | Os Núcleos estão mesmo morrendo |
| **Se cair** | A luz volta ao chão, mas quem lá em cima depende dos Núcleos? | A poluição para, mas de onde vem a energia? |

**O objetivo solarpunk:** um mundo onde a energia é limpa **e** justa. Nenhum dos dois poderes oferece isso. O jogador pode tentar derrubar um, os dois ou fazer os dois conviverem de outro jeito.

**Uma verdade possível (Proposta):** os Núcleos só podem ser substituídos, e o Conselho sabe disso. Há duas substituições possíveis: o Coração Adormecido dos Laval, ou uma **rede de comunidades** que geram luz juntas.

### 5.3 Esqueleto possível em 3 atos (Proposta, não é decisão)
> O Giovanni disse **não** a "a história é da vila, com 3 atos". Ele aprovou só que existe uma história principal com fim. Os atos abaixo servem como **esqueleto para conversar**, não como estrutura escolhida.

| Ato | Fase de jogo | Premissa | O que se aprende | Clímax | Gancho |
|---|---|---|---|---|---|
| **1. A Queda** | Chão (ferramentas) | O Guarda das Velas é empurrado, cai perto de Riverfield sem nada, coleta, explora ruínas e faz as primeiras ferramentas | A Umbra mata plantas e esfria vilas. A tecnologia Strata funciona e ninguém a entende. Riverfield vive de energia comunitária | A **primeira passagem da Umbra**, com um robô Laval desviado guardando a ruína do primeiro Engenho | Chegam refugiados da Umbra. Um fragmento do Pacto dá a pista de que quem empurrou o guarda é **alguém do Conselho**. Fundar a vila vira necessidade |
| **2. A Raiz** | Vila (pessoas) | Construir a vila, receber moradores, decidir o quanto deixar as pessoas crescerem | Os Laval reacenderam os Núcleos e foram apagados da história. Os Núcleos estão morrendo | Um ataque da Fumara ao rio de Riverfield, durante uma Umbra | O **Édito do Zênite**: Solenne vai parar mais tempo sobre a terra (a "Umbra Longa") e cobrar tributo em comida e metal. A sua vila já é grande demais para passar despercebida |
| **3. A Rota** | Mundo (expansão e revolta) | Cada comunidade reage ao Édito. Você expande a influência, sobe pelo Cais e descobre a verdade | Os Núcleos só podem ser substituídos. O Conselho escolheu a Umbra Longa para não dividir o poder | Confronto com o Conselho no Gnomon, por luta, conversa ou sabotagem | Final |

**Pressões do Ato 2:** mercenários da Fumara querendo o subsolo; Caldera oferecendo geotermia, carvão ou Ardium; Volantes trazendo comércio e boatos; a cooperativa Prospera tomando cotas de Riverfield em troca de energia (Prospera é depois da V1, D27).

**Finais possíveis (Proposta, a detalhar depois, D23):**
| Final | Que lado de D23 | Como se chega | O que acontece |
|---|---|---|---|
| **A Rota Justa** | Conviver | Comunidades transformadas ou convencidas, pouca poluição | O Gnomon é restaurado e o Pacto renovado. Os Núcleos são substituídos por uma rede de comunidades que dividem a luz |
| **O Pouso** | Cai o poder de cima | Revolta alta, com a vila sem concentrar poder | Solenne desce ao chão sem fumaça, e as ilhas viram comunidades |
| **A Nova Coroa** | Você vira o poder de cima | Conquista e poder concentrado | Você toma Solenne, ou a sua vila voa e lança Umbra. Depois, revoltam-se contra você. O chefe NPC fica para o futuro (D10) |
| **Céu de Fumaça** | Vencem os poderes de baixo | Aliança com a Fumara ou fumaça alta | As ilhas caem e a terra fica envenenada. Um recomeço difícil |
| *(falta)* Derrubar Fumara e Ardium | Caem os poderes de baixo | — | **A pensar:** D23 cita esse caminho e nenhum dos 4 finais propostos cobre ele direito |

Proposta: depois do final, o mundo continua jogável (epílogo). A ideia de a Crônica virar lenda na próxima semente também fica como Proposta.

**O que seria fixo e o que muda com a semente (Proposta):**
| Fixo | Muda com a semente |
|---|---|
| Solenne, o Conselho e o segredo dos Núcleos | O mapa, os materiais e as ruínas |
| O Gnomon e Lazara | Quais comunidades existem (de 3 a 6) e o jeito de cada uma |
| O primeiro guarda | Os problemas sociais (§13) |
| Os marcos principais da história | Quem empurrou o guarda (D25) |
| | O guardião do primeiro clímax e o chefe do segundo |
| | A rota dos ventos e a força inicial da Fumara |
| | A lenda vinda da partida anterior |

### 5.4 Arcos e estados do mundo (Proposta)
Dentro da história principal, o mundo também muda por **variáveis** (números que sobem e descem com o que acontece):

| Variável | Sobe quando… | O que se vê |
|---|---|---|
| **Fumaça no céu** | A Fumara avança, os Laval queimam carbono | Nuvens cinza, chuva ácida, tempestades |
| **Fome de Solenne** | Os Núcleos enfraquecem, o tempo passa | A Umbra demora mais |
| **Caminho Laval** | Escolhas do jogador | Geotermia limpa, carvão ou Ardium |
| **Confiança** em cada povo | Ajudar, comerciar, ensinar | Libera saberes, peças, moradores e caminhos de subida |
| **Poder da sua vila** | Crescer, voar, reinar | Novos destinos e novas ameaças |
| **Concentração de Poder** da sua vila | Negar, centralizar, conquistar | Você vira a "comitiva" que critica em Solenne (§9.3) |

**Grandes estados do mundo** (duram, e dá para reverter com esforço):
- **Céu vence:** o reino se estabiliza e a terra fica de lado.
- **Laval vence:** o reino é derrubado e os Laval dominam com Ardium.
- **Fumara vence:** o reino cai e a terra é envenenada. O jogo continua, e é um recomeço difícil.
- **Pacto renovado:** o Gnomon é restaurado, a Rota Justa volta e o céu devolve luz.
- **A sua vila reina.**

### 5.5 Subir a Solenne (Proposta; Canon: subir é opção, nunca obrigação, D4)
| Caminho | Como | Custo |
|---|---|---|
| Comerciante | Reputação com os Volantes | Lento. Você alimenta o sistema da Umbra |
| Infiltrado | Clandestino numa carga, disfarce | Rápido e arriscado. Lá em cima, você é um fugitivo |
| Convidado | Ter uma relíquia ou um saber raro | Tratado como ferramenta |
| Aliado da Fumara | Oferecer combustível ou terras | Fácil. Alimenta o pior estado do mundo |
| Construtor | Uma máquina voadora feita na vila | O mais difícil e o mais livre |
| A vila sobe | A vila inteira vira ilha (fim de jogo) | Ver 5.6 |

> **Fechamento (D37):** subir não é o mesmo que morar. Solenne é fechada. Pelo Cais (D21) qualquer um troca e visita. Para viver lá dentro, é preciso passar pelo processo de entrada, com padrinho e vaga na cota (Proposta, §4A.2). O Infiltrado vive como fugitivo; o Convidado e o Comerciante ficam na beira, até passar pelo processo.

**Construir para voar** (o pedido original): cada cultura ensina uma peça, e cada falha conta a história.
- **Pipa de carga** (Riverfield): mapeia as correntes de vento.
- **Planador:** desce bem, mas não sobe.
- **Balão solar** (Deserto, depois da V1): sobe, mas para quando a Umbra passa.
- **Motor a vapor** (Laval): pesado demais, mas ensina sobre pressão.

A **máquina final** exige saberes ensinados por todos os povos. Construir é se relacionar. Referência humana: William Kamkwamba, que aos 14 anos, no Malawi, construiu um moinho de vento com sucata a partir de um livro de biblioteca.

**Lá em cima (D4):** ficar e se juntar ao reino; investigar as verdades (os Núcleos, a Fumara, o Pacto); sabotar; negociar; ou tomar a coroa.

### 5.6 Destinos da sua vila (Proposta; Canon: D1, D10)
1. **A segunda ilha do céu:** a vila levanta voo. Aí você decide como ela vai passar sobre os outros: vai lançar Umbra também, ou seguir uma Rota Justa?
2. **Rei (D10):** tomar Solenne, ou reinar sobre a terra, por diplomacia, comércio ou força. Quem reina passa a lidar com a Umbra, as revoltas e a defesa.
3. **Capital da terra:** mudar o céu a partir do chão, pelo Pacto, pelo comércio ou pela diplomacia.
- **Onipotente = vilão (D10):** usar um poder dos Strata para dominar tudo. Ideia para o futuro: um personagem seu que tome esse caminho vira um **chefe NPC** para os próximos caídos, e o jogador cria o próprio vilão.
- **Defender a vila:** contra a Fumara, os robôs, a própria Solenne, as revoltas de quem você sombreou, as tempestades e a poluição. A defesa vai de muros e torres a alianças, espiões entre os Volantes e desviar ventos.

---

## 6. Personagens

**Proposta.** Canon só: os três suspeitos de D25 e os Pardais depois da V1 (D32). Nomes com a mesma grafia em PT e EN, ainda sem checagem de conflito com personagens famosos.

**Como ler a tabela:** "Quer" é o objetivo da pessoa. "Esconde" é o segredo. "Como muda" é o que acontece com ela conforme o que você faz.

| Nome | Onde | Papel | Quer | Esconde | Fala | Como muda | Versão |
|---|---|---|---|---|---|---|---|
| **Severin** | Solenne | Herdeiro da Casa que decide a rota, 19 anos. Suspeito (D25) | Provar que merece a cadeira | Quem calcula a rota é Kesta; ele só assina | "Meu avô decidiu o caminho do vento. Eu só preciso não errar." | Exposto, cai ou se rebela. Ajudado, vira um rei fraco mas aberto. Destronado, cai na sua vila como morador | Depois (nome citado na V1) |
| **Ismera** | Solenne | Curadora das Velas-Espelho. Suspeita (D25) | Que a marca "Solenne Limpa" sobreviva | Sabe que os Núcleos morrem e negocia um "plano B" com a Fumara | "A ideia é minha. Quem a usa me deve, inclusive o sol." | Pode virar aliada do Pacto ou a vilã que vende o reino | Depois (nome citado na V1) |
| **Kesta** | Solenne (Cais) | Navegadora, líder secreta dos Pardais. Suspeita (D25) | Voz para quem faz o reino voar | Já desviou a rota para poupar a própria família, e a Umbra caiu sobre outra vila | "Eles assinam o mapa. Eu faço o vento obedecer." | Aliada da revolta. Se tomar o poder, pode repetir o Conselho | **Depois (D32)** |
| **Edda** | Riverfield | Moderadora da assembleia | Manter os moinhos com as famílias | Deve favores e já cedeu metade das cotas à Prospera, em troca de energia | "Aqui ninguém manda. Mas alguém tem que contar os votos." | Ajudada, vira aliada. Ignorada, Riverfield passa para a Prospera | V1 |
| **Tobias** | Riverfield | Operador dos pequenos computadores | Entender as relíquias | Aceitou peças e combustível da Fumara em troca de um "estudo de solo" | "A máquina não erra. Quem pergunta é que erra." | Inventor da sua vila, ou quem abre o primeiro poço | V1 |
| **Nina** | Riverfield | Refugiada da Umbra, barqueira | Uma casa que o céu não apague | Odeia os caídos | "Você caiu do céu? Então já viu a minha casa de cima." | É o termômetro de Riverfield e a sua primeira moradora possível | V1 |
| **Halden** | Caldera | Mestre do Turno | Que Solenne reconheça os Laval | Troca carvão com a Fumara às escondidas | "Dizem que o céu se ergueu sozinho. Pergunte quem acendeu o fogo." | Move o caminho Laval: geotermia, carvão ou Ardium | V1 |
| **Iska** | Caldera | Engenheira do Coração Adormecido | Entender o Coração e usar o Ardium | Tem uma Marca do Ardium que cresce | "Ele pulsa como um bicho dormindo. Eu quero ver o que acontece quando acordar." | Cientista que salva Caldera, ou a primeira mutada | V1 |
| **Ivo** | Caldera | Velho construtor de robôs | Desligar os robôs desviados | A chave de controle saiu da cidade pelas mãos dele | "Eu fiz eles para proteger. Agora eles não reconhecem ninguém." | Com ajuda, os robôs diminuem. Sem ajuda, ele vira alvo | V1 |
| **Lia** | Vale Úmido | Curandeira | Ensinar a regenerar | As árvores antigas estão doentes | "Plante hoje. Quem colhe não precisa ser você." | Abre o Vale para você | Depois (D27) |
| **Oren** | Vale Úmido | Guarda do brejo | Fechar o Vale | — | "Toda ajuda de fora chega com uma conta." | A confiança dele decide se o Vale ensina ou se fecha | Depois (D27) |
| **Marlo** | Volantes | Capitão de balão | Rotas abertas | Leva cargas da Fumara | "Eu não tenho lado. Tenho peso máximo." | O seu caminho de subida, ou um espião | V1 (Cais) |
| **Oriana** | Volantes | Mestra da guilda | Que os Volantes façam a paz | — | "Quem fala com todos acaba sabendo demais." | Mediadora no fim da história | V1 (Cais) |
| **Cendra** | Fumara | Patrona idealista | Salvar o reino queimando combustível | Sabe da espiral da fuligem | "Vocês têm nojo da fumaça. Eu tenho medo da queda." | Vilã trágica | Depois |
| **Vask** | Fumara | Agente em terra, abastece os mercenários | Abrir poços | — | "Energia barata, agora. A conta? Vem depois, e não pra você." | Problema recorrente até você expulsá-lo ou trazê-lo para o seu lado | V1 |

> A coluna "Versão" é Proposta, a partir de D24, D27 e D32. Edda e Tobias citam a Prospera, que é depois da V1: na V1, a dívida da Edda pode ser com os Volantes.

### 6.1 Os Pardais e Kesta (Canon: depois da V1, D32)
- **Quem são (D32):** jovens de Solenne que percebem a falta de harmonia entre o que o reino **diz** (limpo, justo, harmonioso) e o que ele **faz e aplica** (Umbra, poder herdado, ideias com dono).
- **Proposta:** são serventes e riggers do Cais, os que fazem o reino voar de verdade e não têm voz. Pixam os espelhos e os muros contra as Casas e os Curadores. Lema: "o sol não tem dono".
- **Kesta (Proposta)** é a líder secreta. A contradição dela: luta por voz para quem trabalha, mas já desviou a rota para salvar a própria família. Se tomar o poder, pode repetir o Conselho.
- **Nota:** Kesta é uma das três suspeitas de D25. Como a V1 não tem história (D24), o sorteio de quem empurrou o guarda só pesa quando a história entrar.

---

## 7. O caído

### 7.1 A frase do caído (Proposta; Canon: D3)
Cada personagem é uma frase: **"Sou um(a) [Jeito] [Ofício] que [Origem]."** É a nossa gramática, inspirada no jeito de Numenera montar personagens.
- **Jeitos (6 a 8):** Teimoso, Curioso, Gentil, Astuto, Bruto, Sonhador…
- **Ofícios (4):** Lutador, Inventor, Andarilho, Falante.
- **Origens (15):** abaixo. São os 10 a 15 motivos para sair do céu (D3).

Isso gera centenas de combinações, no espírito de Watch Dogs: Legion. "Começar sem nada" vale para o equipamento: a origem dá **conhecimento e motivo**.

### 7.2 As 15 origens (Proposta)
| # | Origem | Começa com | Objetivo sugerido |
|---|---|---|---|
| 1 | **Guarda das Velas empurrado** (sempre o 1º personagem, é o tutorial; D3) | Treino de combate | Descobrir quem o traiu |
| 2 | Desertor | Mapa da rota | Nunca voltar, ou voltar para libertar alguém |
| 3 | Exilado pela lei | Um crime que talvez não cometeu | Limpar o nome |
| 4 | Acidente na tempestade | Asa de emergência quebrada | Voltar para casa |
| 5 | Volante naufragado | Contatos e uma carga perdida | Recuperar a carga |
| 6 | Estudioso curioso | Leitura de relíquias | Estudar o Raso |
| 7 | Herdeiro fugido | Anel de família | Escapar de um trono ou de um casamento |
| 8 | Espião da Fumara | Contato com os do fóssil | Abrir um poço, ou desistir |
| 9 | Peregrino do Gnomon | Fragmento de lenda | Achar o monumento |
| 10 | Piloto de teste | Saber de voo | Provar que a máquina funcionava |
| 11 | Engenheiro sabotado | Ferramentas | Consertar a Umbra |
| 12 | Artista banido | Carisma | Encontrar um público |
| 13 | Devedor cedido (entregue para saldar uma dívida de favores) | Nada | Saldar a dívida ou fugir dela |
| 14 | Mutado escondido | Uma mutação instável | Entender o que ele é |
| 15 | Filho de uma ilha caída | Ódio do Conselho | Vingança ou perdão |

Cumprir o objetivo da origem rende **Achados** e permite **aposentar** o personagem na vila como especialista.

### 7.3 Quem empurrou o primeiro guarda (Canon: D25)
- **Sorteado pela semente** entre três suspeitos: **Ismera**, **Severin** e **Kesta**.
- Proposta (das ideias, não aprovada): no primeiro jogo, usar Ismera como padrão.
- Cada suspeito dá um motivo diferente:

| Suspeito | Motivo provável (Proposta) |
|---|---|
| Ismera | O guarda viu o "plano B" com a Fumara |
| Severin | O guarda descobriu que quem calcula a rota é Kesta |
| Kesta | O guarda viu o desvio de rota que poupou a família dela |

### 7.4 Sistema de personagem (Proposta; Canon: D16, D17, D18)
**Sobre a fonte:** trabalhamos com resumos públicos do sistema de Numenera, não com o livro. Se o Giovanni tiver o Core Book, pode indicar capítulos para refinar. **Atenção jurídica:** a licença aberta da Monte Cook Games **não cobre Numenera**, nem os nomes e as marcas deles. Regras de jogo, em si, não têm dono, mas textos, termos e a marca têm. Por isso **todos os nomes abaixo são nossos**.

| Ideia vinda do jogo de mesa | Nosso nome | Como fica no nosso jogo | Status |
|---|---|---|---|
| Pontos de vida | **Vida** | Vida normal, como em qualquer RPG de aventura | **Canon (D17)** |
| Barra para gastar em habilidades | **Fôlego** | Uma barra ao lado da vida. Gasta-se com Empenho e habilidades | Canon (D50) |
| Esforço para facilitar | **Empenho** (EN: Effort, D55) | Segurar o botão por 1, 2 ou 3 estágios. Cada estágio custa Fôlego e baixa 1 Grau de dificuldade. Vale para atacar, arrombar, colher e convencer | Proposta |
| Vantagem que barateia | **Jeito** | Desconto fixo por estágio. É a principal progressão do personagem | Proposta |
| Dificuldade de 0 a 10 | **Grau** | Fechaduras, inimigos, conversas e máquinas mostram o Grau na tela. Sem dados: o acaso fica só no saque e nos eventos | **Canon: sem dados (D16)** |
| Experiência por descoberta | **Achados** | Ler uma ruína, levar uma relíquia para a vila, identificar algo, curar uma área, cumprir a origem. **Matar não dá Achados, só materiais** (pilar 2 em forma de regra) | Nome Proposta; perda de metade na morte é **Canon (D18)** |
| Complicação do mestre em troca de XP | **Reviravolta** | Um cartão que não pausa o jogo: "A tempestade chega mais cedo. Aceitar: +2 Achados." Uma por expedição, no máximo. É o diretor de eventos do doc 03 | Proposta |
| Descanso | **Respiro / Acampamento / Noite na vila** | Três degraus: rápido e arriscado; seguro, mas o tempo passa; completo | Proposta |
| Três reservas (Fôlego / Reflexo / Juízo) e trilha de dano | — | **Saíram** | Descartado (D17) |
| Rolar dados, mestre improvisando, turnos | — | Não funciona em tempo real. A conversa vira um teste de Grau com Empenho | Descartado (D16) |

**Escopo recomendado:** o protótipo usa só vida, Fôlego e Empenho. A Reviravolta entra na demo.

### 7.5 Relíquias e níveis de identificação (Canon: D11, D24; regras Proposta)

**O que diz o canon:** relíquias que você instala no corpo são base do combate e da exploração (D11). Na V1, você acha coisas estranhas com **níveis de identificação**: vai entendendo o que a coisa é aos poucos (D24).

**Tipos de relíquia (Proposta)**
| Tipo | PT / EN | O que é | Regra |
|---|---|---|---|
| Uso único | **Faísca / Spark** | Aparelho poderoso dos Strata que queima ao ser usado | Você só carrega de 2 a 4 (a **Carga**). Acima disso vem a **Instabilidade**: efeitos colaterais, dano e uma mancha de poluição. Isso obriga a usar, e não a guardar |
| Reutilizável | **Engenho / Engine** | Funciona várias vezes e pode quebrar | Cada uso tem um risco de **Desgaste**. Estudar o engenho na vila antes que ele quebre gera pesquisa |
| No corpo | **Enxerto / Graft** | Relíquia instalada no corpo | Habilidade permanente *para aquele personagem*. Fica no túmulo quando ele morre. Pode ser recuperada com o Sinete e reinstalada por cirurgia na vila |
| Mutação | **Marca / Mark** | Efeito da poluição, do Ardium ou de um enxerto mal feito | Dá poder e cobra um custo (saúde, relação com os moradores) |
| Sem uso claro | **Curio** | Curiosidade dos Strata | Alimenta a pesquisa da vila e a história do mundo |

> "Instabilidade" antes tirava Juízo, uma das três reservas que saíram por D17. Agora tira vida ou Fôlego (Proposta).

**Níveis de identificação (Proposta para D24)**
Cada coisa estranha começa desconhecida. Você descobre o que ela é em etapas, e cada etapa rende Achados.

| Nível | O que você sabe | Como sobe de nível | O que pode fazer |
|---|---|---|---|
| **0. Estranho** | Só a forma: "um cilindro morno que zumbe" | Pegar e levar | Carregar, trocar por pouco, usar às cegas (arriscado) |
| **1. Notado** | O tipo: Faísca, Engenho, Enxerto ou Curio | Examinar com a **Lente de leitura** ou com um morador curioso | Saber se queima ao usar |
| **2. Entendido** | O efeito principal e o risco | Estudar na oficina da vila (gasta tempo) | Usar com segurança, ensinar o uso |
| **3. Dominado** | Os efeitos escondidos e a história Strata ligada a ele | Pesquisa longa, ou trocar saber com outra vila | Copiar partes, criar máquinas novas, ganhar uma pista da história |

- Usar algo no nível 0 é possível e pode ser muito bom ou muito ruim. O resultado é previsível pela regra do item, só que você ainda não conhece a regra (D16 continua valendo).
- Os níveis dão um motivo para voltar à vila e envolver os moradores (D1).

---

## 8. As 3 fases de jogabilidade: Chão, Vila, Mundo

**Proposta**, com partes Canon: D26 (deixar melhorar), D31 (conquistar à força), D24 (foco da V1).

As fases descrevem **o que o jogador faz** em cada momento. Não são capítulos da história. Na V1, o foco é Chão e Vila (D24). A fase Mundo cresce depois.

| Fase | O que se faz | Termina quando… | V1? |
|---|---|---|---|
| **1. Chão** | Coletar, explorar, fazer ferramentas | O primeiro morador decide ficar | Sim |
| **2. Vila** | Construir, trazer pessoas, cuidar dos recursos, "deixar melhorar" | A vila é grande o bastante para pesar no mundo | Sim |
| **3. Mundo** | Conquistar, convencer, transformar ou se revoltar | — | Parte (conquistar e convencer Riverfield e Caldera); o resto depois |

### 8.1 Fase 1: Chão (coletar, explorar, fazer ferramentas)
Você chega sem nada, explora as bordas de Velha Tumis e as ruínas rasas, e escolhe onde acender o **Fogo da Vila** *(prov.)*.

**Materiais (14):**
| Material | De onde vem |
|---|---|
| Fibra | Capim e junco |
| Bambu-vivo | Bambuzais |
| Pedra | Chão e ruínas |
| Argila | Beira do rio |
| Resina | Árvores |
| Sementes | Plantas |
| Lã e leite | Colher dos animais, renovável |
| Sucata Strata | Ruínas |
| Vidro de ruína | Ruínas |
| Cobre-verde | Cobre velho com pátina |
| Micélio | A "raiz" dos fungos |
| Material contaminado | Monstros |
| Curios | Ruínas (ver níveis de identificação, §7.5) |

**Árvore de ferramentas** (cada nível abre um tipo de lugar):
```
Mãos
├─ Faca de lasca (pedra + fibra) → corta fibra, esfola
│   ├─ Machadinha → bambu-vivo → Bancada
│   └─ Foice → colheita grande, sementes raras
├─ Lanterna de resina → ruínas escuras, aguentar a Umbra
└─ Bancada de sucata
    ├─ Pé-de-cabra → portas Strata (ruínas médias)
    ├─ Filtro de pano e carvão → água limpa, limpar material contaminado
    ├─ Lança / estilingue → defesa básica
    └─ Fole e forja de argila → ferramentas de cobre (nível 2)
         └─ Lente de leitura → identificar relíquias (dá Achados)
```

**Ideias de outros jogos** (mecânica de gênero pode ser usada; conteúdo, arte e nomes, não):
- **Stardew e Necesse:** a ferramenta é a chave que abre uma área.
- **Kenshi:** começar fraco nas beiradas de um mundo que não gira em volta de você.
- **Dwarf Fortress:** ruínas com uma história gerada antes do jogo.

### 8.2 Fase 2: Vila (pessoas e recursos)
- **Confiança** (0 a 100) com cada morador e com cada grupo (refugiados, ex-céu, Laval…). Cada grupo tem um ânimo próprio.
- **Saúde do recurso:** rio, pasto e floresta se esgotam se forem usados além do que conseguem recuperar.
- **Livro de Acordos** *(prov.)*: regras da vila, cada uma com ganho e custo. Por exemplo, "Turno de 6 h" dá menos produção e mais ânimo. Assinar é fácil; desfazer custa confiança.
- **Responsáveis por lugar** (D30): ver §9.2.
- **Governo da vila:** ver §9.4.

**"Deixar melhorar" (Canon: D26).** Um morador propõe melhorar a horta, abrir uma oficina, estudar uma relíquia ou cuidar de um setor. Você responde de um de três jeitos:

| Resposta | O que acontece | O jogo… |
|---|---|---|
| **Permitir** | Ele cresce e a vila produz mais. Mas ele ganha poder próprio e pode querer cargo, herança ou monopólio | Aceita |
| **Fazer junto** (cooperativa) | Cresce mais devagar e o poder fica dividido. É o caminho solarpunk | **Favorece (D26)** |
| **Negar ou centralizar** | Você mantém o controle, a confiança cai e a vila estagna | Aceita, com custo |

**Como o jogo favorece "fazer junto" (Proposta):**
- Lugares feitos junto ganham um bônus de ânimo para todos os que trabalham lá.
- Um lugar feito junto **não fica sem responsável** quando um caído morre: o grupo continua tocando.
- Conta pontos de Confiança com o grupo inteiro, e não só com uma pessoa.
- Baixa a Concentração de Poder (§9.3).

**Ideias de outros jogos:** Frostpunk (leis e tensão social), Against the Storm (grupos com necessidades e ânimo), RimWorld (o "narrador" de eventos, ver §13), Banished (recurso mal planejado vira crise anos depois).

### 8.3 Fase 3: Mundo (conquistar, convencer, transformar, se revoltar)
Cada comunidade tem três eixos de mentalidade (§4.4): Centralizada ↔ Distribuída, Extrai ↔ Regenera, Fechada ↔ Aberta.

| Caminho | Como funciona | Custo | Status |
|---|---|---|---|
| **Conquistar** | Força: expedição, cerco, tomar o centro | **Sempre possível e mais rápido**, mas depois os moradores trabalham mal, fogem ou se revoltam (**Ressentimento**) | **Canon (D31)** |
| **Convencer** | Exemplo: comércio, festivais, visitantes que voltam contando, refugiados bem recebidos | Lento. Muda os eixos aos poucos | Proposta |
| **Transformar** | Fazer junto: ensinar, mandar moradores, construir juntos, casamentos | A comunidade vira aliada autônoma, não súdita. É a mais forte a longo prazo (pilar 2) | Proposta |
| **Revoltar-se** | Apoiar quem está embaixo numa comunidade injusta | Pode virar guerra se for mal feito | Proposta |

**Como o custo da conquista aparece (Proposta para D31):**
| Efeito | Na prática |
|---|---|
| Trabalham mal | A produção da vila conquistada cai pela metade por alguns anos |
| Fogem | A cada estação, parte dos moradores vai embora (para os vizinhos ou para virar bando) |
| Se revoltam | Com Ressentimento alto, nascem problemas como Greve (#4) e Fragmentação (#20) |
| Cura | O Ressentimento só baixa com o tempo e com "fazer junto" |

**Formas não violentas** (cada uma é uma ação, Proposta): boicote; greve apoiada; abrigo a desertores; revelar o greenwashing (a "energia limpa" falsa); cooperativa de energia compartilhada; desobediência coletiva, como recusar a coleta da Umbra.

**Ideias de outros jogos:** Civilization (a influência cultural vira uma cidade sem guerra), Crusader Kings (cargos, herança e planos), Kenshi e Frostpunk (facções que lembram e reagem).

---

## 9. Vila e sociedade

### 9.1 A sua vila (Canon: D1, D8)
- **Onde (D8):** onde você quiser começar, do tamanho que quiser, num mapa aberto. Proposta: perto de Riverfield, que continua sendo vizinha.
- **O que faz (D1):** pesquisa relíquias, inventa máquinas, gera energia, planta, regenera o entorno, comercia e treina os moradores. Os moradores pesquisam, dão ideias e constroem com você.
- **De onde vêm os moradores (Proposta):** a maioria são refugiados da Umbra, e o reino, sem querer, enche a sua vila. Também vêm Volantes aposentados, Laval exilados, desertores de Solenne, gente trazida de outras vilas em troca de favores, os filhos nascidos na vila e os seus caídos anteriores aposentados.

### 9.2 Responsáveis por lugar (Canon: D30; detalhes Proposta)
**Substitui a "Legitimidade 0–100"** das ideias de 09/12 (§10.2 delas).

Em vez de um número geral de autoridade, **cada lugar da vila tem um responsável**.

| Regra | Como funciona |
|---|---|
| **Lugares** | Forja, horta, oficina, armazém, cozinha, gerador, enfermaria e assim por diante. Cada um tem um morador responsável |
| **Quem mexe** | Só o responsável ou quem ele autorizou. Vale para usar o lugar e para certas conversas, como negociar em nome da vila |
| **A permissão é por lugar, não por item** | Canon (D30) |
| **O novo caído** | Chega sem cargo nenhum (D2, D30) |
| **Lugar sem responsável** | Não funciona |

**Como o novo caído ganha acesso:**
1. **Relação:** fazer amizade com o responsável, que o autoriza.
2. **Construir:** quem constrói um lugar novo vira o responsável dele.
3. **Escolha da vila:** em Assembleia, a vila vota. Em Coroa, alguém já disputa o lugar (problema #34).

**Como achar um responsável para um lugar vazio (D30):**
| Jeito | Como | Tempo |
|---|---|---|
| **Contratar** | Trazer alguém de outra vila, com troca ou favor | Médio |
| **Convencer** | Conversar com um morador até ele aceitar | Curto a médio |
| **Treinar** | Ensinar um morador gastando Achados (§10.4) | Médio |
| **Nova geração** | Com relações, nascem famílias e crianças que viram adultas depois de alguns anos de jogo | Longo. Proposta: 2 anos de jogo, de 6 a 8 horas |

**Tudo gasta tempo** (D30). O jogo passa em anos, como em Kynseed. Nada é rápido.

**Parecido em outros jogos:** RimWorld e Going Medieval (a prioridade de cada colono por trabalho) e Against the Storm (cada prédio precisa de trabalhadores para funcionar).

### 9.3 Concentração de Poder (Proposta)
- Um medidor de 0 a 100 que mostra se você está virando a "comitiva" que critica em Solenne.
- **Sobe** com: negar e centralizar, aceitar herança de cargos, dar cargo ao "CEO da ideia", conquistar à força, turno obrigatório.
- **Desce** com: fazer junto, assembleia, rodízio, partilha.
- Liga com a Herança de cargos (#3), o "CEO da ideia" (#15) e a Crise de sucessão (#34).

### 9.4 Governo da vila (Proposta)
| Forma | Como é | Na morte do caído |
|---|---|---|
| **Assembleia** | Lenta, e todos ficam felizes | Passagem suave: a vila recebe o novo caído como mais um morador, e ele ganha voz votando e trabalhando |
| **Conselho de especialistas** | Rápido e técnico | Os responsáveis continuam. O novo caído precisa ser aceito por eles |
| **Coroa** | Você decide sozinho. É o caminho para virar rei (D10) | Vazio de poder. Um morador forte (o aprendiz, o guarda do armazém) quer o trono: Crise de sucessão (#34) |

**Quem lidera quando o caído morre?** Pela D30, o novo caído **não herda nada**. Então a pergunta vira: quem dos moradores segura a vila até ele chegar? Um aprendiz ou alguém escolhido pela vila? (Proposta, depende do governo.)

### 9.5 Nova geração e tempo em anos (Canon: D14, D30; detalhes Proposta)
- Um ano de jogo dura de 3 a 4 horas (D14). A Umbra passa uma vez por ano (D22).
- Criar a próxima geração é um dos jeitos de ter responsáveis (D30).
- Proposta: moradores com boa relação formam famílias. Uma criança vira adulta em **cerca de 2 anos de jogo** (6 a 8 horas). Ela pode herdar o gosto pelo ofício dos pais e aprende mais rápido com eles.
- Isso faz o jogo durar anos, como em Kynseed, e dá peso ao pilar 1 (tudo deixa marca).

---

## 10. Morte, renascer e herança

**Canon:** D2, D18, D19, D30. **Proposta:** o resto.

### 10.1 O básico
| Regra | Status |
|---|---|
| Morreu, você **vira outra pessoa**: o próximo caído | Canon (D2, D30) |
| Nenhuma penalidade para a vila: construções, moradores, pesquisa, poluição e reputação ficam | Canon (D2) |
| O novo caído começa sem nada e **não herda os cargos** do anterior | Canon (D2, D30) |
| Para mexer nas coisas, ele precisa fazer parte da sociedade, como alguém que chega numa vila nova | Canon (D30) |
| Achados não gastos perdem metade | Canon (D18) |
| Para recuperar os itens do anterior existe uma identidade no corpo (Sinete) | Canon (D30) |

> **D2 × D30:** D2 diz "sem penalidade". D30 diz que o novo caído não manda em nada. As duas valem juntas: a vila não perde nada; quem "perde" é só o novo personagem, que não tem autoridade e precisa de tempo para ganhar o seu lugar.

### 10.2 O que acontece na hora (Proposta)
1. **Túmulo:** fica no lugar da morte, com a mochila, os Enxertos, a metade dos Achados não gastos e o Sinete.
2. **Diário:** registra mapas e ruínas lidas. O próximo caído recebe isso como **rumores**.
3. **Escolha do próximo:** a vila oferece **3 caídos** com frases sorteadas (§7.1) e você escolhe um.
4. **Chegada:** o novo caído não é responsável por nenhum lugar (§9.2).

### 10.3 O Sinete (D30 canon; detalhes Proposta)
**Nome provisório:** Sinete / Signet. Um sinete é um selo que prova quem você é.
- **O que é:** todo morador desse mundo tem um implante pequeno no pescoço com a identidade, a memória e o DNA da pessoa. É uma relíquia Strata que virou costume.
- **Quando você morre:** o Sinete fica no corpo, no túmulo.
- **O novo caído pega o Sinete e mostra à vila:** "olha, tá aqui". Isso **prova** que o anterior morreu e dá direito a pedir as coisas dele.

**Medido para não ficar fácil demais (D30):**
| Limite | Como |
|---|---|
| Devolve coisas, não cargos | Mochila, Enxertos e ferramentas voltam. Os lugares continuam com seus responsáveis |
| Cada pedido tem custo | Tempo ou um favor à vila |
| Buscar pode ser missão | Se o túmulo estiver longe ou numa área perigosa |
| Prazo (opção) | A vila guarda os itens por 1 ano e depois redistribui |

### 10.4 Ensinar antes de morrer (Proposta; Canon: D18)
- Gastar Achados para ensinar um morador cria uma habilidade **permanente da vila**, e esse morador pode virar responsável de um lugar.
- Os Achados não gastos **perdem metade** na morte (D18), e a outra metade vai para o túmulo.
- Ensinar antes de morrer é a jogada inteligente.

### 10.5 Os 3 caminhos do novo caído (Proposta, ideia do Giovanni)
| Caminho | Como | Resultado |
|---|---|---|
| **Convencer** | Conversar com os responsáveis, resolver problemas, mostrar o diário e o Sinete | Rápido se a vila era aberta. Os responsáveis o autorizam e ele passa a liderar |
| **Fazer parte** | Morar, trabalhar, construir lugares novos e subir aos poucos | Lento e estável. Ele nunca vira "dono", vira "um de nós" |
| **Deixar e criar outra** | A vila antiga segue sozinha, com o governo que tinha | Ele recomeça do zero em outro lugar. A vila antiga **vira uma comunidade do mundo**, com memória dele, e entra na fase Mundo: pode ser aliada ou rival, e dá para convencê-la ou transformá-la depois |

**Por que é bom:** o mundo se enche das suas próprias vilas, cada uma com a cara de um caído. E o tema punk aparece na sucessão: ninguém herda poder só por chegar.

> **Nota:** "deixar e criar outra" faz o jogador ter **mais de uma vila**. Isso precisa ser conferido com o escopo da V1 e com o co-op (D5: uma vila só no host). Fica como Proposta.

### 10.6 Renascer (raro; Canon: D19)
| Jeito | Como | Custo |
|---|---|---|
| **Rediva** | Bebida feita com ingredientes dos três povos | No máximo uma por ano (Proposta) |
| **Lazara, a Necromante** | Usa uma máquina dos Strata que reconstrói corpos a partir de memórias. **Não é magia** (D19) | **Cada volta custa uma memória** (D19): uma habilidade, ou um Jeito trocado por outro. Ninguém volta igual |
| **Runas** *(ideia do Giovanni, para testar)* | Runas feitas no início do jogo que permitem reviver | A definir. Liga com a Rediva e a Lazara |

### 10.7 Aposentar (Proposta)
Com o objetivo da origem cumprido, o personagem fica na vila como especialista. Ele já é responsável pelos lugares que tinha, então aposentar é o jeito mais suave de passar a vez.

### 10.8 Co-op depois da V1 (Canon: D5)
- Uma vila só, no host. Cada jogador tem o seu caído.
- Quem sai do jogo vira morador controlado pela IA, e quem volta retoma o personagem (padrão de State of Decay).
- Proposta: os Achados ensinados vão para o **fundo comum da vila**. Ensinar é o gesto co-op por excelência (pilar 3). Um personagem derrubado fica 30 s no chão e pode ser reerguido por um aliado.

---

## 11. Energias

### 11.1 Vilas e energias da V1 (Canon: D27; detalhes Proposta)
| Vila | Energia | Referência real | Tensão | Versão |
|---|---|---|---|---|
| **Riverfield** | Rio e moinhos, energia comunitária | Feldheim, Samsø | É porto estratégico e alvo da Fumara | **V1** |
| **Caldera** (Laval) | Vapor e lava (geotermia) | Larderello, Oklo | Geotermia, carvão ou Ardium | **V1** |
| **Sua vila** | O que você aprender com os vizinhos | — | Limpa e lenta, ou suja e rápida | **V1** |

### 11.2 Energias para depois da V1 (Proposta)
| Vila ou região | Energia | Referência real | Tensão |
|---|---|---|---|
| **Vale Úmido** (Floresta) | Biogás e fungos | — | Mostra a regeneração. Muito fechado |
| **Deserto** | Torres de vento, canais subterrâneos de água, espelhos solares | *Badgir* e *qanats* persas | Sabem fazer espelhos como os do céu e podem ser tentados a imitar o reino |
| **Costa** | Marés | — | Liga o porto |

**Sugestão do producer:** mostrar "uma de cada" energia já dá variedade. Na V1, isso quer dizer rio (Riverfield), calor da terra (Caldera) e o sol que a Umbra tira.

### 11.3 Energia cinética: gente que anda, corre e dança (Proposta, ideia do Giovanni de 09/12)
**A ideia:** uma energia que vem do movimento das pessoas: pisos que geram energia quando alguém pisa, rodas de pedal, pistas de dança.

**Base real:** já existem pisos que geram energia com os passos (as placas da Pavegen) e boates com pista de dança que gera eletricidade (o Club WATT, em Roterdã, 2008). Na vida real a energia é pequena. No jogo isso vira tema: **é pouca, mas é de todos**.

| Uso | Como funciona |
|---|---|
| **Baile da Umbra** *(prov.)* | Quando a Umbra passa e o sol some, a vila mantém as luzes acesas **dançando**. A resposta solarpunk à sombra do reino é uma festa. Liga energia, ânimo e comunidade (pilar 3) |
| **Calçadas e praças geradoras** | Quanto mais gente circula e quanto mais viva a vila, mais energia. Uma vila triste gera menos |
| **Moinhos de pedal e esteiras** | Energia de trabalho. Traz um problema social novo: **obrigar alguém a pedalar** (exploração) × **pedalar porque quer** (festa, esporte). Ver problema #33 |

- **Quem domina:** Riverfield (festas do rio), ou uma comunidade nova de músicos e dançarinos. Em Solenne, a ideia é desprezada ("energia de pobre").
- **Contra abuso:** o cansaço limita. A energia cinética nunca sustenta uma vila sozinha. Ela serve para emergências e para o ânimo.

---

## 12. Poluição; combate, coleta e economia

### 12.1 Poluição (Canon: D12; detalhes Proposta)
**Canon (D12):** a poluição é reversível, mas exige trabalho constante. Muito progresso vem com ela e muita coisa se perde por causa dela.

**É a tentação do jogo.** Máquinas fósseis, de Ardium ou de forja rendem de 2 a 3 vezes mais *agora* e emitem `poluição` na célula, que se espalha pela grade do doc 03.

| Prazo | No sistema | Na história |
|---|---|---|
| Dias | A fuligem nos painéis e nas Velas reduz a `luz` e a energia solar | Quem começa no fóssil fica preso nele (a espiral da Fumara) |
| Estações | Solo e rio contaminados, chuva ácida, colheitas fracas | Moradores adoecem, ficam infelizes e vão embora |
| Anos | Fauna mutada e ninhos | Os monstros ganham uma origem |
| Caídos seguintes | A poluição persiste e se limpa devagar | Os próximos herdam o que você sujou (pilar 1) |
| No céu | Nuvens escuras e tempestades | As ilhas perdem sustentação, inclusive a sua, se ela voar |

- **Como a conta chega:** pela grade, mais **limiares por região** (pontos de virada) que disparam Reviravoltas e problemas (chuva ácida, migração, ninho). O custo se sente sem virar sermão.
- **Contra a estratégia de poluir para farmar monstros:** o saque de área poluída é tóxico e custa limpeza, então o ganho líquido tende a zero.
- **Limpeza:** árvores, filtros e brejos. É lenta, mas se espalha sozinha, e é **visualmente mais bonita que a sujeira**.
- **A Crônica registra quem poluiu.**

### 12.2 Combate, coleta e economia (Canon: D6; detalhes Proposta)
**Canon (D6):** o combate existe e alimenta a construção: monstros, coleta e farm, no espírito de State of Decay.

- **A vila consome por dia** comida, remédio, materiais e energia. **As expedições trazem recursos**, com uma mochila limitada (State of Decay).
- **Combate defensivo, com a regeneração rendendo mais:**
  - Os monstros são fauna mutada. Matar dá **material contaminado**, que rende rápido mas precisa ser limpo na vila.
  - **Purificar o ninho** custa Empenho e tempo, rende Achados e faz a área parar de gerar monstros.
  - Colher de seres vivos (tosquiar, ordenhar, colher) é renovável. Caçar demais derruba a `biodiversidade` da grade.
  - Resultado: o combate continua divertido e **regenerar é mais eficiente a longo prazo** (pilar 2).
- **Escopo do protótipo:** 1 ou 2 armas e 3 inimigos, bem-feitos.

### 12.3 O loop principal (Proposta)
"Loop" é o que o jogador repete.

| Escala | O que o jogador faz | Recompensa |
|---|---|---|
| **30 segundos** | Mover, golpear, esquivar, coletar, plantar. Decidir se gasta **Empenho** ou queima uma **Faísca** | O golpe entra, a planta brota |
| **Uma vida** (várias expedições de 10 a 15 min) | Sair da vila, explorar uma ruína dos Strata, voltar com saque, coisas para identificar e Achados. Decidir entre crescer você mesmo ou **ensinar à vila** | O objetivo da origem. A vila cresce |
| **A vila ao longo dos anos** | Construir, identificar relíquias, cuidar dos responsáveis, regenerar a grade. Uma vez por ano, Solenne passa, trazendo a Umbra, os Volantes e a chance de subir | O mapa fica verde e a Crônica registra |

---

## 13. Problemas sociais

**Canon:** D29 (8 no protótipo, 20 na V1, resolvidos às vezes por diálogo e às vezes por ação) e D33 (ritmo dos problemas). **Proposta:** o gerador e a lista.

### 13.1 Gerador de problemas por semente (Proposta)
A semente define **8 fatores**, cada um de 0 a 3. Durante o jogo, os fatores mudam com o que acontece. Mesma semente + mesmas escolhas = mesmos problemas, como manda o doc 03. O sorteio fica só nos eventos; o resultado das suas ações continua previsível (D16).

| Fator | O que mede | 0 → 3 |
|---|---|---|
| **ÁGUA** | Escassez | Rios fartos → seca crônica |
| **GOV** | Governo das vilas | Assembleia → herança de pai para filho / "CEOs da ideia" |
| **RUÍNA** | Idade das ruínas | Antigas e mortas → recentes, com relíquias que funcionam e são instáveis |
| **FÉ** | Fé no progresso | Cautela → "toda máquina nova é boa" |
| **DESIG** | Desigualdade | Partilha → abismo entre quem tem muito e quem não tem nada |
| **UMBRA** | Fome de Solenne | Umbra curta → Umbra parada por semanas |
| **MONO** | Recurso dominante | Economia variada → tudo depende de um recurso só |
| **FUMO** | Presença da Fumara | Ausente → infiltrada em tudo |

**Como o jogo escolhe o próximo problema:** cada problema tem um peso (a chance de aparecer). Os fatores da semente aumentam esse peso, a fase do jogo liga ou desliga o problema, e o ritmo (13.2) baixa o peso depois de uma crise grande e sobe na calmaria.
- **Fórmula:** `peso = base × (1 + soma de k × fator) × fase × tensão`, com limite de 100. Aqui `k` é quanto cada fator pesa para aquele problema, e `tensão` é o ajuste do ritmo.
- **Exemplo (Greve):** com desigualdade 3, a greve fica umas 3 vezes mais provável do que numa vila sem desigualdade.
- **Regras:**
  - o mesmo problema não se repete antes de 1 estação;
  - um problema resolvido deixa um marco na Crônica e muda os fatores. Por exemplo, resolver a greve com partilha baixa a desigualdade em 1.

### 13.2 Ritmo dos problemas (Canon: D33)
Não é alguém que fala no jogo. É a **dificuldade**: o ritmo em que os problemas chegam, como em RimWorld.

| Ritmo | Como é | Quando |
|---|---|---|
| **Calmo** | Poucos problemas, mais espaçados | Depois da V1 |
| **Ventania** | Problemas que vão crescendo | **Único na V1** |
| **Imprevisível** | Ora nada, ora tudo junto | Depois da V1 |

### 13.3 Quantos e como se resolvem (Canon: D29)
- **8 no protótipo:** #1, 2, 4, 7, 8, 9, 13 e 14 (Proposta de quais).
- **20 na V1:** os marcados com ★ (Proposta de quais).
- Cada problema se resolve **às vezes com diálogo** (conversar, negociar, votar) e **às vezes com ação** (construir, limpar, expulsar, lutar). O desenho fica com os agentes de game design (D29).

### 13.4 Lista completa (34 problemas, Proposta)
Fase: 1 = Chão, 2 = Vila, 3 = Mundo. **P** = entra no protótipo.

| # | Nome | Categoria | Fase | ★ V1 |
|---|---|---|---|---|
| 1 | Superprodução sem fim | superprodução | 2 | ★ P |
| 2 | Monopólio | capitalismo | 2–3 | ★ P |
| 3 | Herança de cargos | poder | 2–3 | ★ |
| 4 | Greve | gestão | 2 | ★ P |
| 5 | Gentrificação verde | economia | 2–3 | ★ |
| 6 | Greenwashing | meio ambiente | 3 | ★ |
| 7 | Dependência de um recurso | economia | 2 | ★ P |
| 8 | Tragédia dos comuns | meio ambiente | 2 | ★ P |
| 9 | Migração pela Umbra | poder | 2–3 | ★ P |
| 10 | Burocracia | gestão | 2 | ★ |
| 11 | Corrupção | poder | 2–3 | ★ |
| 12 | Obsolescência | tecnologia | 2 | ★ |
| 13 | Seca | meio ambiente | 1–2 | ★ P |
| 14 | Ninho de mutados | meio ambiente | 1–2 | ★ P |
| 15 | "CEO da ideia" | poder | 2 | ★ |
| 16 | Automação que tira trabalho | tecnologia | 2 | ★ |
| 17 | Saber perdido | cultura | 2 | ★ |
| 18 | Cooptação | poder | 3 | ★ |
| 19 | Revolta dos sombreados | poder | 3 | ★ |
| 20 | Fragmentação | gestão | 3 | ★ |
| 21 | Energia sobrando | superprodução | 2 | |
| 22 | Monocultura | superprodução | 2 | |
| 23 | Dívida com os Volantes | capitalismo | 2–3 | |
| 24 | Especulação de terra | capitalismo | 2 | |
| 25 | Mercado negro | economia | 2 | |
| 26 | Cartel dos Volantes | capitalismo | 3 | |
| 27 | Vigilância | tecnologia | 2–3 | |
| 28 | Ardium barato | tecnologia | 2–3 | |
| 29 | Lixo de relíquias | tecnologia | 1–2 | |
| 30 | Choque cultural | cultura | 2 | |
| 31 | Culto ao progresso | cultura | 2 | |
| 32 | Propaganda do Conselho | poder | 3 | |
| 33 | Pedal forçado | gestão | 2 | |
| 34 | Crise de sucessão | poder | 2–3 | |

> Categoria, fase e fator de #33 e #34 foram escolhidos nesta versão (não estavam nas ideias). #18, #19 e #32 dependem de Solenne agir como poder; com a V1 sem história (D24), vale conferir se continuam entre os 20.

### 13.5 Detalhe de cada problema (Proposta)
"Resposta A" e "Resposta B" são dois jeitos de resolver. Cada um tem uma consequência.

| # | O que acontece | Fator ↑ | Resposta A → consequência | Resposta B → consequência |
|---|---|---|---|---|
| 1 | O celeiro lota, a comida apodrece, quem produz para | FÉ, MONO | Trocar ou doar aos vizinhos → confiança, o ciclo amortece | Armazém maior → o ciclo volta maior e gera poluição |
| 2 | Morador controla a única forja e exige troca alta por cada peça | DESIG, MONO | Virar cooperativa → −10% de produção, mais ânimo | Deixar → eficiência, mais Concentração de Poder |
| 3 | O chefe da oficina quer passar o cargo ao filho | GOV | Rodízio ou escolha → perde experiência, ganha confiança | Aceitar → estabilidade, nasce uma "família-comitiva" |
| 4 | Os trabalhadores param | DESIG | Negociar turno e partilha → produção cai, desigualdade −1 | Trocar por máquina ou refugiados → ressentimento, greve maior depois |
| 5 | O bairro regenerado atrai Volantes cheios de carga, que trocam pelas melhores casas, e os antigos moradores saem | DESIG, FÉ | Moradia comum e limite de troca de casas → menos fartura | Liberar → fartura, os antigos vão embora |
| 6 | Um vizinho oferece "energia limpa" em troca e queima às escondidas | FUMO | Investigar → Achados, a verdade aparece | Assinar → energia fácil, poluição oculta |
| 7 | A vila vive de vidro de ruína, e ele acaba | MONO | Diversificar → custo agora | Apostar mais → ganho curto, colapso depois |
| 8 | O rio ou o pasto dividido com Riverfield é usado demais | ÁGUA | Acordo de cotas → menos, mas para sempre | Pegar antes do outro → ganho rápido, o recurso morre |
| 9 | Chega uma onda de refugiados | UMBRA | Acolher → mão de obra, fome curta, choque cultural | Fechar → calma, os refugiados viram bando |
| 10 | Cada obra espera aprovação | GOV | Cortar regras → rapidez, risco de abuso | Manter → justo e lento |
| 11 | O guarda do armazém desvia material | FUMO, DESIG | Livro público → custa tempo, confiança sobe | Punição exemplar → medo, ânimo cai |
| 12 | Ferramentas dos Volantes quebram de propósito | FÉ | Oficina de conserto → independência | Trocar por novas sempre → dependência |
| 13 | O rio baixa e a colheita cai | ÁGUA | Cisternas e canais → lento e durável | Poço fundo Laval → água agora, o lençol esgota |
| 14 | A poluição gera monstros | FUMO, RUÍNA | Purificar → Achados, a área cura | Caçar → material contaminado, o ninho volta |
| 15 | O fundador diz ser dono do projeto da vila | GOV, FÉ | Assembleia → ele pode ir embora com o saber | Dar o cargo → rapidez, Concentração sobe |
| 16 | Máquina Strata faz o serviço de 5 pessoas | RUÍNA, FÉ | Jornada menor para todos → ânimo | Dispensar → mais produção, gente sem trabalho |
| 17 | O único que conserta a turbina morre sem ensinar | RUÍNA | Ter aprendizes → custa Achados | Ignorar → a turbina para |
| 18 | Solenne oferece um assento no Conselho | GOV, UMBRA | Aceitar → acesso ao céu, você vira comitiva | Recusar → hostilidade do céu, respeito embaixo |
| 19 | Sua vila ficou forte (ou voa) e faz sombra nos vizinhos | UMBRA, DESIG | Rota Justa e partilha → menos poder | Reprimir → ordem, ressentimento |
| 20 | Bairros querem se separar | GOV, DESIG | Federação → aliados autônomos | Centralizar → controle, revolta latente |
| 21 | Picos de energia queimam máquinas | FÉ, MONO | Baterias e partilha | Desligar → desperdício |
| 22 | Plantar só o que rende mais na troca esgota o solo | MONO | Rotação → menos fartura | Insistir → fertilidade cai |
| 23 | Favores fáceis dos Volantes, e a dívida de favores cresce a cada estação | DESIG | Saldar devagar → aperto | Calote → comércio fechado |
| 24 | Alguém junta lotes em troca de favores e deixa vazios | DESIG | Lote sem uso volta à vila | Deixar → falta moradia |
| 25 | O racionamento gera contrabando | ÁGUA, DESIG | Afrouxar a cota | Fiscalizar → custo e medo |
| 26 | Taxas de troca combinadas (cartel de rotas) | MONO | Rota própria → custosa | Aceitar → você sempre troca perdendo |
| 27 | Uma relíquia que "vê tudo" é oferecida como segurança | GOV, RUÍNA | Recusar → mais crimes | Instalar → ordem, confiança cai |
| 28 | Os Laval oferecem energia de Ardium | RUÍNA, FÉ | Geotermia → lenta | Aceitar → energia, Marcas e mutações |
| 29 | Faíscas descartadas viram manchas de poluição | RUÍNA | Reciclar → pesquisa | Enterrar → mancha que se espalha |
| 30 | Os ex-céu desprezam o "Raso" | DESIG, UMBRA | Festival misto → leva tempo | Separar bairros → paz frágil |
| 31 | Querem ligar uma relíquia instável na praça | FÉ | Estudar antes → atraso | Ligar → bônus e risco de acidente |
| 32 | Boatos de que a sua vila é perigosa | GOV, FUMO | Portas abertas → custo | Fechar-se → isolamento |
| 33 | A vila sem energia põe gente para pedalar em turnos | — | Festa e voluntariado → menos energia, mais ânimo | Turno obrigatório → energia estável, Concentração de Poder sobe e vem greve |
| 34 | Morreu o líder de uma vila em Coroa | GOV | Convocar uma assembleia → você perde controle, a vila fica estável | Disputar com o pretendente → rápido, mas gera ressentimento ou racha |

---

## 14. Direção visual (art-director)

**Estilo: decidido em 08/12** e registrado em `design/art/direcao-visual.md`. A linha D20 da §1 ainda diz "a decidir" e foi mantida como estava. Paletas e detalhes abaixo são Proposta.

### 14.1 Estilo
| Item | Valor |
|---|---|
| Estilo | **HD pixel art**: o mundo em pixel art, com luz, sombra e texto em alta resolução por cima |
| Clima | O de **Kynseed** (sem copiar) |
| Tiles | **32 px**, com detalhes em 16 px |
| Personagens | **32×48 px**, em camadas (corpo, roupa, cabelo, acessório, enxerto) |
| Tela base | **640×360**, ampliada em escala inteira (3× em 1080p, 6× em 4K) |
| Luz, sombra e texto | Em HD, sem pixelar |
| Contorno | Seletivo: só em quem interage (Proposta) |
| IA | Para conceito e rascunho (Nano Banana para conceito, PixelLab para pixel). O asset final passa por limpeza no Aseprite. Calcule de 30 a 50% do tempo de arte nisso |

> **Mudou na 0.7:** a versão 0.6 falava em tiles de 16×16 e personagens de ~16×28. Isso está superado.

### 14.2 Paletas dos povos (Proposta)
Os povos usam o mesmo corpo base e se distinguem por silhueta, paleta e material.

| Povo | Paleta | Marca visual |
|---|---|---|
| **Solenne** | Marfim, ouro e celeste | Auréola de espelho nas costas |
| **Terra** (Riverfield) | Ocre, oliva e terracota | Chapéu largo e remendos |
| **Laval** (Caldera) | Pele pálida, cobre e brasa | Óculos na testa e tatuagens de cinza |
| **Fumara** | O visual de Solenne "apodrecido": ouro sujo e fuligem | Respirador. Sai quase de graça |
| **Volantes** | Turquesa e magenta | Mochila enorme e asa dobrável |

### 14.3 Cores de sistema (cada uma significa uma coisa só)
| Significado | Cor |
|---|---|
| Umbra | #2B3555 |
| Strata | violeta-pérola #B9A6E0 e ciano #6FF2E8 |
| Regeneração | #9CFF6B |
| Ardium | verde-ácido #B5D334 |
| Fumara | brasa #D9572B |

### 14.4 Momentos visuais
- **A Umbra:** a silhueta enorme das ilhas projetada como uma camada de luz que escurece e se move pelo mapa, anunciada por pássaros que fogem. É o grande momento do ano. Precisa de uma opção de intensidade para acessibilidade.
- **A poluição:** pontilhado de fuligem e troca de paleta por célula da grade. **A limpeza é mais bonita que a sujeira**, com brotos, cor voltando em ondas e partículas verdes.
- **Solenne (D28):** ouro e espelho por fora, verde de estufa por dentro (§4.7).
- **Arquitetura de cada lugar:** §4.5.

### 14.5 Referências
| Referência | O que pegar |
|---|---|
| Kynseed | O clima geral de vila e de tempo em anos |
| Terra Nil | Limpar é o espetáculo |
| Eastward | Luz 2D sobre pixel art |
| Ghibli (Nausicaä, Castelo no Céu) | Máquinas artesanais, reino belo e vazio |
| Arte de Numenera | Só a sensação de escala e estranheza, sem nenhum elemento deles |

### 14.6 Risco: parecer com Solarpunk (2025)
O jogo Solarpunk (2025) já tem ilhas flutuantes. Para não parecer igual:
- mostrar Solenne **de baixo e como ameaça** (ouro frio e espelho, quase nenhum verde por fora);
- o jogo acontece **na terra**;
- o verde de estufa de Solenne (D28) só aparece por dentro, para quem sobe.

---

## 15. Produção e riscos (producer)

**Proposta.** O plano detalhado está em `production/plano-de-implementacao.md`. A tabela de versões está na §3.1.

### 15.1 Avaliação honesta
- O conjunto completo é possível, mas não como primeiro jogo de um dev solo.
- A IA acelera código e texto. Ela não acelera o game feel do combate, o balanceamento nem a consistência da arte.
- Estimativa: **2 a 3 anos para a V1 recortada** e de 3 a 5 anos para tudo. É uma faixa, não uma promessa.
- O recorte da V1 (D24, D27: sem final, duas vilas, só solo) ajuda muito.

**Ajustes no roadmap:** a Fase 5 ("gerações") vira **sucessão de caídos e nova geração de moradores**, e o combate entra na Fase 2.

### 15.2 Board e comunidade
**Ferramentas (D15):** Miro para a visão e as conexões, Trello para as tarefas, GitHub para o projeto, Instagram para a comunidade.

**Frames do Miro (Proposta):** 1. Visão e pilares · 2. Mapa de versões · 3. Decisões · 4. Perguntas em aberto · 5. Backlog por sistema · 6. Pedidos da comunidade · 7. Votações do Instagram · 8. Geladeira (boas ideias para depois) · 9. Em andamento (máximo 3) · 10. Feito / publicado.

**Fluxo de uma ideia da comunidade:**
1. Ela chega como pedido.
2. Na triagem semanal, recebe notas de pilares (0 a 3), custo (P/M/G) e versão-alvo.
3. **Só o Giovanni aprova.**
4. Aprovada, vira tarefa.
5. Feita, vira um post creditando a comunidade.

**Regras para as votações:**
- Vota-se **sabor, não sistema**: nomes, visual, a próxima origem, um inimigo. "Adicionar PvP" não vai a voto.
- Todas as opções já são pré-aprovadas.
- No máximo 1 votação que gera trabalho por marco de 4 a 8 semanas.
- Os nomes passam por checagem de PT/EN e de marcas antes de ir a voto.
- O canon e os pilares não vão a voto.
- Todo resultado vira um post de "virou isto".

### 15.3 Riscos principais
| # | Risco | Como reduzir |
|---|---|---|
| 1 | **Largura de conteúdo:** cada povo pede arte, inimigos, diálogos e economia | Um povo novo só entra quando o anterior estiver fechado. A D27 já cortou para duas vilas |
| 2 | **Co-op** com vila persistente e IA assumindo os personagens. Combate em rede é bem mais difícil do que construção em rede | Fica depois da V1 (D5), mas o código já nasce pensado para ele |
| 3 | **Combate sem graça**: é um ofício à parte | Melhor pequeno e bom |
| 4 | **Simulação chata ou caótica** | Ferramentas de debug e o ritmo dos problemas (§13.2) |
| 5 | **Sistemas sociais demais** (responsáveis, Confiança, Concentração, Acordos, 34 problemas) | Começar com os 8 do protótipo e só um medidor visível por vez |
| 6 | **Jurídico:** Numenera e outros jogos com ilhas flutuantes | Nomes próprios, nada de termos da MCG, Solenne vista de baixo |
| 7 | **Bilíngue** | Barato se começar agora (todo texto com chave desde o primeiro texto na tela) e caro se ficar para depois |
| 8 | **Burnout** | Marcos de 4 a 8 semanas, cada um com um post |

---

## 16. Perguntas em aberto

Todas as perguntas P1 a P13 foram respondidas em 10/12 (D49–D60). Nenhuma pergunta de mundo está aberta agora.


### O que querem dizer os termos que confundiram
- **Dados ou determinístico:** em jogos de mesa (como Numenera), joga-se um dado para saber se uma ação dá certo. "Determinístico" quer dizer que o jogo **não sorteia** o sucesso: se você tem a força ou a ferramenta, funciona. Você escolheu determinístico (D16).
- **Achados:** é o nome da experiência (XP) deste jogo. Você ganha Achados ao **descobrir** coisas (ler uma ruína, levar uma relíquia para a vila, identificar algo, limpar uma área, cumprir o objetivo da origem), e não ao matar. Com eles, ou o personagem evolui, ou você **ensina** um morador e a habilidade fica na vila para sempre. Se morrer sem ensinar, perde metade (D18).
- **Narrador / ritmo dos problemas:** não é alguém que fala no jogo. É a dificuldade: com que frequência e força os problemas chegam (D33, §13.2).
- **Conquistar à força com custo:** você pode tomar Riverfield com armas. É mais rápido do que convencer, mas depois os moradores trabalham mal, fogem ou se revoltam (D31).
- **Pardais:** os jovens rebeldes de Solenne. Ficam para depois da V1 (D32).
- **A pergunta da Lazara** já foi respondida: máquina dos Strata, sem magia, cada volta custa uma memória (D19).
- **O ciclo do reino** já foi decidido: Solenne é levada pelos ventos (D22).

---

## 17. Contradições resolvidas

| Antes | Agora |
|---|---|
| Um herói único com campanha em atos (0.1) | Sucessão de caídos. O herói virou a origem 1 |
| "Vigia de Velas" × guarda | Guarda das Velas-Espelho |
| Finais fixos (0.1) | Estados do mundo, que duram e são reversíveis (§5.4), dentro de uma história principal com finais a detalhar (D23) |
| O reino volta a cada geração; "os seus netos" | O reino volta uma vez por ano (D14); "os próximos caídos" |
| Cada amigo com uma vila (doc 02) | Uma vila só, no host (D5), depois da V1 |
| Os Laval "forjaram" os Núcleos | Os Laval **reacenderam** os Núcleos, que são dos Strata |
| "Três povos", com várias facções soltas | 3 povos vivos + 1 facção (Fumara) + 1 guilda (Volantes) + os Strata (extintos) |
| Nomes misturados (Fornalha/Ignis, Brasálio/Ardium, Andorinhas/Volantes, a Sombra/Umbra) | Um conjunto único (§4.1) |
| GDD 2024 em terceira pessoa | Fica 2D vista de cima (Projeto Semente). Do GDD ficam os povos, os robôs, os mercenários, o totem (Gnomon) e as decisões que influenciam o mundo |
| Três reservas e trilha de dano (0.4) | Vida normal (D17) + Fôlego como Proposta |
| **Novo na 0.7:** D2 "sem penalidade" × D30 "o novo não manda em nada" | Valem juntas: a vila não perde nada; o novo caído só precisa de tempo para ganhar o seu lugar (§10.1) |
| **Novo na 0.7:** §17 antigo "Arcos do mundo, no lugar de atos e finais" × D23 | Existe história principal com fim (D23). Os arcos viraram estados do mundo dentro dela (§5.4). Os atos são só esqueleto possível (§5.3) |
| **Novo na 0.7:** ideias "a história é da vila, em 3 atos" (H1) × resposta do Giovanni | Recusado. Fica a história principal de D23, e os 3 atos como Proposta |
| **Novo na 0.7:** Legitimidade 0–100 × D30 | Responsáveis por lugar (§9.2). A Legitimidade saiu |
| **Novo na 0.7:** tiles de 16 px (0.6) × decisão de 08/12 | HD pixel art com tiles de 32 px, personagens de 32×48 (§14) |
| **Novo na 0.7:** D8 (talvez Vale Úmido) × D27 | V1 só com Riverfield e Caldera, além da sua vila. Vale Úmido, Rizoma e Prospera depois (a própria linha D8 já anota isso) |
| **Novo na 0.7:** ideias "Pardais na V1, no Cais" × D32 | Pardais e Kesta depois da V1 |
| **Novo na 0.7:** ideias "4 finais, 2 na V1" × D24 | Nenhum final na V1. Os finais são Proposta para depois |
| **Novo na 0.7:** tabela de produção com co-op, 3 vilas, Lazara e rei na V1 × D5, D24, D27 | Tabela refeita (§3) |
| **Novo na 0.7:** "sucessão: herdeiro ou escolhido pela vila" (ideias) × D2/D30 | O caído nunca herda cargos. A pergunta passou a ser quem dos moradores segura a vila (§9.4) |
| **Novo na 0.7:** "Instabilidade tira Juízo", "moradores perdem Juízo" × D17 | Juízo saiu junto com as três reservas. Agora é vida ou Fôlego, ou ânimo no caso dos moradores |
| **Novo na 0.7.1:** dinheiro em vários pontos (Tobias "aceitou dinheiro", mercenários "pagos", salário na Prospera, cotas "compradas", "crédito e juros", "preços combinados", tesoureiro, "vender barato") × D35 | Não existe dinheiro. Tudo virou troca, favor, combustível, peças ou energia. Os problemas da categoria "capitalismo" continuam, como monopólio de troca, dívida de favores e cartel de rotas (§4A.5) |
| **Novo na 0.7.1:** Solenne e Caldera tratadas como lugares onde se entra comerciando ou subindo (§4.3, §5.5) × D37 | As duas são fechadas, com controle de natalidade e entrada difícil. O Cais dos Volantes (D21) e a Boca de Caldera continuam abertos para troca. Morar lá dentro exige o processo de entrada (§4A.2, §4A.3) |

---

## 18. Atualizar outros documentos e fontes

### 18.1 Atualizar outros documentos
| Documento | O que mudar |
|---|---|
| `projeto-semente/01-visao.md` | Marcar "História do mundo" como em andamento. Na fórmula, acrescentar State of Decay, Numenera e Kynseed |
| `projeto-semente/02-tema-legado-e-referencias.md` | Item 2 ("Gerações"): trocar por **sucessão de caídos + nova geração de moradores**. Item 6: **uma vila só no co-op**, depois da V1 |
| `projeto-semente/06-roadmap.md` | A Fase 2 ganha combate e sucessão mínima. A Fase 5 vira "sucessão, responsáveis e herança" |
| GDD 2024, Módulo 13 | Colar a premissa da §2 depois da aprovação |
| `narrativa/historia-3-fases-ideias.md` | Marcar como absorvido pela 0.7 (o que foi aprovado está aqui) |
| `narrativa/mundo-tabelas.xlsx` | Personagens (§6), 34 problemas (§13.4), perguntas P4, P7, P8 e P9 |
| `design/art/direcao-visual.md` | Conferir se as paletas dos povos e as cores de sistema (§14) estão lá |
| Tabela D na §1 | Se o Giovanni confirmar, atualizar D20 para o HD pixel art (P9) |

### 18.2 Fontes da pesquisa
- Reator natural de Oklo: [Wikipedia](https://en.wikipedia.org/wiki/Natural_nuclear_fission_reactor), [Scientific American](https://www.scientificamerican.com/article/ancient-nuclear-reactor/)
- Larderello: [Wikipedia](https://en.wikipedia.org/wiki/Larderello), [Power Technology](https://www.power-technology.com/features/oldest-geothermal-plant-larderello/)
- Feldheim: [deutschland.de](https://www.deutschland.de/en/topic/environment/energy-transition/powerful-village), [RMI](https://rmi.org/resources/blog_2014_02_19_renewables_power_a_rural_german_village/)
- Samsø: [Scientific American](https://www.scientificamerican.com/article/samso-attempts-100-percent-renewable-power/), [UNFCCC](https://unfccc.int/ar/node/307070)
- Torres de vento persas: [Wikipedia (Badgir)](https://en.wikipedia.com/wiki/Badgir), [The World](https://theworld.org/stories/2022/09/14/long-electricity-wind-catchers-persia-kept-residents-cool-climate-conscious)
- William Kamkwamba: [Britannica](https://www.britannica.com/biography/William-Kamkwamba)
- Pisos que geram energia com os passos: placas da **Pavegen** (citadas nas ideias de 09/12, sem link; falta conferir e pôr o link)
- Pista de dança que gera energia: **Club WATT**, Roterdã, 2008 (citado nas ideias de 09/12, sem link; falta conferir e pôr o link)
- Numenera e o sistema: [Wikipedia](https://en.wikipedia.org/wiki/Numenera), [Monte Cook Games: artigo sobre relíquias e descobertas](https://www.montecookgames.com/cyphers-oddities-artifacts-and-discoveries/), [resumo de regras (The Alexandrian)](https://thealexandrian.net/wordpress/34955/roleplaying-games/numenera-system-cheat-sheet-draft-version)
- Licença da MCG: [licença aberta da MCG, FAQ](https://col.montecookgames.com/faq/), [Política de uso por fãs](https://montecookgames.com/fan-support/fan-use-policy/)
- Solarpunk (2025): [Steam](https://store.steampowered.com/app/1805110/Solarpunk/), [PC Gamer](https://www.pcgamer.com/enough-cyberpunkits-solarpunks-time-to-shine)
- Literatura solarpunk: a primeira antologia do gênero é brasileira, *Solarpunk: Histórias ecológicas e fantásticas em um mundo sustentável* (org. Gerson Lodi-Ribeiro, 2012). [Goodreads](https://www.goodreads.com/book/show/31366795)
- Mecânicas citadas como referência (sem copiar conteúdo): RimWorld, Going Medieval, Against the Storm, Frostpunk, Banished, Kenshi, Dwarf Fortress, Civilization, Crusader Kings, Stardew Valley, Necesse, State of Decay, Watch Dogs: Legion, Kynseed, Terra Nil, Eastward
