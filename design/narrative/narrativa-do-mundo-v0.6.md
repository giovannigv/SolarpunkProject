# Narrativa e design do mundo — versão 0.6

> **Status:** Provisório. Só a §1 é canon, porque são decisões do próprio Giovanni.
> **Data:** 07/12/2026
> **Quem trabalhou:** narrative-director (estrutura, temas, consolidação), world-builder (mundo, contradições, linha do tempo, nomes), game-designer com systems-designer e economy-designer (loop, sistema de personagem, combate, poluição), art-director (direção visual) e producer (escopo, versões, board). Todos seguiram as definições de `.claude/agents/`.
> **Fontes do projeto:** GDD_SolarPunk (2024), mini documento "SolarPunk" (Riverfield / Velha Tumis), `projeto-semente/00–06`, e as mensagens do Giovanni de 07/12.
> **0.5 (07/12, 17h):** entram as respostas do Giovanni (D16–D21 e mudanças em D5, D8, D10, D13, D14). Tabelas completas em `mundo-tabelas.xlsx` e mapa visual no Miro.
> **0.6 (09/12, 12h30):** entram as respostas do Giovanni às perguntas H (D23–D30). Detalhes e propostas em `historia-3-fases-ideias.md` §11.
> **Substitui:** as versões 0.1 a 0.3. As contradições entre elas foram resolvidas aqui (ver §22).
> **Nomes:** em todo o documento uso o conjunto de nomes recomendado na §3. Todos são provisórios e fáceis de trocar.

---

## 1. Decisões do Giovanni (canon)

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
| D20 | **Arte:** pixel art de 32 px ou ilustrado, a decidir com testes do que a IA acerta. |
| D21 | **Solenne já é visitável na primeira versão** (o Cais dos Volantes), além da Umbra e da silhueta. |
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

**Decisões herdadas do Projeto Semente que continuam valendo:** Godot 4.7.2 com GDScript, 2D vista de cima, PC/Steam, dev solo com IA, devlog no Instagram com votações e os três pilares:
1. Tudo que você faz deixa marca.
2. Regenerar é mais forte que destruir.
3. Juntos vamos mais longe.

---

## 2. O jogo em uma página

**Premissa:** num futuro muito distante, sobre as ruínas de civilizações esquecidas, um reino flutuante colhe a luz do sol e deixa na sombra as vilas por onde passa. Você é alguém que saiu de lá, por vontade própria ou não. Chega sem nada, funda uma vila, atrai gente, estuda relíquias e decide o que fazer com o céu: voltar, mudá-lo, reinar sobre ele ou derrubá-lo. Quando o seu personagem morre, outro cai, e a vila continua.

**Tema central:** *energia limpa não é o mesmo que energia justa.* Solenne não polui nada e, mesmo assim, destrói, porque tira a luz de quem está embaixo. O jogo pergunta **de quem é o sol**.

**Temas de apoio:**
- **Todo império vira ruína para o próximo** (as camadas de Numenera). Solenne é a camada de agora. A sua vila pode ser a próxima.
- **Poluir é emprestar do futuro.** Dá resultado rápido e cobra depois.
- **Quem sofre a sombra pode lançar a sua.** Subir ao topo não significa ser melhor.
- **O que não é ensinado se perde.** O conhecimento passa de caído para caído pela vila.
- **Ninguém é autossuficiente.** O reino arrogante depende, em segredo, do chão.

**Tom:** aventura no meio-termo, com humor, calor humano e perigo real. A natureza bonita está ao lado de ruínas estranhas. Referências de tom: Nausicaä, Eastward e a sensação de descoberta de Numenera.

**Fórmula:** *a vila de Necesse/Stardew + a comunidade e as expedições de State of Decay + as camadas e as relíquias de Numenera + a regeneração de Terra Nil.*

---

## 3. Nomes (PT/EN, todos provisórios)

Critério: mesma grafia nas duas línguas, pronunciável, sem conflito óbvio com outros jogos e sem nenhum termo da Monte Cook Games. Os conflitos foram checados de memória, então vale uma busca antes de fechar.

| O quê | Recomendado | Alternativas | Observação |
|---|---|---|---|
| Reino do céu | **Solenne** | Helion, Alteria | "Sol" + "solene". Helion é nome de uma empresa de fusão |
| O mundo | **em aberto** (Pangea recusado) | Verdigris, Ulterra, Quimera, Orrery | Verdigris é a pátina verde que nasce no cobre velho: tecnologia antiga virando natureza |
| Facção do fóssil | **Fumara** | Carbona, Ignis | Ignis é personagem de FF XV. "Fumara" ecoa fumaça e fumarola |
| Pedra radioativa | **Ardium** | Oklite, Brasium | De "arder". Oklite homenageia Oklo |
| Comerciantes do céu | **Volantes** | Ventanos | O mesmo nome em EN |
| Civilizações antigas | **os Strata** | Lamina, Sedima | Camadas, como na geologia. Evitar "Aeon" (lembra Numenera) |
| A sombra do reino | **a Umbra** | Eclipse | Termo da astronomia. Penumbra é nome de uma série de terror |
| Monumento da paz | **Gnomon** | Meridiana | Peça do relógio de sol. Sem acento nas duas línguas |
| A Necromante | **Lazara** | Revena | O título se traduz; o nome não muda |
| Bebida que faz renascer | **Rediva** | Nectara | Do latim *rediviva*, "a que revive" |
| Povo subterrâneo | **Laval** | — | Mantido |
| Vila inicial / região | **Riverfield / Old Tumis** | — | Do mini documento. "Velha Tumis" em PT |
| Velas coletoras | **Velas-Espelho / Mirror-Sails** | — | Traduz bem |

O conjunto forma um eixo simples: **a luz (Solenne) contra a fumaça (Fumara)**, com a Umbra que a própria luz projeta.

---

## 4. Regras do mundo

### 4.1 Pangea e os Strata
- O mundo (nome em aberto) é a Terra, muito tempo no futuro. **Pelo menos três civilizações (os Strata) já subiram e caíram.** Cada uma caiu por excesso, de energia ou de controle.
- A tecnologia dos Strata **funciona e ninguém de hoje a entende**. Todo mundo usa coisas que não sabe construir.
- Restos dos Strata: os **Núcleos** que mantêm Solenne no ar, o **Coração Adormecido** dos Laval, o **Gnomon** e a máquina da **Necromante Lazara**.
- A exposição a relíquias, ao Ardium e a enxertos mal feitos causa **mutações**.
- **Visual:** a arquitetura dos Strata tem geometria limpa e impossível, numa escala gigante, e o jogador nunca vê uma peça inteira.

### 4.2 Como Solenne flutua e por que destrói
- As ilhas ficam no ar por **câmaras aquecidas pelo sol** e pelos **Núcleos**. Os Laval **reacenderam** os Núcleos com o seu calor no passado, mas não sabem fabricá-los.
- As **Velas-Espelho** concentram a luz e projetam no chão **a Umbra**. Onde ela demora, as plantas morrem, os painéis param e a vila esfria.
- **O segredo (escondido):** os Núcleos estão morrendo e **não podem ser consertados, só substituídos**. Quanto mais fracos ficam, mais luz pedem e mais tempo a Umbra fica parada.

### 4.3 O ciclo anual (D14)
Há três modelos possíveis:

| Modelo | Prós | Contras |
|---|---|---|
| A. Segundo sol (dá a volta no planeta) | Previsível e fácil de programar | Rígido. A rota nunca muda e a Fumara perde peso |
| **B. Migra com os ventos + resquício de rito (recomendado)** | Física crível. Os Núcleos fracos e a fuligem desviam a rota, e prever os ventos vira pesquisa da vila | Precisa de um sistema simples de previsão |
| C. Peregrinação ritual | Liga direto ao Gnomon | Por que um reino arrogante seguiria um rito? |

**Decidido (D22): modelo B.** Na prática: Solenne segue correntes de vento sazonais e chega numa *janela* do ano. O antigo **Pacto da Rota Justa**, gravado no Gnomon, dizia onde o reino podia parar e por quanto tempo. É um rito esquecido sobre uma física real.

---

## 5. Povos e facções

### Solenne — o reino do céu
- **Conceito:** arquipélago flutuante, isolado e arrogante, que vive de sol e de vento.
- **Sociedade:** não gosta de se relacionar com ninguém. Chama a terra de "o Raso" e quem mora nela de gente de segunda. Acredita ser o povo mais limpo do mundo e não acha que a Umbra seja culpa sua.
- **Governo:** o **Conselho do Zênite**, uma aristocracia que decide a rota.
- **Hipocrisia:** depende em segredo do chão, de onde vêm comida fresca, metais, água pura e minério dos Laval.
- **Para o jogador:** é a origem de todos os caídos, o destino possível, a coroa possível e "as verdades daquele sistema" para descobrir.

### Fumara — a facção do fóssil (dentro de Solenne)
- **Conceito:** engenheiros e nobres que querem queimar carvão, petróleo e gás para manter o reino no ar.
- **A lógica que seduz:** "Ar quente sobe. Queimando, flutuamos sem depender do sol e sem ficar parados sobre ninguém." Eles se vendem como a solução **para a própria Umbra**. **E têm razão num ponto:** os Núcleos estão mesmo morrendo.
- **O que escondem:** precisam minerar a terra e comprar dos Laval. A fuligem cobre as Velas-Espelho e reduz a energia solar, o que aumenta a dependência do fogo (uma espiral). O calor cria tempestades acima das nuvens.
- **Se vencer:** as ilhas, mais pesadas e sem sol, **caem**, a sociedade lá de cima morre e a terra é envenenada (a ideia original do Giovanni). O jogo continua no mundo que sobrou.
- **Como age:** célula conspiratória com patronos. Paga mercenários para sabotar vilas e abrir poços.
- **Para o jogador:** é o caminho de "trazer a escuridão". A fumaça dela **é poluição na grade ecológica**.

### Povo da Terra — Riverfield e Old Tumis
- **Conceito (do mini documento):** gente humilde, que aceita ajuda e vive simples. Pequenos computadores gerenciam a energia do rio e dos moinhos.
- **Riverfield:** vila sem nada de especial, mas estratégica. Gera muita energia e é o principal porto da região baixa de Old Tumis. Por isso a Umbra passa por lá, e por isso a Fumara cobiça o subsolo dela.
- **Inspiração real:** Feldheim (Alemanha), com rede própria, eólica, solar e biogás; e Samsø (Dinamarca), onde os agricultores viraram donos das turbinas. O valor deles é **energia comunitária**.
- **Culturas regionais** (do mesmo povo): Deserto, Costa e Floresta (§16).
- **Para o jogador:** o primeiro chão, a fonte de vizinhos, saberes e refugiados.

### Laval — o povo do subsolo (humanos)
- **Conceito:** cidade de vapor, geotermia e lava. São muito trabalhadores e têm tecnologia forte.
- **A encruzilhada:** estão a um passo de queimar o carbono das camadas profundas e de usar o **Ardium**.
- **O Coração Adormecido:** inspirado no reator nuclear natural de Oklo (Gabão). Ali, há uns 2 bilhões de anos, a água subterrânea entrava no minério de urânio, a fissão começava, a água fervia, a reação parava e a água voltava, num ciclo que pulsava sozinho. Os Laval acharam algo assim e não entendem como funciona. É bom e ruim ao mesmo tempo.
- **Inspiração real:** Larderello (Itália), onde o vapor da terra acendeu as primeiras lâmpadas geotérmicas da história, em 1904.
- **História:** reacenderam os Núcleos de Solenne e foram apagados da memória do céu e excluídos do Pacto. Daí vem o ressentimento. **Do GDD:** construíram robôs para atacar o céu, e mercenários os desviaram, de modo que os robôs atacam todos.
- **Para o jogador:** a grande escolha de energia do mundo: geotermia limpa, carvão ou Ardium.

### Volantes — os comerciantes
- **Conceito:** aeronautas mercadores entre o céu e o chão. Uma guilda de contratos, neutra por interesse.
- **Por que existem:** o reino depende de baixo e não admite. Lá em cima, os Volantes são malvistos e indispensáveis.
- **Para o jogador:** são um caminho de subida, de comércio e de espionagem, além de uma origem. São os únicos que falam com todos, e a Fumara os infiltra. Talvez a paz venha deles, e não dos governantes.

### Inimigos (alinhados ao GDD)
- **Robôs Laval desviados:** ameaça para todos.
- **Mercenários:** pagos pela Fumara.
- **Monstros:** fauna mutada pela poluição e pelo Ardium. A poluição dá origem aos monstros.
- **Guardas territoriais:** bloqueiam a passagem até você ter influência.

---

## 6. Linha do tempo

| Quando | Evento | O jogador… |
|---|---|---|
| Éons antes | As eras dos Strata sobem e caem | descobre por fragmentos |
| Muito antes | Os Laval reacendem os Núcleos e nasce Solenne. O Pacto da Rota Justa é gravado no Gnomon | descobre |
| Séculos | Os Laval são apagados da história do céu e o Pacto é esquecido | descobre |
| Décadas | Os Núcleos enfraquecem, a rota desvia e a Umbra demora mais | não sabe (revelado tarde) |
| Anos | Os Laval acham o Coração e o Ardium. Os robôs são desviados | descobre |
| Meses | A Fumara compra combustível em segredo | descobre (pela origem 1) |
| Ano 1 | O primeiro caído, um guarda das Velas-Espelho, cai perto de Riverfield | sabe |
| Verdade final | Os Núcleos só podem ser substituídos | não sabe (é o grande mistério) |

---

## 7. O caído

### 7.1 A frase do caído
Cada personagem é uma frase: **"Sou um(a) [Jeito] [Ofício] que [Origem]."** (Inspiração: Numenera, com a nossa própria gramática.)
- **Jeitos (6 a 8):** Teimoso, Curioso, Gentil, Astuto, Bruto, Sonhador…
- **Ofícios (4):** Lutador, Inventor, Andarilho, Falante.
- **Origens (15):** abaixo.

Isso gera centenas de combinações, no espírito de Watch Dogs: Legion. "Começar sem nada" vale para o equipamento: a origem dá **conhecimento e motivo**.

### 7.2 As 15 origens
| # | Origem | Começa com | Objetivo sugerido |
|---|---|---|---|
| 1 | **Guarda das Velas empurrado** (sempre o 1º personagem, é o tutorial) | Treino de combate | Descobrir quem o traiu |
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
| 13 | Devedor vendido | Nada | Pagar a dívida ou fugir dela |
| 14 | Mutado escondido | Uma mutação instável | Entender o que ele é |
| 15 | Filho de uma ilha caída | Ódio do Conselho | Vingança ou perdão |

Cumprir o objetivo da origem rende **Achados** (§9) e permite **aposentar** o personagem na vila como especialista.

---

## 8. O loop principal

| Escala | O que o jogador faz | Recompensa |
|---|---|---|
| **30 segundos** | Mover, golpear, esquivar, coletar, plantar. Decidir se gasta **Empenho** ou queima uma **Faísca** | O golpe entra, a planta brota |
| **Uma vida** (várias expedições de 10 a 15 min) | Sair da vila, explorar uma ruína dos Strata, voltar com saque e Achados, e decidir entre crescer você mesmo ou **ensinar à vila** | O objetivo da origem; a vila cresce |
| **A vila ao longo dos anos** | Construir, pesquisar relíquias, regenerar a grade. Uma vez por ano, Solenne passa, trazendo a Umbra, os Volantes e a chance de subir | O mapa fica verde e a Crônica registra |

### Sucessão
- Quando o personagem morre ou se aposenta, a vila oferece **3 caídos** com frases sorteadas e você escolhe um.
- A vila **persiste**: construções, moradores, pesquisa, poluição e reputação com cada povo.
- **De onde vêm os moradores:** a maioria são refugiados da Umbra, e o reino, sem querer, enche a sua vila. Também vêm Volantes aposentados, Laval exilados, desertores de Solenne e os seus caídos anteriores.

### Co-op (D5)
- Uma vila só, no host (arquitetura do doc 03: host autoritativo, comandos).
- Cada jogador tem o seu caído. Quem sai do jogo vira morador controlado pela IA, e quem volta retoma o personagem (padrão de State of Decay).
- Os Achados ensinados vão para o **fundo comum da vila**. Ensinar é o gesto co-op por excelência (pilar 3).
- Um personagem derrubado fica 30 s no chão e pode ser reerguido por um aliado.

---

## 9. Sistema de personagem (adaptado do Numenera Core Book)

**Sobre a fonte:** trabalhei com resumos públicos do sistema (o Cypher System do Numenera Core Book), não com o livro. Se você tiver o Core Book, pode me indicar capítulos e eu refino. **Atenção jurídica:** a licença aberta da Monte Cook Games (Cypher Open License) **não cobre Numenera**, nem os nomes e as marcas deles. Regras de jogo, em si, não têm dono, mas textos, termos e a marca têm. Por isso, **todos os nomes abaixo são nossos**, e não usamos "cypher/cifra", "Nono Mundo" nem palavras parecidas.

| Ideia de mesa | Nosso nome | Como fica em tempo real |
|---|---|---|
| Três reservas que são vida e "mana" ao mesmo tempo | **Fôlego / Reflexo / Juízo** | Três barras. Cada habilidade custa de uma delas. Corte e veneno tiram Fôlego, queda e atordoamento tiram Reflexo, e a Umbra, o medo e as relíquias instáveis tiram Juízo |
| Esforço para facilitar | **Empenho** | Segurar o botão por 1, 2 ou 3 estágios. Cada estágio custa da reserva e reduz 1 Grau de dificuldade. Vale para atacar, arrombar, colher e convencer |
| Vantagem que barateia | **Jeito** | Desconto fixo por estágio. É a principal progressão do personagem |
| Dificuldade de 0 a 10 | **Grau** | Fechaduras, inimigos, conversas e máquinas mostram o Grau (pips). Não há dados: o acaso fica no saque e nos eventos |
| XP por descoberta | **Achados** | Ler uma ruína, levar uma relíquia para a vila, curar uma área, cumprir a origem. **Matar não dá Achados, só materiais** (pilar 2 em forma de regra) |
| Complicação do mestre em troca de XP | **Reviravolta** | É o diretor de eventos do doc 03. Um cartão que não pausa o jogo: "A tempestade chega mais cedo. Aceitar: +2 Achados." Uma por expedição, no máximo |
| Descanso | **Respiro / Acampamento / Noite na vila** | Três degraus: rápido e arriscado, seguro mas o tempo passa, e completo |
| Trilha de dano | **Inteiro → Abalado → Caído** | Quando uma reserva zera, o dano passa para a próxima, e cada reserva zerada desce um degrau. É como ter "3 vidas dentro de uma" |
| *Não funciona em tempo real* | — | Rolar dados à vista, mestre improvisando, turnos. A conversa vira um teste de Grau com Empenho de Juízo |

> **Atualização 0.5 (D16, D17):** sem dados, e com **vida normal**. As três reservas e a trilha de dano saem. Proposta: vida + uma barra de **Fôlego** para gastar Empenho (P3 na planilha).

**Recomendação de escopo:** o protótipo usa só Fôlego e Empenho. As três reservas, a Reviravolta e a herança entram na demo.

---

## 10. Relíquias, enxertos e mutações

| Tipo | PT / EN | O que é | Regra |
|---|---|---|---|
| Uso único | **Faísca / Spark** | Aparelho poderoso dos Strata que queima ao ser usado | Você só carrega 2 a 4 (a **Carga**). Acima disso vem a **Instabilidade**: efeitos colaterais, dano no Juízo e uma mancha de poluição. Isso obriga a usar, e não a guardar |
| Reutilizável | **Engenho / Engine** | Funciona várias vezes e pode quebrar | Cada uso tem um risco de **Desgaste**. Estudar o engenho na vila antes que ele quebre gera pesquisa |
| No corpo | **Enxerto / Graft** | Relíquia instalada no corpo | Dá uma habilidade permanente *para aquele personagem*. Fica no túmulo quando ele morre e pode ser recuperada e reinstalada por cirurgia na vila |
| Mutação | **Marca / Mark** | Efeito da poluição, do Ardium ou de um enxerto mal feito | Dá poder e cobra um custo (saúde, relação com os moradores) |
| Sem uso claro | **Curio** | Curiosidade dos Strata | Alimenta a pesquisa da vila e a lore |

O sistema liga **combate, exploração e pesquisa**. Também dá à poluição um lado "útil" e perigoso: as Marcas.

---

## 11. Combate, coleta e economia

- **A vila consome por dia** comida, remédio, materiais e energia. **As expedições trazem recursos**, com uma mochila limitada (State of Decay).
- **Combate defensivo, com a regeneração rendendo mais (recomendado):**
  - Os monstros são fauna mutada. Matar dá **material contaminado**, que rende rápido mas precisa ser limpo na vila.
  - **Purificar o ninho** custa Empenho e tempo, rende Achados e faz a área parar de gerar monstros.
  - Colher de seres vivos (tosquiar, ordenhar, colher) é renovável. Caçar demais derruba a `biodiversidade` da grade.
  - Resultado: o combate continua divertido e **regenerar é mais eficiente a longo prazo** (pilar 2).
- **Escopo do protótipo:** 1 ou 2 armas e 3 inimigos, bem-feitos.

---

## 12. Poluição (D12)

**É a tentação do jogo.** Máquinas fósseis, de Ardium ou de forja rendem de 2 a 3 vezes mais *agora* e emitem `poluição` na célula, que se espalha pela grade do doc 03.

| Prazo | No sistema | Na história |
|---|---|---|
| Dias | A fuligem nos painéis e nas Velas reduz a `luz` e a energia solar | Quem começa no fóssil fica preso nele (a espiral da Fumara) |
| Estações | Solo e rio contaminados, chuva ácida, colheitas fracas | Moradores adoecem (perdem Juízo), ficam infelizes e vão embora |
| Anos | Fauna mutada e ninhos | Os monstros ganham uma origem |
| Caídos seguintes | A poluição persiste e se limpa devagar | Os próximos herdam o que você sujou (pilar 1) |
| No céu | Nuvens escuras e tempestades | As ilhas perdem sustentação, inclusive a sua, se ela voar |

- **Como a conta chega (recomendado):** pela grade, mais **limiares por região** que disparam Reviravoltas (chuva ácida, migração, ninho). O custo se sente sem virar sermão.
- **Contra a estratégia degenerada** (poluir para farmar monstros): o saque de área poluída é tóxico e custa limpeza, então o lucro líquido tende a zero.
- **Limpeza:** árvores, filtros e brejos. É lenta, mas se espalha sozinha, e é **visualmente mais bonita que a sujeira**.
- **A Crônica registra quem poluiu.**

---

## 13. Morte, renascer e herança

- **Padrão:** morreu, o próximo cai. Sem penalidade para a vila.
- **Túmulo:** fica no lugar da morte, com a mochila e os Enxertos.
- **Diário:** registra mapas e ruínas lidas. O próximo caído recebe isso como **rumores**.
- **Ensinar:** gastar Achados para ensinar um morador cria uma habilidade **permanente da vila**. Os Achados não gastos **perdem metade** na morte, e a outra metade vai para o túmulo. Ensinar antes de morrer é a jogada inteligente.
- **Renascer (raro, ideia do Giovanni):**
  - **Rediva:** bebida feita com ingredientes dos três povos, no máximo uma por ano.
  - **Lazara, a Necromante:** usa uma máquina dos Strata que reconstrói corpos a partir de memórias. Não é magia. Cada volta custa uma memória: uma habilidade, ou um Jeito trocado por outro. **Ninguém volta igual.**
- **Aposentar:** com o objetivo da origem cumprido, o personagem fica na vila como especialista.

---

## 14. Subir a Solenne (e o que fazer lá em cima)

| Caminho | Como | Preço |
|---|---|---|
| Comerciante | Reputação com os Volantes | Lento. Você alimenta o sistema da Umbra |
| Infiltrado | Clandestino numa carga, disfarce | Rápido e arriscado. Lá em cima, você é um fugitivo |
| Convidado | Ter uma relíquia ou um saber raro | Tratado como ferramenta |
| Aliado da Fumara | Oferecer combustível ou terras | Fácil. Alimenta o pior estado do mundo |
| Construtor | Uma máquina voadora feita na vila | O mais difícil e o mais livre |
| A vila sobe | A vila inteira vira ilha (fim de jogo) | Ver §15 |

**Construir para voar** (o pedido original): cada cultura ensina uma peça, e cada falha conta a história.
- **Pipa de carga** (Riverfield): mapeia as correntes de vento.
- **Planador:** desce bem, mas não sobe.
- **Balão solar** (Deserto): sobe, mas para quando a Umbra passa.
- **Motor a vapor** (Laval): pesado demais, mas ensina sobre pressão.

A **máquina final** exige saberes ensinados por todos os povos. Construir é se relacionar. Referência humana: William Kamkwamba, que aos 14 anos, no Malawi, construiu um moinho de vento com sucata a partir de um livro de biblioteca.

**Lá em cima (D4):** ficar e se juntar ao reino; investigar as verdades (os Núcleos, a Fumara, o Pacto); sabotar; negociar; ou tomar a coroa.

---

## 15. A sua vila (D1)

- **Onde:** uma vila nova, fundada perto de Riverfield. Ela é sua, e Riverfield continua sendo vizinha (recomendado, Q7).
- **O que faz:** pesquisa relíquias, inventa máquinas, gera energia, planta, regenera o entorno, comercia e treina os moradores.
- **Destinos possíveis** (são estados do mundo, não finais):
  1. **A segunda ilha do céu:** a vila levanta voo. Aí você decide como ela vai passar sobre os outros: vai lançar Umbra também, ou seguir uma Rota Justa?
  2. **Rei (D10):** tomar Solenne, ou reinar sobre a terra, por diplomacia, comércio ou força. Quem reina passa a lidar com a Umbra, as revoltas e a defesa.
  3. **Capital da terra:** mudar o céu a partir do chão, pelo Pacto, pelo comércio ou pela diplomacia.
- **Onipotente = vilão (D10):** usar um poder dos Strata para dominar tudo. Você comentou a ideia de ele virar o inimigo de um próximo jogo e achou que talvez fosse ruim. Uma alternativa, **dentro do mesmo jogo**: um personagem seu que tome esse caminho vira um **chefe NPC** para os próximos caídos, e o jogador cria o próprio vilão (Q9).
- **Defender a vila:** contra a Fumara, os robôs, a própria Solenne, as revoltas de quem você sombreou, as tempestades e a poluição. A defesa vai de muros e torres a alianças, espiões entre os Volantes e desviar ventos.

---

## 16. Vilas e energias (primeira versão: 3 + Laval, D8)

| Vila | Energia | Referência real | Tensão |
|---|---|---|---|
| **Riverfield** | Rio e moinhos, energia comunitária | Feldheim, Samsø | É porto estratégico e alvo da Fumara |
| **Deserto** | Torres de vento, canais subterrâneos de água, espelhos solares | *Badgir* e *qanats* persas | Sabem fazer espelhos como os do céu e podem ser tentados a imitar o reino |
| **Costa** ou **Floresta** (escolher uma para a V1) | Marés ou biogás e fungos | — | A Costa liga o porto; a Floresta mostra a regeneração |
| **Laval** | Vapor e lava | Larderello, Oklo | Geotermia, carvão ou Ardium |

**Sugestão do producer:** na demo, mostrar "uma de cada" energia já dá variedade.

---

## 17. Arcos do mundo (no lugar de atos e finais)

> **Atualização 0.6:** pela D23 existe uma história principal com fim (depois da V1). Os arcos abaixo continuam valendo como estados do mundo dentro dela.

Como o jogo não tem fim, a história avança por **variáveis do mundo**, e não por capítulos:

| Variável | Sobe quando… | O que se vê |
|---|---|---|
| **Fumaça no céu** | A Fumara avança, os Laval queimam carbono | Nuvens cinza, chuva ácida, tempestades |
| **Fome de Solenne** | Os Núcleos enfraquecem, o tempo passa | A Umbra demora mais |
| **Caminho Laval** | Escolhas do jogador | Geotermia limpa, carvão ou Ardium |
| **Confiança** em cada povo | Ajudar, comerciar, ensinar | Libera saberes, peças, moradores e caminhos de subida |
| **Poder da sua vila** | Crescer, voar, reinar | Novos destinos e novas ameaças |

**Grandes estados possíveis** (persistentes e reversíveis com esforço):
- **Céu vence:** o reino se estabiliza e a terra fica de lado.
- **Laval vence:** o reino é derrubado e os Laval dominam com Ardium.
- **Fumara vence:** o reino cai e a terra é envenenada. O jogo continua, e é um recomeço difícil.
- **Pacto renovado:** o Gnomon é restaurado, a Rota Justa volta e o céu devolve luz.
- **A sua vila reina.**

---

## 18. Direção visual (art-director)

- **Estilo recomendado:** pixel art de **16×16** por tile, tela base de **640×360** (ampliada 3× em 1080p), personagens de ~16×28 px em camadas (corpo, roupa, cabelo, acessório, enxerto). O **contorno** é seletivo: só em quem interage. A IA entra para conceito e rascunho; o asset final passa por limpeza no Aseprite (calcule de 30 a 50% do tempo de arte nisso).
- **Os povos usam o mesmo corpo base** e se distinguem por silhueta, paleta e material:
  - **Solenne:** marfim, ouro e celeste, com uma auréola de espelho nas costas.
  - **Terra:** ocre, oliva e terracota, com chapéu largo e remendos.
  - **Laval:** pele pálida, cobre e brasa, óculos na testa e tatuagens de cinza.
  - **Fumara:** o visual de Solenne "apodrecido": ouro sujo, fuligem e um respirador. Sai quase de graça.
  - **Volantes:** turquesa e magenta, mochila enorme e asa dobrável.
- **A Umbra:** silhueta enorme das ilhas projetada como uma camada de luz que escurece e se move pelo mapa, anunciada por pássaros que fogem. É o grande momento do ano. Precisa de uma opção de intensidade para acessibilidade.
- **A poluição:** pontilhado de fuligem e troca de paleta por célula da grade. **A limpeza é mais bonita que a sujeira**, com brotos, cor voltando em ondas e partículas verdes.
- **Cores de sistema** (cada uma significa uma coisa só):
  - Umbra: #2B3555
  - Strata: violeta-pérola #B9A6E0 e ciano #6FF2E8
  - Regeneração: #9CFF6B
  - Ardium: verde-ácido #B5D334
  - Fumara: brasa #D9572B
- **Referências:**
  - Terra Nil: limpar é o espetáculo.
  - Eastward: luz 2D sobre pixel art.
  - Ghibli (Nausicaä, Castelo no Céu): máquinas artesanais e reino belo e vazio.
  - Arte de Numenera: escala e estranheza, só a sensação, sem nenhum elemento deles.
  - **Risco:** Solarpunk (2025) já tem ilhas flutuantes. Para não parecer igual, mostrar Solenne **de baixo e como ameaça** (ouro frio e espelho, quase nenhum verde), com o jogo acontecendo na terra.

---

## 19. Produção (producer)

**Avaliação honesta:** o conjunto completo é possível, mas não como primeiro jogo de um dev solo. A IA acelera código e texto. Ela não acelera o game feel do combate, o balanceamento nem a consistência da arte. A estimativa do producer é de **2 a 3 anos para a V1 recortada** e de 3 a 5 anos para tudo. É uma faixa, não uma promessa.

| Versão | Conteúdo | Passou se… |
|---|---|---|
| **Protótipo 0** (vídeo no Instagram) | A grade ecológica (Fase 1 do roadmap) | Ver o mapa ficar verde é satisfatório e 50 anos de simulação não colapsam |
| **Protótipo itch.io** | A sua vila + Riverfield, 2 origens, coleta, 3 ou 4 construções, 3 a 5 moradores, 1 arma, 3 inimigos, **morte → próximo caído**, **uma** passagem da Umbra. Só solo. PT/EN prontos no código | Entre 10 e 20 testadores jogam 2 vidas e querem continuar |
| **Demo** (Steam Next Fest) | + 1 vila, entrada dos Laval, 5 origens, Faísca e Enxerto, poluição com custo, Volantes, Crônica, 1 chefe, co-op em 2 janelas locais | Metade dos jogadores termina a demo e o co-op local não dessincroniza |
| **V1** | 3 vilas + Laval, Solenne visitável (1 zona e 2 caminhos de subida), co-op de 2 a 4 jogadores, 10 a 15 origens, todas as relíquias, Lazara, o caminho para rei | Lançamento estável e saves que migram |
| **Depois** | Outros caminhos de subida, a vila voando, o chefe-onipotente, mais vilas | Votação e dados de jogo |

**Ajustes no roadmap:** a Fase 5 ("gerações") vira **sucessão de caídos**, e o combate entra na Fase 2.

**Board (recomendado: Miro para a visão e a comunidade + GitHub Projects para as tarefas).** Frames do Miro:
1. Visão e pilares
2. Mapa de versões
3. Decisões
4. Perguntas em aberto
5. Backlog por sistema
6. Pedidos da comunidade
7. Votações do Instagram
8. Geladeira (boas ideias para depois)
9. Em andamento (máximo 3)
10. Feito / publicado

**Fluxo de uma ideia da comunidade:**
1. Ela chega como pedido.
2. Na triagem semanal, recebe notas de pilares (0 a 3), custo (P/M/G) e versão-alvo.
3. **Só o Giovanni aprova.**
4. Aprovada, vira issue no GitHub.
5. Feita, vira um post creditando a comunidade.

**Regras para as votações:**
- Vota-se **sabor, não sistema**: nomes, visual, a próxima origem, um inimigo. "Adicionar PvP" não vai a voto.
- Todas as opções já são pré-aprovadas.
- No máximo 1 votação que gera trabalho por marco de 4 a 8 semanas.
- Os nomes passam por checagem de PT/EN e de marcas antes de ir a voto.
- O canon e os pilares não vão a voto.
- Todo resultado vira um post de "virou isto".

---

## 20. Riscos principais

1. **Largura de conteúdo:** cada povo pede arte, inimigos, diálogos e economia. Um povo novo só entra quando o anterior estiver fechado.
2. **Co-op com vila persistente e IA assumindo os personagens.** Combate em rede é bem mais difícil do que construção em rede.
3. **Combate sem graça:** ele é um ofício à parte. Melhor pequeno e bom.
4. **Simulação chata ou caótica:** ferramentas de debug e o diretor de eventos.
5. **Interface do sistema de três reservas:** precisa ser muito clara.
6. **Jurídico:** Numenera e outros jogos com ilhas flutuantes.
7. **Bilíngue:** é barato se começar agora (todo texto com chave desde o primeiro texto na tela) e caro se ficar para depois.
8. **Burnout:** marcos de 4 a 8 semanas, cada um com um post.

---

## 21. Perguntas em aberto (0.5)

As perguntas da 0.4 que você já respondeu viraram as decisões D13–D21. Estas continuam abertas (também estão na aba **Perguntas** da planilha):

| # | Pergunta | Recomendação |
|---|---|---|
| P1 | **Nome do mundo:** Verdigris, Ulterra, Quimera, Orrery ou outro? | Verdigris |
| P3 | **Além da vida, existe uma barra para habilidades?** | Vida + uma barra de Fôlego |
| P4 | **Qual a segunda vila de fora?** Vale Úmido (floresta, biogás), Deserto (vento, espelhos) ou nenhuma | Vale Úmido |
| P5 | **Quanto de Solenne é visitável na V1?** | Só o Cais dos Volantes |
| P6 | **Primeiro post no Instagram:** teste visual, votação do nome do mundo, ou os dois | Os dois, em semanas seguidas |

### O que eram as perguntas que ficaram confusas
- **Dados ou determinístico:** em jogos de mesa (como Numenera), joga-se um dado para saber se uma ação dá certo. "Determinístico" quer dizer que o jogo **não sorteia** o sucesso: se você tem a força ou a ferramenta, funciona. Você escolheu determinístico (D16).
- **Achados:** é o nome da experiência (XP) deste jogo. Você ganha Achados ao **descobrir** coisas (ler uma ruína, levar uma relíquia para a vila, limpar uma área, cumprir o objetivo da origem), e não ao matar. Com eles, ou o personagem evolui, ou você **ensina** um morador e a habilidade fica na vila para sempre. Se morrer sem ensinar, perde metade (D18).
- **A pergunta da Lazara** estava na §13 (Morte, renascer e herança). Você respondeu sim (D19).
- **O ciclo do reino** já foi decidido: Solenne é levada pelos ventos (D22).

## 22. Contradições resolvidas nesta versão

| Antes | Agora |
|---|---|
| Um herói único com campanha em atos (0.1) | Sucessão de caídos. O herói virou a origem 1, e os atos viraram arcos do mundo |
| "Vigia de Velas" × guarda | Guarda das Velas-Espelho |
| Finais fixos | Estados do mundo, persistentes e reversíveis |
| O reino volta a cada geração; "os seus netos" | O reino volta uma vez por ano; "os próximos caídos" |
| Cada amigo com uma vila (doc 02) | Uma vila só, no host |
| Os Laval "forjaram" os Núcleos | Os Laval **reacenderam** os Núcleos, que são dos Strata |
| "Três povos", com várias facções soltas | 3 povos vivos + 1 facção (Fumara) + 1 guilda (Volantes) + os Strata (extintos) |
| Nomes misturados (Fornalha/Ignis, Brasálio/Ardium, Andorinhas/Volantes, a Sombra/Umbra) | Um conjunto único (§3) |
| GDD 2024 em terceira pessoa | Fica 2D vista de cima (Projeto Semente). Do GDD ficam os povos, os robôs, os mercenários, o totem (Gnomon) e as decisões que influenciam o mundo |

---

## 23. Atualizar documentos

- `projeto-semente/01-visao.md`: marcar "História do mundo" como em andamento. Fórmula de referência: acrescentar State of Decay e Numenera.
- `projeto-semente/02-tema-legado-e-referencias.md`, item 2 ("Gerações"): trocar por **sucessão de caídos**. Item 6: **uma vila só no co-op**.
- `projeto-semente/06-roadmap.md`: a Fase 2 ganha combate e sucessão mínima, e a Fase 5 vira "sucessão e herança".
- GDD 2024, Módulo 13: colar a premissa da §2 depois da aprovação.

---

## Fontes da pesquisa
- Reator natural de Oklo: [Wikipedia](https://en.wikipedia.org/wiki/Natural_nuclear_fission_reactor), [Scientific American](https://www.scientificamerican.com/article/ancient-nuclear-reactor/)
- Larderello: [Wikipedia](https://en.wikipedia.org/wiki/Larderello), [Power Technology](https://www.power-technology.com/features/oldest-geothermal-plant-larderello/)
- Feldheim: [deutschland.de](https://www.deutschland.de/en/topic/environment/energy-transition/powerful-village), [RMI](https://rmi.org/resources/blog_2014_02_19_renewables_power_a_rural_german_village/)
- Samsø: [Scientific American](https://www.scientificamerican.com/article/samso-attempts-100-percent-renewable-power/), [UNFCCC](https://unfccc.int/ar/node/307070)
- Torres de vento persas: [Wikipedia (Badgir)](https://en.wikipedia.com/wiki/Badgir), [The World](https://theworld.org/stories/2022/09/14/long-electricity-wind-catchers-persia-kept-residents-cool-climate-conscious)
- William Kamkwamba: [Britannica](https://www.britannica.com/biography/William-Kamkwamba)
- Numenera e o sistema: [Wikipedia](https://en.wikipedia.org/wiki/Numenera), [Monte Cook Games: cyphers, oddities, artifacts](https://www.montecookgames.com/cyphers-oddities-artifacts-and-discoveries/), [resumo de regras (The Alexandrian)](https://thealexandrian.net/wordpress/34955/roleplaying-games/numenera-system-cheat-sheet-draft-version)
- Licença da MCG: [Cypher Open License, FAQ](https://col.montecookgames.com/faq/), [Política de uso por fãs](https://montecookgames.com/fan-support/fan-use-policy/)
- Solarpunk (2025): [Steam](https://store.steampowered.com/app/1805110/Solarpunk/), [PC Gamer](https://www.pcgamer.com/enough-cyberpunkits-solarpunks-time-to-shine)
- Literatura solarpunk: a primeira antologia do gênero é brasileira, *Solarpunk: Histórias ecológicas e fantásticas em um mundo sustentável* (org. Gerson Lodi-Ribeiro, 2012). [Goodreads](https://www.goodreads.com/book/show/31366795)
