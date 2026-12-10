# Solarpunk — Documento de Design do Jogo (GDD) — versão 0.1

> **Data:** 09/12/2026
> **Quem trabalhou:** game-designer (estrutura, loops, progressão, perguntas), systems-designer (sistemas, regras, números, ligações), economy-designer (recursos, troca sem dinheiro, fontes e sumidouros) e producer (escopo, riscos, métricas, cortes). Todos seguiram as definições de `.claude/agents/`.
> **Projeto:** jogo 2D com vista de cima, Godot 4.7.2 com GDScript, PC/Steam, dev solo com IA (Giovanni).
> **Status:** **Provisório.** O que é decisão do Giovanni aparece como **Canon (D#)**. Todo o resto é **Proposta** da equipe e pode mudar.
> **Substitui:** o GDD de 2024 (`GDD_SolarPunk.docx`, versão 0.0.1, em terceira pessoa). Ver §0.4 para o que foi aproveitado.

---

## 0. Capa e status

### 0.1 Legenda
| Marca | Quer dizer |
|---|---|
| **Canon (D#)** | Decidido pelo Giovanni. Está na §1 da narrativa (D1–D40). Só muda se ele mudar |
| **Proposta** | Ideia da equipe, ainda não aprovada. Pode mudar ou sair |
| *(prov.)* | Nome provisório, fácil de trocar |
| **Código** | Já existe no projeto Godot e funciona (número tirado de `assets/data/core/*.json`) |
| **a ajustar** | Número inicial de trabalho, sem teste ainda. Vai mudar com os testes de jogo |
| **V1** | A primeira versão à venda (a 1.0 na Steam) |
| **Depois** | Atualizações depois da V1 |
| ⚠ | Conflito entre documentos, anotado na §16 |

### 0.2 O que este documento é (e o que não é)
- **É** o manual de **como o jogo funciona**: o que o jogador faz, as regras de cada sistema, os números, as ligações entre sistemas e o que está pronto.
- **Não é** o livro do mundo. A história, os povos, os personagens e os nomes estão na **narrativa** (`narrativa/narrativa-do-mundo.md`, v0.7.1). Quando um sistema precisa da história, este GDD **aponta para a seção da narrativa** (por exemplo, "ver narrativa §4A.5") em vez de repetir.
- **Não é** o plano de produção. As etapas e prazos estão no **plano de implementação** (`producao/plano-de-implementacao.md`, v0.3).

### 0.3 Relação com os outros documentos
| Documento | O que tem | Quem manda quando há conflito |
|---|---|---|
| `narrativa/narrativa-do-mundo.md` §1 | **As decisões D1–D40 (canon)** | **Sempre vence** |
| `narrativa/narrativa-do-mundo.md` §2–§18 | Mundo, história, personagens, propostas de sistemas | Este GDD vence nas regras de jogo; a narrativa vence na lore |
| `narrativa/mundo-tabelas.xlsx` | Tabelas de lugares, comércio, recursos, inimigos, problemas | Este GDD vence onde a planilha ainda fala em dinheiro ou no Vale Úmido na V1 (⚠ §16) |
| `producao/plano-de-implementacao.md` | Etapas 0–4 do MVP e camadas C1–C9 | O plano vence em prazos e ordem; o GDD vence em regras |
| `design-visual/direcao-visual.md` | HD pixel art, 32 px, 640×360 | O guia visual vence em arte |
| O código (`src/`, `assets/data/core/*.json`) | O que já funciona | É o **estado atual**. Se o código diverge do canon, o canon vence e o código muda |

### 0.4 O que veio do GDD de 2024
O GDD de 2024 (lido do Google Drive) foi escrito para um jogo de ação e aventura em terceira pessoa. A maior parte dos módulos estava vazia ("Escreva aqui"). O que ainda vale:

| Do GDD 2024 | Onde está agora |
|---|---|
| "Decisões que influenciam o enredo" (feature principal) | Pilar 1 "Tudo que você faz deixa marca" e os sistemas de problemas (§5.14) e de Conquistar, convencer e transformar (§5.16) |
| "Criação de equipamentos únicos por ambiente" | Ferramentas e criação (§5.3): cada povo ensina uma peça; cada região dá materiais próprios |
| Inimigos: humanos que guardam território (acesso por influência), monstros, mercenários, robôs Laval desviados | Combate (§5.5) e o mapa (§8). Os guardas territoriais viraram as entradas difíceis de Caldera e Solenne (D37) |
| Tipos de inimigo: atiradores, porradeiros, monges, granadeiros | Os papéis de combate (§5.5.4): à distância, corpo a corpo, suporte, área |
| Achar relíquias, rumores e histórias como pista | Relíquias e níveis de identificação (§5.4) e o diário do caído (§5.7) |
| "Diálogo com os povos para manter o nível de influência" | Confiança por povo (§5.9) e a troca sem dinheiro (§5.11) |
| Totem/monumento da paz | O Gnomon (depois da V1, narrativa §5.3) |
| Habilidades ensinadas pelos povos e seus tutores | Ensinar e saberes da vila (§5.8) e os saberes de cada povo |
| Módulo 7: validar 3 mecânicas no protótipo; sinais e retornos | Métricas e testes (§12); o "windup" dos inimigos e o aviso da Umbra como sinais (§5.5, §5.13) |
| Módulo 11: máquina de estados de inimigo | Comportamento dos inimigos (§5.5.5) |
| Módulo 12: 3 sistemas para balancear | §12.3 (o que balancear primeiro) |
| Modelo de negócio: venda única com demo, streamers, talvez Kickstarter | §1.6 |
| **Não vale mais** | Terceira pessoa, consoles na V1, combos de ação, "salvar um povo destruindo o outro" como objetivo fixo (D4: o objetivo é livre), "Povo Celeste" (hoje Solenne) |

### 0.5 Como manter este documento atualizado
1. **Toda decisão nova do Giovanni** entra primeiro na §1 da narrativa (D41, D42…). Depois, procure neste GDD as linhas marcadas "Proposta" que ela muda e troque a marca para **Canon (D#)**.
2. **Todo número que mudar no código** (`assets/data/core/*.json`) muda também aqui, na tabela de "números iniciais" do sistema. Na dúvida, o JSON é o valor certo.
3. **Cada sistema tem um "Status"** (Feito no código / V1 / Depois). Ao fechar uma etapa do plano, atualize os status.
4. **Versão:** 0.1 → 0.2 a cada rodada grande. Guarde a anterior como `gdd-v0.1.md`, como já se faz com a narrativa e o plano.
5. **Regra do Giovanni:** cada mudança de nome ou decisão atualiza o `.md`, o `.xlsx` **e o Miro**.
6. **Conflitos novos** entram na §16, com a resolução sugerida.

---

## 1. Visão em uma página

### 1.1 High concept (a ideia em uma frase)
**Você é alguém que caiu de um reino que flutua; funda uma vila no chão, regenera a terra que outros sujaram e, quando morre, continua como outra pessoa que precisa ganhar o seu lugar na vila que você mesmo construiu.**

### 1.2 A fantasia do jogador
"Eu cheguei sem nada. Plantei a primeira árvore num chão cinza. Trouxe gente, ensinei o que sabia e, quando morri, a vila continuou. Agora sou outra pessoa, e a vila não me deve nada: preciso merecê-la de novo. E uma vez por ano o céu escurece."

| A fantasia | De onde vem no jogo |
|---|---|
| **Regenerar** um mundo morto | A grade ecológica fica verde à sua volta (§5.1) |
| **Construir** uma comunidade, não um império | Vila, moradores, responsáveis por lugar, "fazer junto" (§5.8 a §5.10) |
| **Descobrir** coisas que ninguém entende | Relíquias com níveis de identificação (§5.4) |
| **Sobreviver** a um mundo perigoso | Combate pequeno e bom, ataques à vila, a Umbra (§5.5, §5.13) |
| **Deixar marca** que dura mais que você | Morte e sucessão (§5.7): a vila e a terra lembram |

### 1.3 Ficha
| Item | Valor | Base |
|---|---|---|
| Gênero | Construção de comunidade + sobrevivência com ação leve + simulação ecológica, com sucessão de personagens | D1, D2, D6, D12 |
| Câmera | 2D, vista de cima, HD pixel art | Projeto Semente, direção visual |
| Plataforma | PC (Windows) na Steam; protótipos no itch.io | Projeto Semente |
| Jogadores | 1 na V1; co-op depois, com o código pronto para ele | D5 |
| Tom | Aventura no meio-termo: nem cozy, nem sombrio | D9 |
| Duração | Sem fim; um ano de jogo dura de 3 a 4 h | D2, D14 |
| Público | 14+ (o GDD 2024 dizia 12+). Fãs de colônia (RimWorld, Against the Storm), de vida em vila (Stardew, Kynseed) e de "mundo que reage" (Frostpunk) | Proposta |
| Idiomas | Português e inglês desde o primeiro texto | Plano §9 |
| Preço e modelo | Venda única, com demo e possivelmente Acesso Antecipado depois da camada C2 ou C3 | GDD 2024 + plano §5 |

### 1.4 Referências de mecânica (copiar mecânica pode; conteúdo, nomes e arte, não)
| Jogo | O que pegamos | Onde entra |
|---|---|---|
| **Kynseed** | Tempo que passa em anos; gerações; a vila envelhece com você | Calendário (§5.13), nova geração (§5.9) |
| **State of Decay** | Comunidade que consome todo dia; expedições com mochila limitada; quem sai vira IA (co-op) | Coleta (§5.2), economia (§6), D5, D6 |
| **RimWorld** | Problemas gerados por um "ritmo" escolhível; prioridades de trabalho dos colonos | Problemas sociais (§5.14), responsáveis (§5.7) |
| **Against the Storm** | Prédios precisam de trabalhadores; grupos com ânimo próprio; pressão que cresce | Vila (§5.8), moradores (§5.9) |
| **Frostpunk** | Leis com custo social; tensão entre eficiência e justiça | Governo e Concentração de Poder (§5.10) |
| **Terra Nil** | Limpar é o espetáculo; ver a cor voltar | Grade ecológica (§5.1) |
| **Stardew Valley / Necesse** | A ferramenta é a chave que abre uma área; base com moradores | Ferramentas (§5.3), vila (§5.8) |

### 1.5 O que nos diferencia
| Diferencial | Por quê ninguém faz igual |
|---|---|
| **Morrer é virar outra pessoa sem cargos** (D2, D30) | Em quase todo jogo de sucessão, o herdeiro herda. Aqui a vila continua, mas **o novo personagem precisa ganhar o direito de mexer em cada lugar**. A sucessão vira jogabilidade social |
| **A ameaça é energia limpa injusta** (a Umbra) | Uma vez por ano o reino que não polui tira a luz de todos. O vilão "verde" é raro |
| **Sem dinheiro** (D35) | Toda economia é troca, favor, acordo e confiança. Os problemas "capitalistas" aparecem como acúmulo, não como moeda |
| **Sem dados** (D16) | Tudo é previsível: o Grau na tela diz se você consegue. O risco é escolher gastar Fôlego, não a sorte |
| **Achados vêm de descobrir, não de matar** (D18) | O pilar 2 virou regra de progressão |
| **Relíquias que corrompem** (D40) | Cada poder tem um resto no corpo e na terra. Ninguém vai ao máximo |

### 1.6 Modelo de negócio (do GDD 2024, ajustado)
- Venda única na Steam. Demo na Steam Next Fest (fevereiro, junho ou outubro).
- Jogo **evolutivo**: núcleo público no itch.io, depois uma camada por atualização (plano §5).
- Comunidade no Instagram (@studios_brotherhood) com votações de "sabor, não sistema" (narrativa §15.2).
- Kickstarter: só se a comunidade passar de alguns milhares de seguidores engajados (Proposta).

---

## 2. Pilares de design e anti-pilares

### 2.1 Os três pilares (Canon, do Projeto Semente; narrativa §1)
| Pilar | Em palavras simples | Como aparece nas regras |
|---|---|---|
| **1. Tudo que você faz deixa marca** | O mundo lembra | A poluição fica na grade; a vila sobrevive à morte; os saberes ensinados ficam; a Crônica registra; cada problema resolvido muda os fatores da semente |
| **2. Regenerar é mais forte que destruir** | Limpar rende mais, a longo prazo | Matar dá material contaminado; purificar o ninho dá Achados e para de gerar monstros; "fazer junto" é favorecido (D26); conquistar gera Ressentimento (D31) |
| **3. Juntos vamos mais longe** | Ninguém é autossuficiente | Lugares precisam de responsáveis; ensinar é o jeito de não perder; a troca entre vilas é necessária; a máquina de voar exige saberes de todos os povos |

### 2.2 Anti-pilares: o que o jogo NÃO é
| Não é… | Por quê | Consequência prática |
|---|---|---|
| **Um jogo de ação com combos** | D6: o combate existe para alimentar a construção | 1 a 2 armas por vez, poucos golpes, inimigos legíveis. Nada de árvores de combo |
| **Um jogo cozy sem perigo** | D9: meio-termo | Pode-se morrer; a vila sofre ataques; a Umbra machuca |
| **Um jogo sombrio de sofrimento** | D9 | Nada de violência gráfica; o controle de natalidade aparece como dilema, não como cena (P11) |
| **Um jogo de sorte** | D16 | Nenhum "chance de acerto". O acaso fica só no saque, nos eventos e na semente |
| **Um jogo de herói único** | D2 | Ninguém é insubstituível, nem você |
| **Um jogo de dinheiro** | D35 | Nenhuma moeda, nenhum preço fixo, nenhum "vender por X ouro" |
| **Um sermão ecológico** | O custo da poluição aparece pelo sistema, não por texto | Nenhuma tela de "você é mau". A terra mostra |
| **Um jogo de masmorra infinita** | O centro é a vila (D1) | Toda expedição existe para trazer algo para a vila |
| **Um jogo de "pegar tudo"** | D40 e a Carga de Faíscas | Limites de carga, desgaste e corrupção impedem acumular poder |

---

## 3. Escopo

### 3.1 A V1 em uma tabela
**V1 = D24 + D27 + o MVP do plano + as camadas C1 a C6.** O Cais dos Volantes (C7) fica para a última parte do projeto (D52).

| Área | Na V1 | Base |
|---|---|---|
| Foco | Coletar recursos, achar coisas estranhas com níveis de identificação, crescer a vila. **Sem final** | D24 |
| Vilas | **A sua** (onde quiser, do tamanho que quiser), **Riverfield** (mesmo plano) e **Caldera** (termal, dos Laval) | D8, D27 |
| Solenne | Umbra e silhueta. O **Cais dos Volantes** fica para a última parte do projeto, se valer a pena | D21, D52 |
| Jogadores | 1 | D5 |
| Morte | Próximo caído sem cargos, responsáveis por lugar, Sinete | D2, D30 |
| Problemas sociais | 20, ritmo **Ventania** | D29, D33 |
| Origens | 10 a 15 | D3 |
| Conquistar à força | Possível, com custo | D31 |
| "Deixar melhorar" | Permitir, fazer junto, negar; "fazer junto" favorecido | D26 |
| Arte | HD pixel art, 32 px | Direção visual (D20 ⚠ §16) |

### 3.2 O núcleo (MVP) — o que já está feito
| Etapa | O que é | Status |
|---|---|---|
| 0. Fundação | Projeto Godot, testes, idiomas, arquitetura (ADR-001 a 003) | **Feito** |
| 1. A grade ecológica | Terreno, rio, poluição que se espalha, plantas que limpam, Crônica inicial | **Feito** |
| 2. Uma vida | Caído, Vida + Fôlego, Empenho e Grau, 1 arma, 3 inimigos, ninho, morte → próximo caído | **Feito** |
| 3. A vila (1ª parte) | Fundar, 6 construções, ataques, moradores com utility AI, ensinar, caravana, Umbra, HUD, mundo em pedaços | **Feito** |
| 3. A vila (resto) | Riverfield pintada no mapa, menu e pausa, sprites, balanço | Falta |
| 4. A sociedade ⚠ | Responsáveis por lugar, Sinete, coisas estranhas (identificação), 8 problemas, Riverfield como lugar | Proposta do plano v0.3 (aguarda ok ✱) |

> ⚠ O pedido fala em "MVP = etapas 0 a 3". O plano v0.3 propõe que o MVP vá até a Etapa 4 e espera o ok do Giovanni. Este GDD trata a Etapa 4 como **parte do MVP, a confirmar** (§16, conflito C2).

### 3.3 O que vem depois, camada por camada (plano §5)
| # | Camada | O que entra (resumo de jogo) | Na V1? |
|---|---|---|---|
| C1 | **O ano e a Umbra** | Ano de 3 a 4 h, dia e noite, Solenne passa, Volantes chegam | **Sim** |
| C2 | **Caldera e os Laval** | Vila na montanha, vapor e lava, contratar gente de lá, entrada difícil (D37) | **Sim** |
| C3 | **Poluição com custo e a Fumara** | Máquinas fósseis rendem 2 a 3× e sujam; mercenários | **Sim** |
| C4 | **Relíquias** | Faísca, Engenho, Enxerto, Marca e Curio sobre a identificação | **Sim** |
| C5 | **A Crônica e os 20 problemas** | Gerador por semente, Crônica completa | **Sim** |
| C6 | **Origens, famílias e gerações** | 10 a 15 origens, crianças que crescem, Lazara e Rediva | **Sim** |
| C7 | **Subir: o Cais dos Volantes** | Solenne visitável no Cais | **Última parte do projeto, se valer a pena (D52)** |
| C8 | ~~Vale Úmido~~ | Saiu da V1 (D27); é a próxima vila depois da V1 (D51) | **Depois** |
| C9 | ~~O caminho para rei~~ | Saiu da V1 (D24) | **Depois** |

**Depois da V1 (sem ordem fixa; a ordem pode ir a voto):** história principal e finais (D23); Pardais e Kesta (D32); ritmos Calmo e Imprevisível (D33); co-op (D5); Vale Úmido, Rizoma, Prospera (D27); a vila que voa; o chefe NPC (D10); Deserto e Costa; energia cinética completa (Proposta).

### 3.4 Regra de corte
Uma camada só começa quando a anterior estiver fechada. Um povo novo só entra quando o anterior estiver pronto (narrativa §15.3, risco 1). Ver os cortes possíveis na §13.3.

---

## 4. Loops

"Loop" é o que o jogador repete. O jogo tem cinco escalas de tempo, uma dentro da outra.

```mermaid
flowchart LR
    M["Momento a momento<br/>(segundos)"] --> D["Dia<br/>(1,5 a 2 min na V1)"]
    D --> E["Estação<br/>(30 dias, ~50 min)"]
    E --> A["Ano<br/>(120 dias, 3 a 4 h, D14)"]
    A --> G["Geração<br/>(uma vida de caído / anos)"]
    G -.->|a vila e a terra continuam| D
```

> Os tempos reais acima são **Proposta para a camada C1**. Hoje o código roda acelerado: **1 dia = 2 s** em 1×, ou seja, um ano de 120 dias dura 4 min (⚠ §16, conflito C1).

### 4.1 Momento a momento (segundos)
O que as mãos fazem.

| Ação | Tecla (código) | Decisão por trás | Retorno |
|---|---|---|---|
| Andar | WASD / setas | Para onde ir, onde está o perigo | O mapa muda de cor à sua volta |
| Golpear | Clique esquerdo | **Segurar** para gastar Empenho (1 a 3 estágios), ou soltar logo | O número de dano mostra o Grau vencido |
| Esquivar | Espaço | Gastar 3 de Fôlego agora ou guardar para o Empenho | O inimigo erra |
| Interagir / coletar / purificar | E (segurar) | Ficar parado 6 s no ninho gastando Fôlego | Onda de limpeza |
| Plantar | Clique direito | Onde a planta vai sobreviver (poluição abaixo de 0,85) | A muda aparece |
| Usar uma Faísca (C4) | a definir | Queimar agora ou carregar e arriscar a Instabilidade | Efeito forte, resto de poluição |

```mermaid
flowchart LR
    V[Ver o Grau na tela] --> Q{Tenho Fôlego?}
    Q -- sim --> E[Segurar: Empenho baixa o Grau]
    Q -- não --> R[Recuar, esquivar, esperar o Fôlego]
    E --> A[Golpe / ação vence]
    R --> V
    A --> L[Saque ou Achados]
```

### 4.2 O dia
| Momento do dia (C1, Proposta) | O que o jogador costuma fazer | O que a simulação faz |
|---|---|---|
| Manhã | Ver o que a vila precisa (HUD), dar ordens, conferir problemas | Moradores escolhem tarefas (utility AI) |
| Tarde | Expedição curta: coletar, explorar ruína, purificar | A grade ecológica se atualiza **1 vez por dia** |
| Fim de tarde | Voltar, depositar a mochila no coração da vila, construir | A caravana chega ou parte |
| Noite | Ensinar, estudar coisas estranhas, conversar; dormir pula a noite | Ataques noturnos mais prováveis (Proposta) |

**Pergunta que o dia faz ao jogador:** "Saio para buscar o que falta, ou fico e cuido do que tenho?"

### 4.3 A estação (30 dias, Proposta: 4 estações de 30 dias no ano de 120 do código)
| Estação | Pressão principal (Proposta) | Oportunidade |
|---|---|---|
| Chuvas | Rio cheio, poluição desce mais rápido | Plantar rende mais; umidade espalha |
| Calor | Seca possível (#13); fome de água dos moradores | Painéis rendem mais |
| **Ventos (a Umbra)** | A passagem de Solenne: luz cai a 15% por 8 dias | Volantes e o Cais; Baile da Umbra (Proposta) |
| Frio | Comida guardada; menos crescimento | Pesquisa e ensino; preparar o ano |

- **Fim de estação:** a assembleia vota recém-chegados (narrativa §4A.4); acordos entre vilas cobram a parcela (§5.11); o mesmo problema não se repete antes de 1 estação (§5.14).
- **Pergunta da estação:** "Estou pronto para a próxima pressão?"

### 4.4 O ano (3 a 4 h, Canon D14)
```mermaid
flowchart TD
    I[Início do ano] --> P[Preparar: estocar, construir, ensinar]
    P --> AV[Aviso: pássaros fogem, 3 dias antes]
    AV --> U[A UMBRA passa: 8 dias de pouca luz]
    U --> V[Volantes e Cais dos Volantes abertos]
    U --> C[Consequências: plantas morrem, painéis param, refugiados chegam]
    C --> R[Recuperar e regenerar]
    R --> F[Fim do ano: Crônica registra, fatores da semente mudam]
    F --> I
```

| Parte do ano | Dia (código: base 60 ± 12) | O que importa |
|---|---|---|
| Antes da Umbra | 1 a ~48 | Crescer, estocar energia e comida |
| Aviso | 3 dias antes | Última chance de preparar |
| **Umbra** | ~60 por 8 dias | Pouca luz (mínimo 15%), plantas crescem a 30% da velocidade, painéis caem |
| Depois | ~68 a 120 | Refugiados (#9), recuperação, troca com os Volantes |

**Pergunta do ano:** "Minha vila aguenta o céu passar?"

### 4.5 A geração (morte e sucessão)
```mermaid
flowchart TD
    N[Novo caído chega<br/>sem nada, sem cargos] --> J[Ganhar lugar na vila<br/>amizade, construir, voto]
    J --> X[Explorar, descobrir, ganhar Achados]
    X --> K{Gastar Achados?}
    K -- ensinar a vila --> S[Saber permanente da vila]
    K -- evoluir o caído --> PC[Caído mais forte]
    S --> M
    PC --> M[Morte ou aposentadoria]
    M --> T[Túmulo: mochila, Enxertos, metade dos Achados, Sinete]
    T --> E[Escolher 1 de 3 caídos]
    E --> N
```

| Elemento | Regra | Base |
|---|---|---|
| O que continua | Construções, moradores, saberes ensinados, poluição, reputação | D2 |
| O que se perde | Os cargos do caído (os lugares de que ele era responsável ficam vagos), metade dos Achados não gastos | D18, D30 |
| O que se recupera | Mochila e Enxertos, pelo Sinete, com custo | D30 |
| Duração de uma vida | Proposta: 1 a 3 anos de jogo para um jogador médio (3 a 12 h) | a ajustar |

**Pergunta da geração:** "O que eu deixei para quem vem depois de mim, mesmo que seja eu?"

---

## 5. Sistemas

Cada sistema segue o mesmo molde: **objetivo** (para que existe), **regras**, **entradas e saídas**, **números iniciais**, **ligações** e **status**.

**Mapa das ligações principais:**
```mermaid
flowchart LR
    GRADE[Grade ecológica] -->|poluição gera| MONS[Monstros e ninhos]
    MONS -->|material contaminado| COLETA[Coleta e materiais]
    COLETA --> CRIA[Ferramentas e criação]
    COLETA --> VILA[Vila e construção]
    VILA -->|filtros, estufas| GRADE
    VILA --> MOR[Moradores]
    MOR --> RESP[Responsáveis por lugar]
    RESP --> MORTE[Morte e sucessão]
    MORTE -->|novo caído sem cargos| RESP
    RELI[Relíquias] -->|corrompem| GRADE
    RELI -->|Achados| PERS[Personagem]
    PERS -->|ensinar| VILA
    UMBRA[Umbra e calendário] -->|tira luz| GRADE
    UMBRA -->|refugiados| MOR
    ENER[Energia] --> VILA
    ENER -->|fóssil polui| GRADE
    TROCA[Troca sem dinheiro] <--> VILA
    PROB[Problemas sociais] --> MOR
    GOV[Governo e Concentração] --> PROB
    FAC[Facções] --> TROCA
    SEM[Semente e determinismo] -.-> GRADE & PROB & UMBRA
```

---

### 5.1 Grade ecológica e poluição
**Objetivo:** ser o "tabuleiro vivo" do jogo. É onde os pilares 1 e 2 ficam visíveis: o que você suja fica sujo; o que você planta se espalha. Canon: D12 (poluição reversível, mas com trabalho constante).

**Regras (Código):**
- O mapa é uma grade de células (1 célula = 1 tile de 32 px). Cada célula tem seis valores de 0 a 1: `fertilidade`, `umidade`, `poluição`, `vegetação`, `biodiversidade` e `luz`.
- A grade se atualiza **uma vez por dia de jogo**.
- O **rio** desce de norte a sul. A nascente é uma ruína dos Strata que ainda vaza poluição.
- A poluição e a umidade **se espalham** para as células vizinhas; a poluição desce o rio.
- Uma planta cresce conforme a **saúde da célula**: `saúde = base + umidade × peso + fertilidade × peso − poluição × peso`. Abaixo de um limite, ela morre.
- Plantas e árvores **limpam** a poluição em volta. Árvores também dão umidade e fertilidade.
- Vegetação madura **espalha mudas** sozinha (a limpeza "anda").
- **Pouca luz** (Umbra, noite) faz as plantas crescerem devagar.

**Regras (Proposta, camada C3):**
- **Limiares por região** (pontos de virada): quando a poluição média de uma região passa de 0,5, nasce um ninho; de 0,7, chuva ácida; abaixo de 0,15 por uma estação, a região fica "curada" (dá Achados e um marco na Crônica).
- **A sujeira chega por camadas de tempo:** dias (fuligem reduz a luz dos painéis), estações (solo e rio contaminados), anos (fauna mutada), caídos seguintes (a poluição continua lá).

| Entra | Sai |
|---|---|
| Plantio do caído e dos moradores; filtros e cisternas da vila; poluição de máquinas fósseis, relíquias e Faíscas descartadas; a Umbra (luz) | Saúde das plantas; onde nascem ninhos; quanto rendem os painéis; ânimo dos moradores (Proposta); o visual (cor volta em ondas) |

**Números iniciais (Código, `world.json`):**
| Parâmetro | Valor | Em palavras |
|---|---|---|
| Poluição inicial | 0,35 (± 0,1) | O chão começa meio sujo |
| Fertilidade / umidade iniciais | 0,2 / 0,1 | Chão pobre e seco |
| Poluição da água do rio | 0,8 | O rio é o pior lugar no começo |
| Espalhar poluição | 0,02 por dia | Lento de propósito |
| Poluição some sozinha | 0,0003 por dia | Quase nada: precisa de trabalho (D12) |
| Planta limpa | 0,005 por dia | Uma planta sozinha faz pouco |
| Árvore limpa | 0,01 por dia | Uma árvore vale por duas plantas |
| Muda nasce se a poluição for menor que | 0,6 | |
| Planta madura em | vegetação 0,6 | |
| Chance de espalhar muda | 6% por dia | |
| Crescimento no escuro | 30% do normal | Efeito da Umbra |
| Comando plantar | +0,35 de vegetação; só onde a poluição é menor que 0,85 | |
| Tamanho do pedaço de mundo | 32 × 32 células | |

**Ligações:** combate (ninhos nascem da poluição); vila (filtro limpa 0,02/dia num raio de 3; cisterna molha; estufa aduba); energia (fóssil polui, C3); relíquias (deixam manchas, D40); Umbra (luz); problemas (#8, #13, #14, #29 dependem da grade).

**Status:** **Feito no código** (grade, rio, espalhar, limpar, crescer no escuro, mundo em pedaços). Limiares por região e custo da poluição: **V1 (C3)**.

**Desempenho:** 64×40 células ≈ 2,7 ms por dia; 256×256 ≈ 60 ms (meta 5 ms). Hoje só os pedaços perto do jogador rodam todo dia (§11).

---

### 5.2 Coleta e materiais
**Objetivo:** dar motivo para sair da vila e escolher o que trazer. Canon: D6 (combate, coleta e farm alimentam a construção, no espírito de State of Decay).

**Regras:**
- O caído tem uma **mochila** (Código: começa com 6 sementes). O conteúdo vai para o **estoque da vila** quando ele deposita no coração da vila (E).
- **Proposta:** mochila com **12 espaços**; cada espaço guarda até 10 unidades do mesmo material. Isso força escolher o que trazer (a ajustar).
- **Renovável × não renovável:** colher de seres vivos (fibra, sementes, lã, leite) volta; pedra, sucata e vidro de ruína acabam (problema #7, Dependência de um recurso).
- **Colher demais** derruba a `biodiversidade` da célula (Proposta, C3).
- Cada ferramenta abre um tipo de coleta (§5.3).

**Os 14 materiais (narrativa §8.1):** fibra, bambu-vivo, pedra, argila, resina, sementes, lã e leite, sucata Strata, vidro de ruína, cobre-verde, micélio, material contaminado, curios. No código existem hoje: **sementes**, **material contaminado** (`tainted_material`), **peças** (`parts`) e **comida**.

| Entra | Sai |
|---|---|
| Tempo de expedição, ferramenta certa, Fôlego (colher com Empenho, Proposta), espaço na mochila | Materiais no estoque; Achados (só em descobertas); risco (inimigos, Umbra) |

**Números iniciais:**
| Item | Valor | Status |
|---|---|---|
| Sementes iniciais | 6 | Código |
| Sementes colhidas de uma planta madura | 1, a cada 3 dias | Código |
| Material contaminado por inimigo | rato 1, sapo 2, javali 3 | Código |
| Espaços na mochila | 12 × 10 unidades | a ajustar |
| Expedição típica | 10 a 15 min reais (narrativa §12.3) | a ajustar |

**Ligações:** combate (saque); ferramentas (cada uma abre um material); economia (§6); grade (biodiversidade); relíquias (curios vêm das ruínas).

**Status:** **Feito** para sementes, material contaminado, peças e comida. Os outros 10 materiais: **V1** (entram com as ferramentas da §5.3).

> ⚠ **Conflito C4 (§16):** a narrativa diz que o material contaminado "precisa ser limpo na vila" antes de usar. No código, ele é usado direto para construir (o painel solar custa 3 de material contaminado). Recomendação na §14, pergunta G3.

---

### 5.3 Ferramentas e criação
**Objetivo:** cada ferramenta nova é uma **chave que abre um lugar** (padrão de Stardew e Necesse). A progressão do caído vem mais das ferramentas que de números.

**Regras (Proposta, a partir da narrativa §8.1):**
- Criar uma ferramenta exige **materiais** + **um lugar da vila** (bancada, forja) + **permissão nesse lugar** (D30: só o responsável ou quem ele autorizou).
- As ferramentas **não se perdem** com a morte: ficam no túmulo e voltam com o Sinete (§5.7).
- Cada povo ensina uma peça própria: Riverfield ensina o telhado vivo e a pipa de carga; Caldera, a forja de cobre e o motor a vapor (narrativa §5.5).

**Árvore de ferramentas (Proposta):**
| Nível | Ferramenta | Receita (a ajustar) | O que abre |
|---|---|---|---|
| 0 | Mãos | — | Sementes, fibra solta, pedras soltas |
| 1 | Faca de lasca | 2 pedra + 2 fibra | Cortar fibra, esfolar |
| 1 | Lanterna de resina | 2 resina + 1 fibra | Ruínas escuras; ver na Umbra |
| 2 | Machadinha | 3 pedra + 2 bambu | Bambu-vivo, madeira |
| 2 | Foice | 2 pedra + 2 bambu | Colheita grande, sementes raras |
| 2 | Bancada de sucata | 4 sucata + 2 bambu | Ferramentas de nível 2 e 3 |
| 3 | Pé-de-cabra | 3 sucata | Portas Strata (ruínas médias, Grau 3 a 5) |
| 3 | Filtro de pano | 3 fibra + 2 carvão | Água limpa; **limpar material contaminado** |
| 3 | Lança / estilingue | 2 bambu + 1 pedra | Defesa; ataque à distância |
| 4 | Fole e forja de argila | 6 argila + 2 sucata | Ferramentas de cobre |
| 5 | Lente de leitura | 2 vidro de ruína + 2 cobre-verde | Identificar relíquias ao nível 1 (§5.4) |

**Armas (Código: 1):** o **bastão de cobre** (dano 3, alcance 1,4 célula, arco de 120°, recarga 0,45 s).

| Entra | Sai |
|---|---|
| Materiais, lugar com permissão, saber da receita (ensinado ou aprendido) | Ferramenta; acesso a novos lugares e materiais |

**Ligações:** coleta; responsáveis (§5.7); relíquias (Lente); ensinar (§5.8: uma receita pode virar saber da vila).

**Status:** bastão de cobre **Feito**. Árvore de ferramentas: **V1** (proposta para entrar junto com a Etapa 4 ou com a C2). Desgaste de ferramentas: Proposta (ligado ao #12 Obsolescência).

---

### 5.4 Relíquias e níveis de identificação
**Objetivo:** a descoberta é o motor da progressão (D18, D24). "Achar coisas estranhas e ir entendendo aos poucos" é **um dos três focos da V1** (D24). Relíquias dão poder com preço (D40).

**Canon:** relíquias instaláveis no corpo são base do combate e da exploração (D11); V1 com níveis de identificação (D24); relíquias corrompem o corpo e o ambiente, e por isso ninguém foi ao máximo (D40). Inspiração: itens de uso único do Numenera, **só como ideia, com nomes nossos** (D40).

**Os 5 tipos (Proposta, narrativa §7.5):**
| Tipo | Em palavras simples | Regra principal |
|---|---|---|
| **Faísca** | Aparelho de uso único, muito forte | Você carrega no máximo 2 a 4 (a **Carga**). Acima disso, **Instabilidade**: dano, efeito colateral e uma mancha de poluição. Obriga a usar, não a guardar |
| **Engenho** | Aparelho reutilizável que pode quebrar | Cada uso aumenta o **Desgaste**. Estudar antes de quebrar dá pesquisa |
| **Enxerto** | Relíquia instalada no corpo | Habilidade permanente **daquele caído**. Fica no túmulo; volta com o Sinete; reinstala-se por cirurgia na vila |
| **Marca** | Mutação | Vem de poluição, Ardium ou Enxerto mal feito. Dá um poder e cobra um custo |
| **Curio** | Coisa sem uso claro | Alimenta a pesquisa e as pistas do mundo |

**Níveis de identificação (Proposta; junta a narrativa §7.5 e o plano Etapa 4):**
| Nível | Nome na tela | O que você sabe | Como sobe | Achados ganhos (a ajustar) |
|---|---|---|---|---|
| 0 | **???** (Estranho) | Só a forma: "um cilindro morno que zumbe" | Pegar e levar à vila | 1 |
| 1 | **Notado** | O tipo e o nome | Lente de leitura, ou um morador Curioso examina (1 dia) | 2 |
| 2 | **Entendido** | O efeito principal e o risco | Estudar na oficina: 3 dias + 1 de energia por dia | 3 |
| 3 | **Dominado** | Efeitos escondidos e uma pista da história dos Strata | Pesquisa longa (1 estação) **ou** trocar saber com outra vila | 5 |

- **Usar no nível 0** é permitido. O resultado segue a regra fixa do item (D16), só que você ainda não a conhece. É um risco de conhecimento, não de sorte.
- **Exemplo:** você acha um "cilindro morno que zumbe" no Fosso. Na vila, a Ana (Curiosa) o examina: é um **Engenho**, a *Luva de Ímã* (nível 1). Três dias na oficina: puxa metal de longe, mas magnetiza o corpo (nível 2). Uma estação de pesquisa: perto dos computadores de Riverfield, ela os desregula, e é uma pista sobre a Trama (nível 3).
- **Corrupção (D40):** cada uso de relíquia deixa um resto **no corpo** (pontos de Marca: 3 pontos = 1 Marca nova, a ajustar) e **no ambiente** (+0,05 de poluição na célula, a ajustar).

**Números iniciais:**
| Item | Valor | Status |
|---|---|---|
| Coisas estranhas no MVP | 8 | Plano Etapa 4 |
| Relíquias de exemplo | 10 (narrativa §4A.7) | Proposta |
| Carga de Faíscas | 3 | a ajustar |
| Desgaste de Engenho | quebra em 5 a 12 usos | a ajustar |

| Entra | Sai |
|---|---|
| Relíquias achadas em ruínas, ninhos, trocadas com Garimpeiros e Volantes; tempo e energia da oficina; moradores Curiosos | Achados; poderes; saberes da vila; pistas; Marcas; poluição |

**Ligações:** personagem (Achados, Enxertos, Marcas); grade (manchas, #29 Lixo de relíquias); troca (relíquia identificada vale mais, narrativa §4A.5 "Saber trocado"); morte (Enxertos no túmulo); moradores (quem tem Marca é estranhado).

**Status:** identificação com 8 objetos: **MVP (Etapa 4)**. Os 5 tipos completos: **V1 (C4)**.

---

### 5.5 Combate
**Objetivo:** perigo real e saque para a vila, sem virar jogo de ação (D6, anti-pilar). "Pequeno e bom" (narrativa §15.3, risco 3).

#### 5.5.1 Regras (Código)
- Tempo real. O combate decide no **passo da simulação** (a cada 10 passos = 0,5 s) e anima no quadro.
- **Dano = dano da arma − Grau do alvo.** Cada estágio de **Empenho** baixa 1 Grau do alvo e custa Fôlego.
- **Empenho:** segure o clique. A cada 0,35 s, mais um estágio (até 3). Solte para golpear.
- **Esquiva:** Espaço. Desloca 2,2 células em 0,2 s, custa 3 de Fôlego, recarga de 0,6 s.
- **Ninho:** gera inimigos enquanto existir. **Purificar** (segurar E por 6 s, gastando 1,5 de Fôlego por segundo) limpa a área em volta (raio 4) e dá **5 Achados**. Matar não dá Achados, só material (D18, pilar 2).
- **Ataques à vila:** a fauna do ninho ativo ataca a vila de tempos em tempos, **mais forte se a vila estiver poluída**.

**Exemplo do Grau:** o bastão dá 3 de dano. Contra o rato (Grau 0), 3 de dano. Contra o javali (Grau 2), só 1. Com 2 estágios de Empenho (4 de Fôlego), o Grau do javali cai para 0 e o golpe dá 3.

#### 5.5.2 Números iniciais (Código, `field.json` e `village.json`)
| Inimigo *(prov.)* | Vida | Grau | Dano | Alcance | Velocidade | Deixa | Papel |
|---|---|---|---|---|---|---|---|
| Rato-ferrugem | 4 | 0 | 1 | 0,9 | 3,6 | 1 material | Enxame rápido |
| Javali-lodo | 9 | 2 | 3 | 1,1 | 2,2 | 3 materiais | Pesado; prepara o golpe (0,7 s) |
| Sapo-cuspidor | 5 | 1 | 2 | 3,2 | 1,4 | 2 materiais | À distância; o cuspe deixa +0,08 de poluição |

| Ninho | Valor |
|---|---|
| Grau | 3 |
| Gera um inimigo a cada | 9 s (50% mais rápido em área poluída) |
| Vivos ao mesmo tempo | 4 |
| Raio de poluição em volta | 3 células, nível 0,75 |

| Ataque à vila | Valor |
|---|---|
| Primeiro ataque | dia 6 |
| Intervalo | a cada 8 dias |
| Tamanho | 2 + (poluição média da vila × 3) inimigos |

#### 5.5.3 Entradas, saídas e ligações
| Entra | Sai |
|---|---|
| Vida, Fôlego, arma, Empenho, posição; poluição (gera ninhos e ataques mais fortes) | Material contaminado; Achados (só purificando); morte do caído; dano a construções |

**Ligações:** grade (ninhos nascem da poluição; purificar limpa); personagem (Vida, Fôlego, Ofício Lutador +3 Vida e +1 dano); vila (muro com 12 de vida; construções com vida própria); problemas (#14 Ninho de mutados).

#### 5.5.4 Papéis de inimigo (do GDD 2024, adaptado)
| Papel (GDD 2024) | Hoje | V1 (Proposta) |
|---|---|---|
| Porradeiro (corpo a corpo) | Javali-lodo | Robô Laval desviado (Grau 4, pesado) |
| Atirador (à distância) | Sapo-cuspidor | Mercenário com estilingue (C3) |
| Granadeiro (área) | — | Mercenário com bomba de fumaça (deixa poluição na área, C3) |
| Monge (suporte) | — | Guardião Strata que cura ou protege os outros (O Fosso, C4) |

#### 5.5.5 Comportamento dos inimigos (máquina de estados simples)
```mermaid
stateDiagram-v2
    [*] --> Vagando
    Vagando --> Perseguindo: caído a menos de "aggro" células
    Perseguindo --> Preparando: no alcance
    Preparando --> Golpeando: depois do "windup"
    Golpeando --> Recarregando
    Recarregando --> Perseguindo
    Perseguindo --> Vagando: caído longe ou ninho purificado
```
O "windup" (tempo de preparo) é o **sinal** que o jogador lê para esquivar: 0,35 s (rato), 0,7 s (javali), 0,9 s (sapo).

**Status:** **Feito no código** (1 arma, 3 inimigos, ninho, ataques). Mais armas (1 por região), robôs, mercenários e guardiões: **V1 (C2–C4)**.

---

### 5.6 Personagem (o caído)
**Objetivo:** cada caído é uma pessoa diferente, com pouco a gerenciar. Canon: D3 (10 a 15 motivos para sair do céu), D16 (sem dados), D17 (vida normal), D18 (Achados perdem metade na morte).

**Os termos em palavras simples:**
| Termo | O que é | Exemplo |
|---|---|---|
| **Vida** | Quanto dano você aguenta. Zero = morte | 10 pontos; o javali tira 3 |
| **Fôlego** | Uma barra de energia para esforços: Empenho, esquiva, purificar | 10 pontos; recupera 2,5 por segundo depois de 0,8 s sem gastar |
| **Empenho** | Esforço extra: segurar o botão gasta Fôlego e deixa a tarefa mais fácil | 2 estágios = −2 Grau, custa 4 de Fôlego |
| **Grau** | Quão difícil é uma coisa, de 0 a 10, mostrado na tela em pontinhos | Fechadura Grau 3, inimigo Grau 2, conversa Grau 4 |
| **Achados** | A "experiência" deste jogo. Ganha-se descobrindo, não matando | Ler uma ruína: 3; purificar um ninho: 5 |
| **Jeito** | O temperamento. Dá um desconto fixo em um tipo de tarefa (Proposta) | Teimoso: Empenho em combate custa 1 a menos |
| **Ofício** | A profissão. Muda os números de base | Andarilho: anda mais rápido e tem +2 de Fôlego |
| **Origem** | Por que saiu do céu. Dá um objetivo e um bônus | Guarda empurrado: +1 de dano; objetivo: descobrir quem o traiu |
| **Enxerto / Marca** | Relíquias no corpo e mutações (§5.4) | Olho de Vidro: vê no escuro |

**A frase do caído:** "Sou um(a) **[Jeito] [Ofício]** que **[Origem]**." Ex.: "Sou uma **Curiosa Inventora** que **sobreviveu a um acidente na tempestade**."

**Regras:**
- Sem atributos de mesa (força, destreza). Sem dados (D16): se o Grau, depois do Empenho, for menor ou igual ao seu nível na tarefa, dá certo (Proposta para tarefas fora do combate).
- **Achados** têm três usos (Proposta): **ensinar a vila** (saber permanente, §5.8), **evoluir o caído** (melhorar o Jeito: −1 no custo de Empenho de um tipo de tarefa) ou **pagar estudos** de relíquias.
- **Descanso (Proposta):** Respiro (rápido, só Fôlego), Acampamento (recupera Vida, passa o tempo, risco de ataque) e Noite na vila (completo).
- **Reviravolta (Proposta, demo/C5):** um cartão que não pausa: "A tempestade chega mais cedo. Aceitar: +2 Achados." No máximo uma por expedição.

**Números iniciais (Código, `field.json`):**
| Item | Valor |
|---|---|
| Vida / Fôlego | 10 / 10 |
| Velocidade | 3,2 células/s (na água, 45%) |
| Recupera Vida | 0,1/s depois de 6 s sem dano |
| Alcance de interagir e plantar | 1,6 células |
| Escolha de sucessor | 1 entre 3 |
| Jeitos | Teimoso, Curioso, Gentil, Astuto, Bruto, Sonhador |
| Ofícios | Lutador (+3 Vida, +1 dano) · Inventor (+2 Fôlego, purifica 30% mais rápido) · Andarilho (+0,6 velocidade, +2 Fôlego) · Falante (+1 Vida, +1 Achado por descoberta) |
| Origens no código | Guarda (+1 dano; sempre o 1º caído) · Tempestade (+0,4 velocidade) |

**Ligações:** combate; relíquias; morte (D18); vila (ensinar); troca (Falante e Voz de Eco baixam o Grau de conversas).

**Status:** Vida, Fôlego, Empenho, Grau, Achados, 6 Jeitos (só nomes), 4 Ofícios e 2 origens: **Feito**. Efeito dos Jeitos, 10 a 15 origens e objetivo de origem com aposentadoria: **V1 (C6)**. Reviravolta: **V1 (C5)**.

---

### 5.7 Morte, sucessão, Sinete e responsáveis por lugar
**Objetivo:** a morte não é castigo para a vila, mas é um recomeço social para o jogador. Canon: D2 (sem penalidade para a vila), D18, D19, D30.

#### 5.7.1 O que acontece quando o caído morre
| Passo | O que acontece | Status |
|---|---|---|
| 1. Túmulo | Fica onde ele morreu, com a mochila, os Enxertos, metade dos Achados não gastos e o **Sinete** | Túmulo e Achados: Código. Sinete: Etapa 4 |
| 2. Diário | Mapas e ruínas lidas viram **rumores** para o próximo | V1 (Proposta) |
| 3. Escolha | A vila oferece **3 caídos** com frases sorteadas; você escolhe com 1, 2 ou 3 | Código |
| 4. Chegada | O novo caído **não é responsável por nada** (D30) | Etapa 4 |

**Quanto se perde (D18, Código):** os Achados não gastos caem pela metade (`death_keep_fraction = 0,5`). Exemplo: morreu com 9 Achados sem ensinar → 4 ou 5 ficam no túmulo; o resto some.

#### 5.7.2 Responsáveis por lugar (D30)
**Em palavras simples:** cada lugar da vila (forja, horta, oficina, armazém, cozinha, gerador, enfermaria…) tem **um dono do serviço**, o responsável. Só ele, ou quem ele autorizar, usa o lugar. A permissão é **por lugar, não por item** (D30).

| Regra | Como funciona | Base |
|---|---|---|
| Quem constrói vira responsável | Construiu a oficina? A oficina é sua até você morrer ou passar adiante | Proposta (plano Etapa 4) |
| Lugar sem responsável | **Para de funcionar** (narrativa §9.2) | Proposta (⚠ ver pergunta G4) |
| O caído morre | Os lugares dele ficam **vagos** | D30 |
| Ganhar acesso | **Amizade** com o responsável (ele autoriza), **construir** um lugar novo, ou a **vila escolhe** (voto em Assembleia) | D30 + Proposta |
| Achar um responsável para um lugar vago | **Contratar** de outra vila (troca ou favor), **convencer** um morador, **treinar** gastando Achados, ou **nova geração** | D30 |
| Tudo gasta tempo | Nenhum jeito é instantâneo | D30 |
| "Fazer junto" protege | Lugar feito em cooperativa **não fica vago** quando um caído morre: o grupo continua | D26 + Proposta |

**Exemplo:** a Cida é responsável pela estufa; você (caído 1) era responsável pela oficina. Você morre. O caído 2 chega: a estufa continua (é da Cida), mas a oficina está vaga e parou. O caído 2 pode: conversar com o Bento até ele aceitar a oficina (2 a 4 dias); ou ganhar a amizade da Cida para usar a estufa; ou construir uma bancada nova, que será dele.

**Números iniciais (a ajustar):**
| Jeito de preencher | Tempo |
|---|---|
| Convencer um morador | 2 a 4 dias |
| Treinar (gastar Achados) | 3 Achados + 3 dias |
| Contratar em Riverfield | 1 troca ou 1 favor + espera da caravana (até 10 dias) |
| Nova geração | ~2 anos de jogo (§5.9) |
| Migração de saves antigos | Lugares antigos ficam com o morador mais próximo (plano Etapa 4) |

#### 5.7.3 O Sinete
**Em palavras simples:** um implante no pescoço que prova quem você era. O novo caído leva o Sinete do anterior à vila e diz "olha, ele morreu": isso dá direito a **pedir as coisas** do anterior. Nome *(prov.)*.

| Limite (D30: "medido para não ficar fácil demais") | Valor (Proposta) |
|---|---|
| Devolve coisas, **não cargos** | Mochila, Enxertos, ferramentas |
| Cada pedido custa | 1 dia de trabalho para a vila **ou** 1 favor |
| Buscar o túmulo | Pode ser uma missão se ele estiver longe ou numa área perigosa |
| Prazo | A vila guarda os itens por 1 ano; depois redistribui |

#### 5.7.4 Outros caminhos
| Caminho | Regra | Status |
|---|---|---|
| **Aposentar** | Cumpriu o objetivo da origem? O caído fica na vila como morador especialista, **mantendo os lugares** | V1 (C6), Proposta |
| **Rediva** | Bebida com ingredientes dos três povos; no máximo 1 por ano (Proposta) | V1 (C6) |
| **Lazara** | Máquina Strata, sem magia; **cada volta custa uma memória** (D19): perde um saber ou troca um Jeito | V1 (C6) |
| **"Deixar e criar outra"** | O novo caído recomeça em outro lugar; a vila antiga vira comunidade do mundo | **Depois** (⚠ conflita com D5, narrativa §10.5) |

**Ligações:** personagem; vila; moradores (Confiança); governo (Assembleia aceita mais rápido; Coroa gera Crise de sucessão #34); co-op futuro (quem sai vira morador da IA, D5).

**Status:** túmulo, metade dos Achados, escolha entre 3: **Feito**. Responsáveis e Sinete: **MVP (Etapa 4)**. Rediva, Lazara, aposentar: **V1 (C6)**.

---

### 5.8 Vila e construção
**Objetivo:** o centro do jogo (D1). A vila é onde tudo chega e de onde tudo sai.

**Regras (Código):**
- **Fundar (F):** em qualquer lugar a pelo menos 8 células de um ninho. A vila tem raio 6 e começa com 3 de material contaminado no estoque.
- **Construir (B, depois 1 a 6, clique direito para pôr):** a até 2,5 células do caído, pagando do estoque da vila.
- **Energia:** painéis produzem, outros prédios consomem. Teto de 10 de energia guardada.
- **Ensinar (T):** gastar Achados no coração da vila para criar um **saber permanente da vila**. Fica mesmo quando o caído morre (D18).

**As 6 construções (Código, `village.json`):**
| Construção | Custo | Faz | Energia | Vida |
|---|---|---|---|---|
| Painel solar | 3 material | +2 de energia (cai na Umbra) | +2 | 6 |
| Oficina | 4 material | Converte 2 material contaminado → 1 peça | −1 | 10 |
| Cisterna | 2 material + 1 peça | +0,03 de umidade por dia, raio 3 | — | 8 |
| Estufa | 2 material + 2 peças | +1 semente e +2 comida por dia; aduba | −1 | 6 |
| Filtro | 3 material + 2 peças | Limpa 0,02 de poluição por dia, raio 3 | −1 | 8 |
| Muro | 1 material | Bloqueia | — | 12 |

**Os 4 saberes (Código):**
| Saber | Custo em Achados |
|---|---|
| Sabedoria da água | 3 |
| Compostagem | 4 |
| Ajuste solar | 5 |
| Muros de pedra | 6 |

**Proposta para a V1:**
- **Lugares com responsável** (§5.7) e **construções por povo**: telhado vivo (Riverfield), estufa a vapor (Caldera), pipa de carga, forja de cobre, enfermaria, armazém, cozinha, praça (energia cinética, §5.12).
- **Saúde do recurso:** rio, pasto e floresta se esgotam se usados além do que recuperam (narrativa §8.2).
- **Livro de Acordos** *(prov.)*: regras da vila, cada uma com ganho e custo. Ex.: "Turno de 6 h" → −10% de produção, +ânimo. Assinar é fácil; desfazer custa Confiança.
- **Tamanho:** a vila cresce de raio 6 para 10 e 14 conforme o número de moradores (a ajustar). D8: "do tamanho que quiser".

| Entra | Sai |
|---|---|
| Materiais, energia, moradores, Achados, permissão | Comida, sementes, peças, energia, limpeza da grade, defesa, saberes, moradores novos |

**Ligações:** quase tudo. Grade (filtro, cisterna, estufa); combate (ataques); moradores; energia; troca; problemas.

**Status:** fundar, 6 construções, energia, ensinar 4 saberes: **Feito**. Lugares com responsável: **Etapa 4**. Construções por povo, Livro de Acordos, saúde do recurso: **V1**.

---

### 5.9 Moradores, relações e nova geração
**Objetivo:** pessoas com vontade própria, que fazem a vila funcionar e que podem ir embora. Pilar 3.

**Regras (Código):**
- **Utility AI** (o jeito do The Sims): cada construção "anuncia" o que oferece (água, comida, trabalho) e o morador escolhe a de maior peso.
- Aparece **1 morador a cada 2 construções**, até 5.
- Fome sobe 0,2 por dia; sede, 0,25. Ao chegar a 1,0, o morador **vai embora**.
- Pesos de escolha: beber 1,2 · comer 1,0 · plantar 0,35 · trabalhar 0,3 · passear 0,05.

**Proposta para a V1:**
| Sistema | Regra | Números (a ajustar) |
|---|---|---|
| **Confiança** | 0 a 100 com cada morador e com cada grupo (refugiados, ex-céu, Laval) | Começa em 30. Ajudar +5; quebrar acordo −15; "fazer junto" +3 com o grupo inteiro |
| **Ânimo** | Por grupo, como em Against the Storm. Baixo = trabalha devagar; muito baixo = vai embora | 0 a 100. Abaixo de 30: −25% de trabalho. Abaixo de 10: sai |
| **Ofício do morador** | Cada morador tem um gosto (planta, constrói, estuda, cozinha) | Trabalha 25% mais rápido no ofício que gosta |
| **De onde vêm** | Refugiados da Umbra (a maior parte), Volantes aposentados, Laval exilados, desertores, caídos aposentados, contratados, filhos | Onda de refugiados depois de cada Umbra: 2 a 5 pessoas |
| **Relações** | Dois moradores com Confiança alta entre si podem formar família | Depois de 1 estação juntos |
| **Nova geração** | A criança vira adulta em **~2 anos de jogo** (6 a 8 h). Tende ao ofício dos pais e aprende mais rápido com eles | 2 anos (narrativa §9.5) |
| **Teto** | Moradores na V1 | 12 a 20 (ver pergunta G8) |

**Exemplo:** depois da Umbra chegam 3 refugiados. A Nina (Riverfield) odeia caídos: Confiança 10 com você. Se você acolher os refugiados e dividir a comida, a Confiança do grupo "refugiados" sobe; a Nina muda de ideia em uma estação. Se fechar a porta, os refugiados viram bando (#9).

| Entra | Sai |
|---|---|
| Comida, água, abrigo, trabalho, Confiança, acordos | Trabalho, ideias ("deixar melhorar", §5.10), responsáveis, filhos, problemas sociais |

**Ligações:** vila; responsáveis; governo; problemas; troca (contratar); Umbra (refugiados).

**Status:** utility AI, fome, sede, ir embora, até 5 moradores: **Feito**. Confiança, ânimo, relações: **V1 (Etapa 4 e C6)**. Crianças: **V1 (C6)**.

---

### 5.10 Governo, Concentração de Poder e "deixar melhorar"
**Objetivo:** fazer o jogador sentir o tema punk: **o poder corrompe** (D39), e o jogador pode virar o que critica. Canon: D26 (3 respostas, "fazer junto" favorecido), D39, D10 (rei é válido, depois da V1).

#### 5.10.1 "Deixar melhorar" (D26)
Um morador propõe crescer: melhorar a horta, abrir uma oficina, estudar uma relíquia, cuidar de um setor. Você responde:

| Resposta | O que acontece | Números (a ajustar) |
|---|---|---|
| **Permitir** | Ele cresce e a vila produz mais. Ele ganha poder próprio e pode querer cargo, herança ou monopólio | +20% de produção no lugar; Concentração +3; chance de #2, #3, #15 |
| **Fazer junto** (favorecido) | Cresce mais devagar; o poder fica dividido; o lugar não fica vago na morte | +12% de produção; +10 de ânimo para quem trabalha lá; Confiança +3 com o grupo; Concentração −3 |
| **Negar ou centralizar** | Você mantém o controle; a Confiança cai; a vila estagna | 0%; Confiança −10 com o morador; Concentração +5 |

**Frequência:** uma proposta a cada 5 a 8 dias por vila (a ajustar).

#### 5.10.2 Concentração de Poder (Proposta, narrativa §9.3)
**Em palavras simples:** um medidor de 0 a 100 que mostra se a sua vila está virando "a comitiva" que você criticava em Solenne.

| Sobe com | Desce com | Efeitos (a ajustar) |
|---|---|---|
| Negar, centralizar, aceitar herança de cargos, dar cargo ao "CEO da ideia", conquistar, turno obrigatório | Fazer junto, assembleia, rodízio, partilha | 40+: problemas de poder ficam 2× mais prováveis. 70+: Crise de sucessão (#34) ao morrer; vizinhos desconfiam (−Confiança). Decisões ficam mais rápidas (o lado bom) |

#### 5.10.3 Formas de governo da vila (Proposta, narrativa §9.4)
| Forma | Velocidade de decisão | Ao morrer o caído | Concentração |
|---|---|---|---|
| **Assembleia** | Lenta (votos levam 1 a 3 dias) | Suave: o novo é recebido como morador e ganha voz | Desce 1 por estação |
| **Conselho de especialistas** | Rápida e técnica | Os responsáveis continuam; o novo precisa ser aceito por eles | Neutra |
| **Coroa** | Imediata | Vazio de poder: um morador forte quer o trono (#34) | Sobe 1 por estação |

**Exemplo:** em Coroa você constrói 3 prédios por semana porque ninguém vota. Quando você morre, o Hugo, guarda do armazém, se declara líder. O novo caído precisa convocar assembleia (perde controle) ou disputar com ele (rápido, gera Ressentimento).

**Ligações:** problemas (#3, #10, #15, #20, #34); morte; moradores; conquistar (§5.16).

**Status:** **V1** (Etapa 4 para "deixar melhorar"; o resto em C5). Coroa como caminho para rei: **Depois** (C9).

---

### 5.11 Troca sem dinheiro
**Objetivo:** uma economia que funciona sem moeda e mostra que o problema é o **acúmulo**, não o dinheiro. Canon: D35 (não existe dinheiro; tudo é troca; cada comunidade produz o que precisa). Lore: narrativa §4A.5.

**Regras (Código):** a **caravana de Riverfield** chega no dia 4 e depois a cada 10 dias, fica 3 dias no coração da vila. Com ela por perto, **G** abre a troca. Ofertas fixas:
| Você dá | Você recebe |
|---|---|
| 3 material contaminado | 1 peça |
| 3 comida | 3 sementes |
| 2 peças | 5 material contaminado |

**Regras (Proposta para a V1):**
| Forma | Como funciona no jogo | Números (a ajustar) |
|---|---|---|
| **Balança** *(prov.)* | Cada lado põe coisas até equilibrar. O **peso** de cada coisa muda por lugar: o que é raro lá pesa mais | Peso = base × necessidade do lugar (0,5 a 2,0) |
| **Saturação** | Quanto mais você troca o mesmo item no mesmo lugar, menos ele pesa | −10% por troca; volta 5% por dia |
| **Favor** | "Fico devendo uma." Anotado e cobrável: um morador emprestado, ajuda num ataque | Até 3 favores abertos por vila |
| **Acordo** | "Dou X por estação, você me dá Y." Quebrar custa Confiança com todos que souberem | −15 de Confiança ao quebrar |
| **Crédito de confiança** | Com Confiança alta, leva agora e devolve depois | Confiança 60+: até 1 estação de prazo |
| **Trabalho trocado** (mutirão) | Emprestar um morador ou você mesmo | "1 semana na forja = 1 ferramenta de cobre" |
| **Saber trocado** | Ensinar uma técnica ou identificar uma relíquia | Nível 3 de identificação (§5.4) |

**Exemplo:** em Caldera, 1 cesto de comida fresca pesa 4 (eles têm pouca); 1 barra de metal pesa 1. Você troca 2 cestos por 8 barras. Na terceira troca do mesmo dia, o cesto já pesa 3,2. Em Riverfield, o mesmo metal pesa 3: levar metal de Caldera para Riverfield é a "rota" que vale a pena.

**Entra:** produção da vila, Confiança, favores, saberes. **Sai:** materiais que a sua região não tem, moradores contratados, acesso a lugares.

**Ligações:** economia (§6); facções (§5.15); problemas de "capitalismo" (#2 Monopólio de troca, #23 Dívida de favores, #26 Cartel de rotas); personagem (o Falante baixa o Grau da conversa).

**Status:** caravana com 3 ofertas fixas: **Feito**. Balança, favores, acordos: **V1** (Etapa 4 e C1).

---

### 5.12 Energia
**Objetivo:** a grande escolha do jogo: **limpa e lenta, ou suja e rápida** (D12). E a pergunta central: de quem é o sol?

**Regras (Código):** painéis produzem 2 cada; oficina, estufa e filtro consomem 1 cada; teto de 10 guardados. Sem energia, o prédio para. Na Umbra, a luz cai e o painel rende menos.

**Fontes de energia (Proposta, narrativa §11):**
| Fonte | Onde | Rende (a ajustar) | Polui | Problema | Na V1 |
|---|---|---|---|---|---|
| Sol (painel) | Qualquer lugar | 2 por painel; × luz da célula | Não | Para na Umbra | **Código** |
| Rio e moinho | Beira do rio (Riverfield ensina) | 3 por moinho, estável | Não | #8 Tragédia dos comuns | V1 (C1) |
| Vapor e calor da terra | Perto da montanha (Caldera ensina) | 4 por poço de vapor | Não | Só perto da montanha | V1 (C2) |
| Fóssil (carvão, gás) | Poços da Fumara, carvão Laval às escondidas | **6 (2 a 3×)** | **Muito** (+0,05/dia em raio 4) | Fuligem reduz os painéis (a espiral) | V1 (C3) |
| Ardium | Fundo da montanha, mercado negro | 10 | Radiação, Marcas | #28 Ardium barato | V1 (C3) |
| **Cinética** (Proposta, ideia do Giovanni) | Praça, pista de dança, pedal | 0,2 por pessoa dançando; nunca mais que 3 no total | Não | #33 Pedal forçado | Parte na V1 (o **Baile da Umbra**), resto depois |

**Energia cinética em palavras simples:** gente que anda, corre e dança gera um pouco de energia. É pouca, mas é de todos. **O Baile da Umbra** *(prov.)*: quando a Umbra passa, a vila mantém as luzes acesas dançando. Dá energia de emergência e **ânimo** (+15, a ajustar). O cansaço limita: cada morador dança no máximo 1 noite em 3. **Status: Proposta.**

**Ligações:** vila; grade (fóssil polui, fuligem); Umbra; facções (Fumara, Caldera); problemas (#21 Energia sobrando, #28, #33).

**Status:** sol e consumo: **Feito**. Rio, vapor, fóssil, Ardium: **V1 (C1–C3)**. Cinética: Proposta.

---

### 5.13 A Umbra e o calendário
**Objetivo:** o grande evento do ano: o reino que não polui tira a luz de todos (tema central). Canon: D14 (ano de 3 a 4 h, passa uma vez por ano), D22 (levado pelos ventos; data varia um pouco).

**Calendário (Código):**
| Item | Valor |
|---|---|
| Dias por ano | 120 |
| Passo da simulação | 0,05 s; **40 passos = 1 dia** (1 dia = 2 s em 1×: **protótipo acelerado** ⚠) |
| Velocidades | Pausa, 1×, 3×, 10× (teclas 1 a 4; P pausa) |
| Painel aberto | O tempo anda a 25% (não pausa: o mundo segue vivo) |
| Grade ecológica | 1 vez por dia |
| Decisões de combate | A cada 10 passos (0,5 s) |

**Proposta para a C1 (cumprir D14):** 1 dia = **1,75 min** em 1× → 120 dias = **3,5 h**. Noite = 30% do dia; dormir na vila pula a noite. Estações de 30 dias (§4.3).

**A Umbra (Código, `umbra.json`):**
| Item | Valor | Em palavras |
|---|---|---|
| Dia base | 60 do ano | No meio do ano |
| Variação | ± 12 dias (pela semente) | A data muda um pouco a cada ano (D22) |
| Duração | 8 dias | |
| Largura da faixa | 45% do vale | Uma faixa de sombra atravessa o mapa |
| Luz mínima | 15% | |
| Direção | Sorteada pela semente a cada ano | |
| Alcance | 48 células | |
| Aviso | 3 dias antes | Pássaros fogem (visual, Proposta) |

**Efeitos (Código + Proposta):** plantas crescem a 30% (Código); painéis rendem × luz (Código); refugiados chegam depois (#9, Proposta); Volantes e Cais abertos (C1, C7); Baile da Umbra (Proposta). **Fome de Solenne** (Proposta): a cada ano a Umbra dura +1 dia (teto 14), porque os Núcleos enfraquecem (narrativa §4.2).

**Ligações:** grade; energia; moradores; troca (Volantes); problemas (fator UMBRA).

**Status:** Umbra com data e direção variáveis: **Feito**. Ano de 3 a 4 h, dia e noite, luz dinâmica: **V1 (C1)**.

---

### 5.14 Problemas sociais por semente
**Objetivo:** manter o jogo vivo com situações que nascem da simulação, como em RimWorld. Canon: D29 (8 no protótipo, 20 na V1; resolvidos às vezes com diálogo, às vezes com ação), D33 (ritmo escolhível depois da V1; na V1 só Ventania). Lista completa e detalhe: narrativa §13.4 e §13.5.

**Regras (Proposta, narrativa §13.1):**
- A semente define **8 fatores** de 0 a 3: ÁGUA, GOV, RUÍNA, FÉ, DESIG, UMBRA, MONO, FUMO. Eles mudam com o jogo.
- **Peso de cada problema** = `base × (1 + soma de k × fator) × fase × tensão`, no máximo 100.
- O mesmo problema não volta antes de 1 estação. Resolver deixa um marco na Crônica e muda os fatores.
- **Ventania** (único na V1): a tensão começa em 0,5 e sobe 0,1 por estação sem crise grande; depois de uma crise grande, cai para 0,5 (a ajustar).
- **Cada problema tem duas respostas** (A e B), uma de diálogo e outra de ação, sempre que possível. Nenhuma é "a certa".

**Como um problema aparece na tela (Proposta):**
```mermaid
flowchart LR
    S[Sinal: um morador reclama,<br/>um ícone no lugar] --> C[Cartão do problema<br/>com 2 respostas]
    C --> A[Resposta A: diálogo<br/>teste de Grau com Empenho]
    C --> B[Resposta B: ação<br/>construir, limpar, expulsar]
    A --> R[Consequência + fatores mudam + Crônica]
    B --> R
```

**Os 8 do MVP:** ⚠ a narrativa propõe #1, 2, 4, 7, 8, 9, 13, 14; o plano dá outros exemplos ("a cisterna vaza", "um morador quer ir embora", "um bicho ronda a horta"). **Recomendação:** usar os 8 da narrativa, porque já têm duas respostas desenhadas; os exemplos do plano viram **variações** deles (a cisterna vaza = #13 Seca; o bicho na horta = #14 Ninho de mutados).

| # | Problema | Resposta de diálogo | Resposta de ação |
|---|---|---|---|
| 1 | Superprodução | Doar aos vizinhos (Confiança +) | Armazém maior (o ciclo volta maior) |
| 2 | Monopólio de troca | Virar cooperativa (−10% produção) | Deixar (Concentração +) |
| 4 | Greve | Negociar turno (DESIG −1) | Trocar por refugiados (Ressentimento) |
| 7 | Dependência de um recurso | Combinar troca com Riverfield | Diversificar construindo |
| 8 | Tragédia dos comuns | Acordo de cotas | Pegar antes (o recurso morre) |
| 9 | Migração pela Umbra | Acolher (mão de obra, fome curta) | Fechar o muro (viram bando) |
| 13 | Seca | Pedir água a Riverfield (favor) | Cisternas e canais |
| 14 | Ninho de mutados | — | Purificar (Achados) ou caçar (volta) |

**Ligações:** todos os sistemas sociais; grade (#8, #13, #14); governo; Crônica.

**Status:** **MVP (Etapa 4)** para os 8; **V1 (C5)** para os 20 e a Crônica completa.

---

### 5.15 Facções e comunidades de entrada difícil
**Objetivo:** cada comunidade é uma resposta diferente a "quem decide sobre a energia?" e tem regras próprias de entrada. Canon: D27 (V1 = Riverfield e Caldera), D36 (três caminhos), D37 (Solenne e Caldera fechadas), D38 (opções sempre abertas). Lore: narrativa §4.3, §4.4, §4A.

| Comunidade | Na V1 | Aberta? | O que oferece | O que quer | Entrada (Proposta, narrativa §4A) |
|---|---|---|---|---|---|
| **Riverfield** | Sim | **Aberta** | Comida, fibra, água, energia do rio, mão de obra | Ferramentas, remédio, peças, relíquias identificadas | Chegar e ajudar → 1 estação → voto da assembleia |
| **Caldera** | Sim (C2) | **Fechada** (D37) | Metal, ferramentas, cobre, conserto | Comida, madeira, fibra, filtros, reconhecimento | A Boca (troca) → Prova do Calor (1 estação) → padrinho → aprendizado (2 anos) → licença |
| **Cais dos Volantes** | Sim (C7) | Só troca | Vidro-espelho, sementes de estufa, remédios | Comida fresca, metal, água pura | Morar em Solenne: **Depois** |
| **Volantes** | Sim (C1) | Neutros | Rotas, boatos, carga | Relíquias e mercadorias | — |
| **Fumara** | Sim (C3) | Secreta | Combustível, máquinas fortes | Terras, poços, Ardium | Aliar-se é o caminho da "escuridão" (D4) |

**Regras (Proposta):**
- **Confiança por comunidade** (0 a 100) libera trocas, saberes, contratação e etapas de entrada.
- **Nada fecha para sempre** (D38): ser recusado em Caldera dá uma "ficha de borda"; tenta-se de novo depois de 1 ano com outro padrinho (P13). Um novo caído começa sem a marca.
- **Três eixos de mentalidade** por comunidade: Centralizada ↔ Distribuída, Extrai ↔ Regenera, Fechada ↔ Aberta (narrativa §4.4). Eles mudam com o que você faz (§5.16).

**Ligações:** troca; conquistar e convencer; problemas; personagem (entrar em Caldera custa anos e talvez uma Marca).

**Status:** caravana de Riverfield: **Feito**. Riverfield como lugar: **Etapa 4**. Caldera: **C2**. Fumara: **C3**. Cais: **C7**.

---

### 5.16 Conquistar, convencer e transformar
**Objetivo:** a fase "Mundo": mudar as outras comunidades. Canon: D31 (conquistar à força é sempre possível, mais rápido, mas depois os moradores trabalham mal, fogem ou se revoltam). Lore: narrativa §8.3.

| Caminho | Como | Velocidade | Custo | Status |
|---|---|---|---|---|
| **Conquistar** | Expedição armada, tomar o centro | Rápida (1 a 3 dias) | **Ressentimento** | Canon (D31) |
| **Convencer** | Comércio, festivais, refugiados bem recebidos | Lenta (1 a 3 anos) | Tempo e recursos | Proposta |
| **Transformar** | Fazer junto: ensinar, mandar moradores, construir juntos | Média | A comunidade vira **aliada autônoma**, não súdita | Proposta |
| **Revoltar-se** | Apoiar quem está embaixo numa comunidade injusta | Variável | Pode virar guerra | Proposta (Depois) |

**O Ressentimento (Proposta para D31):** medidor de 0 a 100 na comunidade conquistada. Começa em 80.
| Efeito | Regra (a ajustar) |
|---|---|
| Trabalham mal | Produção × (1 − Ressentimento/160): com 80, a produção cai pela metade |
| Fogem | A cada estação, 10% dos moradores vão embora se o Ressentimento passar de 50 |
| Se revoltam | Acima de 60, Greve (#4) e Fragmentação (#20) ficam 3× mais prováveis |
| Cura | −5 por estação sozinho; −10 extra por estação com um lugar "feito junto" |

**Exemplo:** você toma Riverfield à força em 2 dias e ganha o porto. Por 2 a 3 anos ela rende metade, perde gente e faz greve. Convencer levaria 2 anos, mas ela renderia 100% e mandaria moradores para você.

**Na V1:** conquistar e convencer **Riverfield e Caldera**. Transformar, revoltar-se e as outras comunidades: Depois.

**Status:** **V1** (camada a definir: proposta C5 ou C6). Hoje não existe no código.

---

### 5.17 Determinismo e semente
**Objetivo:** o resultado das ações é previsível (D16) e todo bug pode ser reproduzido.

**Em palavras simples:**
- **Determinístico** = o jogo não sorteia se a sua ação dá certo. Se você tem o Grau, funciona.
- **Semente** = um número que gera o mundo. **Mesma semente + mesmas ações = mesmo mundo.**

| O que a semente decide | O que **nunca** é sorte |
|---|---|
| O mapa (rios, rochas, lagos), a poluição inicial, a data e a direção da Umbra a cada ano, os fatores dos problemas, as frases dos sucessores, o saque, quem empurrou o primeiro guarda (D25) | Acertar um golpe, abrir uma fechadura, convencer alguém, identificar uma relíquia |

**Regras técnicas (Código, ADR-003):**
- Semente padrão: 20261208.
- Toda ação do jogador vira um **comando** (`{"type": "plant", "x": 10, "y": 5}`).
- A aleatoriedade usa geradores com semente, nunca `randf()` solto.
- O save guarda a semente e o estado; abrir o mesmo save e repetir os mesmos comandos dá o mesmo resultado.

**Ligações:** tudo. É a base do co-op futuro (os comandos viajam pela rede) e dos relatórios de bug.

**Status:** **Feito no código.**

---

## 6. Economia

### 6.1 Recursos: fontes e sumidouros
"Fonte" é de onde o recurso entra no jogo. "Sumidouro" é por onde ele sai. Uma economia saudável tem os dois.

| Recurso | Fontes (de onde vem) | Sumidouros (para onde vai) | Renovável | Polui | Status |
|---|---|---|---|---|---|
| Comida | Estufa (+2/dia), plantar, pescar, troca | Moradores (fome 0,2/dia cada), troca, apodrece (Proposta) | Sim | Não | Código (estufa) |
| Água limpa | Rio limpo, cisterna, filtro | Moradores (sede 0,25/dia), plantas | Se o rio estiver limpo | Não | Parcial |
| Sementes | Início (6), planta madura (1 a cada 3 dias), estufa (+1/dia), troca | Plantar | Sim | Não | Código |
| Material contaminado | Inimigos (1 a 3), início da vila (3), troca | Construir, oficina (2 → 1 peça), troca | — | Sim, até ser limpo | Código |
| Peças | Oficina, troca | Cisterna, estufa, filtro, troca | — | Não | Código |
| Energia | Painel (+2), rio, vapor, fóssil, cinética | Oficina, estufa, filtro (−1 cada); teto de 10 | Depende | Depende | Código (sol) |
| Madeira, fibra, bambu | Coleta com ferramenta | Construir, ferramentas | Sim, se replantar | Pouco | V1 |
| Pedra, argila, sucata, vidro de ruína, cobre-verde | Coleta, ruínas | Construir, ferramentas | **Não** | Não | V1 |
| Metal | Caldera, ruínas, robôs | Ferramentas, máquinas | Não | Sim (forja) | V1 (C2) |
| Remédio | Ervas, troca | Curar | Sim | Não | V1 |
| Combustível fóssil | Fumara, carvão Laval | Máquinas fósseis | Não | **Muito** | V1 (C3) |
| Ardium | Fundo da montanha, mercado negro | Energia, Enxertos fortes | Não | Radiação | V1 (C3) |
| Relíquias | Ruínas, ninhos, Garimpeiros, Volantes | Usar (Faíscas queimam), quebrar (Engenhos), troca | Não | Algumas | Etapa 4 / C4 |
| **Achados** | Descobrir, purificar (5), ler ruína (3), identificar | **Ensinar** (3 a 6 por saber), evoluir o caído, estudos, **morte (−50%)** | — | Não | Código |
| Confiança | Ajudar, trocar bem, fazer junto | Quebrar acordos, negar, conquistar | — | — | V1 |
| Favores | Ajudar outra vila | Cobrados por ela | — | — | V1 |

### 6.2 A troca entre vilas
- **Cada região tem o que a outra não tem:** a sua vila produz o que o seu terreno dá; Riverfield tem comida e fibra; Caldera tem metal.
- **Rotas que valem a pena:** levar o que é barato aqui para onde é caro lá (§5.11, exemplo da balança). Sem moeda, o "lucro" é fazer o recurso chegar onde ele faz falta.
- **Os Volantes** são o atalho: trocam qualquer coisa, mas pedem mais. Depender deles abre o #23 (Dívida de favores) e o #26 (Cartel de rotas).

### 6.3 Como evitar o acúmulo infinito
O tema do jogo é que **acumular é o problema** (narrativa §4A.5). Então o próprio sistema freia o acúmulo:

| Freio | Como funciona (Proposta, a ajustar) | Liga com |
|---|---|---|
| **Comida apodrece** | Comida acima de 10 dias de consumo da vila perde 5% por dia | #1 Superprodução |
| **Armazém tem teto** | Cada armazém guarda 100 unidades; construir mais custa e gera o #1 | Vila |
| **Energia tem teto** | 10 guardados (Código); sobra queima máquinas (#21) | Energia |
| **Saturação da troca** | O mesmo item pesa menos a cada troca no mesmo lugar | Troca |
| **Carga de Faíscas** | No máximo 3; acima disso, Instabilidade | Relíquias |
| **Desgaste** | Engenhos e ferramentas quebram | #12 Obsolescência |
| **Achados perdem metade** | Guardar Achados é arriscado; ensinar é a jogada certa | D18 |
| **Concentração de Poder** | Acumular cargos atrai problemas de poder | Governo |
| **"A coisa que vira moeda"** | Se um item começa a valer para tudo, o #7 aparece | Problemas |

---

## 7. Progressão e curva

### 7.1 O que o jogador faz em cada faixa de horas (V1)
| Horas | Fase (narrativa §8) | O que faz | O que aprende | Primeiro marco |
|---|---|---|---|---|
| **0 a 1** | Chão | Cai como o Guarda empurrado; anda, planta, coleta; enfrenta ratos; purifica o primeiro ninho; funda a vila; constrói painel e oficina | Grau, Empenho, Fôlego; regenerar rende mais | "A primeira árvore" e "A vila foi fundada" na Crônica |
| **1 a 4** | Chão → Vila | Primeiros moradores; cisterna, estufa, filtro; caravana de Riverfield; ensina o primeiro saber; identifica a 1ª coisa estranha; **primeira Umbra** (~1,75 h); provavelmente **a primeira morte** | Responsáveis por lugar; o novo caído não manda em nada; ensinar antes de morrer | "O céu escureceu"; o 2º caído |
| **4 a 12** | Vila | 2º e 3º anos; troca com balança; chega a Caldera (Boca, Prova do Calor); escolhe a energia (vapor, fóssil, Ardium); relíquias nível 2 e 3; os primeiros problemas grandes; "deixar melhorar" | O custo da poluição; acordos e favores; Concentração de Poder | Primeiro saber trocado com outra vila; primeira Marca |
| **12+** | Vila → Mundo | Primeira criança adulta assume um lugar (~12 a 16 h); Cais dos Volantes; convencer ou conquistar Riverfield e Caldera; vários caídos; origens cumpridas e aposentadas | O mundo lembra; conquistar cobra depois | "Um lugar passou para alguém nascido na vila" (o "passou se" da C6) |

### 7.2 Como a dificuldade cresce
| Alavanca | Começo | Depois | Base |
|---|---|---|---|
| Ataques à vila | 2 inimigos a cada 8 dias | 2 + poluição × 3; mais tipos por região | Código |
| Grau das ruínas | 1 a 2 perto da vila | +1 a cada anel de ~3 pedaços de distância (Proposta) | a ajustar |
| A Umbra | 8 dias | +1 dia por ano, até 14 (Proposta: Fome de Solenne) | a ajustar |
| Problemas (Ventania) | Tensão 0,5 | Sobe 0,1 por estação calma | Proposta |
| Moradores | Até 5, só fome e sede | Confiança, ânimo, grupos, relações | Proposta |
| Responsáveis | 1 caído responsável por tudo | Cada morte abre vagas | D30 |
| Tentações | Nenhuma | Fóssil e Ardium rendem 2 a 3× (C3) | D12 |

**Regra de ouro:** a dificuldade cresce **pelo que o jogador fez** (poluição, tamanho da vila, Concentração), não só pelo relógio. Uma vila limpa e cooperativa sofre ataques menores.

---

## 8. Mundo e mapa

### 8.1 Mapa aberto (Código)
- **Mundo infinito em pedaços** de 32 × 32 células, criados em volta do caído e da vila (raio 2 de pedaços carregados).
- **Híbrido:** **regiões pintadas à mão** (cenas `world/regioes/*.tscn`) + **pedaços gerados** pela semente (ruído para rios, rochas e lagos).
- Só os pedaços perto do jogador rodam a ecologia todo dia (raio 1). Um pedaço que "dormiu" recupera até 20 dias ao acordar.
- Terrenos: terra, água, rocha (bloqueia), trilha.
- **Proposta:** pintadas à mão ficam Riverfield, O Fosso, Caldera e o Cais; o resto é gerado.
- A chegada do primeiro caído tem uma área calma de 12 células.

### 8.2 Regiões da V1 (Proposta, a partir de D8, D21, D27 e da planilha "Lugares")
| Região | Tipo | Perigo (Grau) | O que tem | Camada |
|---|---|---|---|---|
| **Velha Tumis** (baixada) | Região inicial | 0 a 2 | A chegada, o rio poluído, a sua vila (onde quiser) | Código |
| **Riverfield** | Vila (aberta) | 0 | Porto, assembleia, moinhos, contratação | Etapa 3/4 |
| **Bosque Mutado** | Selvagem | 1 a 3 | Ninhos, material contaminado, plantas raras | MVP |
| **O Fosso** | Ruína Strata (masmorra) | 3 a 6 | Relíquias, guardiões, Achados | C4 |
| **A montanha e Caldera** | Vila fechada + Borda + Boca | 2 a 5 | Metal, vapor, robôs desviados, o Coração Adormecido (no fundo) | C2 |
| **Poços da Fumara** | Selvagem | 3 a 5 | Mercenários, combustível, poluição | C3 |
| **Cais dos Volantes** | Solenne (só na Umbra) | Social | Troca de luxo, boatos, guardas | C7 |
| Ruínas menores | Geradas | Pelo anel de distância | Coisas estranhas, curios | Etapa 4 |

### 8.3 Como a semente gera o mundo
```mermaid
flowchart TD
    S[Semente] --> M[Pedaços: rios, rochas, lagos]
    S --> P[Poluição e fertilidade iniciais ± variação]
    S --> R[Posição das regiões pintadas e das ruínas]
    S --> U[Data e direção da Umbra a cada ano]
    S --> F[8 fatores dos problemas]
    S --> X[Saque, sucessores, quem empurrou o guarda D25]
```
**Proposta:** as regiões pintadas à mão ficam em **posições relativas fixas** (Riverfield rio abaixo da chegada; a montanha a 4 a 6 pedaços), e a semente varia a distância e o que há entre elas. Assim o mundo muda, mas a história faz sentido.

---

## 9. Interface e controles

### 9.1 O que já existe (Código)
| Tecla | Faz |
|---|---|
| WASD / setas | Andar |
| Clique esquerdo | Golpear (segurar = Empenho, até 3 estágios) |
| Clique direito | Plantar; no modo construir, pôr a construção |
| Espaço | Esquivar |
| E (segurar) | Interagir, coletar, purificar, depositar no coração da vila |
| F | Fundar a vila |
| B / T / G | Painéis de Construir / Ensinar / Trocar (G só com a caravana por perto) |
| 1 a 6 | Escolher no painel; escolher o sucessor; fora dos painéis, 1 a 4 = velocidade |
| Enter / Esc | Confirmar / fechar |
| P | Pausa |
| N | Avançar um dia (depuração) |
| Tab | Ver as camadas da grade como mapa de calor |
| Roda do mouse | Zoom (0,25×, 0,5×, 1×, 2×) |
| F1 | Ajuda |
| F2 | Trocar idioma (PT/EN) |
| F5 / F9 | Salvar / carregar |

**HUD (Código):** barras de Vida e Fôlego, pips de Grau, dica do E, painéis B/T/G com números, avisos (toasts), fonte Pixelify Sans 10 px.

### 9.2 O que falta
| Falta | Para quando |
|---|---|
| Menu principal, pausa com opções, várias gravações | Etapa 3 (falta) |
| Tutorial em jogo (a origem do Guarda é o tutorial, D3) | Etapa 4 |
| Painel do lugar (responsável, quem pode usar, produção) | Etapa 4 |
| Cartão de problema e diálogo simples | Etapa 4 |
| Tela de identificação de coisas estranhas | Etapa 4 |
| Tela de troca com a balança | C1 |
| Calendário e aviso da Umbra | C1 |
| Mapa do mundo e diário | C1 |
| Crônica | C5 |
| Árvore de família | C6 |
| Remapear teclas; controle (gamepad) e Steam Deck | Antes da 1.0 |

### 9.3 Acessibilidade (Proposta)
- **Intensidade da Umbra** (0 a 100%): a tela escurece por 8 dias (pedido do guia visual)
- **Reduzir tremor e piscadas** (ataques, Faíscas, limpeza em onda)
- **Cores de sistema com ícone ou textura** (daltonismo)
- **Empenho por toque:** em vez de segurar, tocar 1, 2 ou 3 vezes
- **Tamanho do texto e da interface**
- **Velocidade do jogo e pausa ativa** (já existe: pausa, 1×, 3×, 10×; painel a 25%)
- **Legendas para sons importantes** ("pássaros fogem", "ataque vindo do norte")
- **Remapear teclas** (antes da 1.0)

---

## 10. Arte e áudio

### 10.1 Arte (resumo de `design-visual/direcao-visual.md`)
| Item | Valor |
|---|---|
| Estilo | **HD pixel art**: sprites em pixel; luz, sombra, partículas e texto em alta resolução |
| Clima | O de Kynseed, sem copiar nada |
| Tiles | 32 px (detalhes em 16 px) |
| Personagens | 32×48 px, em camadas (corpo, roupa, cabelo, acessório, enxerto) |
| Tela base | 640×360, escala inteira (3× em 1080p, 6× em 4K); cabem 20×11 tiles |
| Godot | `stretch/mode = canvas_items`, escala inteira, Nearest, snap de vértices (Código) |
| Assinatura | Orgânico e torto (vila) × liso e frio (Strata); a Umbra como evento de luz; poluir tira a cor, regenerar devolve |
| Cores de sistema | Umbra #2B3555 · Strata #B9A6E0 e #6FF2E8 · Regeneração #9CFF6B · Ardium #B5D334 · Fumara #D9572B |
| Paleta | Até 48 cores |

### 10.2 Áudio (Proposta; ainda não existe documento)
**Direção em uma frase:** *música acústica e feita à mão que cresce quando a terra se cura, e um silêncio frio quando o céu passa.*

| Elemento | Direção |
|---|---|
| **Superfície (Riverfield, a sua vila)** | Violão, kalimba, flauta de bambu, percussão de madeira, palmas. Quente, simples, um pouco torto |
| **Caldera** | Metais batidos, apito de vapor, percussão de forja, graves longos. O ritmo do Turno |
| **Strata e relíquias** | Sinos de vidro, tons puros e frios, ecos longos. Nada orgânico |
| **A Umbra** | A música da vila **perde camadas** até sobrar um som grave; vento alto; pássaros fugindo no aviso. No Baile da Umbra, a música volta com percussão de festa |
| **Música adaptativa** | Camadas por estado da grade: com poluição alta, menos instrumentos e um pouco de desafinação; regenerando, entram melodias. No Godot 4, `AudioStreamInteractive` e `AudioStreamSynchronized` |
| **Sons de jogo (prioridade)** | 1. Golpe e dano · 2. Esquiva · 3. Empenho carregando (3 tons, um por estágio) · 4. Plantar e brotar · 5. Purificar (onda) · 6. Aviso de ataque · 7. Aviso da Umbra · 8. Interface |
| **Fontes** | Bibliotecas CC0 ou com licença comercial clara; **guardar a licença de cada som** (plano §9). Música: compositor contratado ou faixas licenciadas antes da demo |

---

## 11. Técnica

### 11.1 Arquitetura (Código)
| Decisão | O que é |
|---|---|
| **ADR-001: simulação em dados puros** | Classes GDScript `RefCounted` em `src/core`, sem nós; a tela (`src/presentation`) só desenha |
| **ADR-002: toda ação é um comando** | `{"type": "plant", "x": 10, "y": 5}` passa por `Simulation.apply_command` |
| **ADR-003: save versionado + semente** | `SaveCodec` com migração passo a passo (v1→v2→…); mesma semente + mesmos comandos = mesmo mundo |
| **Números em dados** | `assets/data/core/world.json`, `field.json`, `village.json`, `umbra.json` |
| **Sistemas registrados** | `register_command`, `register_daily_system`, `register_tick_system` |
| **Mundo em pedaços** | `EcoWorld` com pedaços de 32×32; `WorldStreaming` acorda e adormece pedaços |
| **Idiomas** | Toda frase é uma chave (`tr("UI_PLANT")`) em `assets/localization/textos.csv` (pt_BR, en) |
| **Testes** | gdUnit4: unidade e integração (50 anos de simulação, desempenho, saves). 79 testes e save v4 na 1ª parte da Etapa 3 (⚠ §16, C3) |

### 11.2 Metas de desempenho (Proposta)
| Medida | Meta | Hoje |
|---|---|---|
| Quadros por segundo | 60 em 1080p num PC médio de 2020 | A medir com sprites finais |
| Passo da simulação (0,05 s) | Menos de 2 ms | A medir |
| Dia de ecologia | Menos de 5 ms para os pedaços acordados | 2,7 ms em 64×40; 60 ms em 256×256 |
| Salvar / carregar | Menos de 1 s / 3 s | A medir |
| Memória | Menos de 1,5 GB | A medir |
| Moradores ao mesmo tempo | 20 com utility AI sem queda de quadros | Até 5 hoje |

### 11.3 Pendências técnicas
| Pendência | Quando |
|---|---|
| Export de Windows automatizado para o itch.io | Etapa 3/4 |
| Repositório no GitHub e Git LFS | Agora (o Giovanni cria) |
| Luz dinâmica (`CanvasModulate`, `PointLight2D`) | C1 (com o dia de 1,75 min; no dia de 2 s ela piscaria) |
| Ecologia mais rápida (thread ou GDExtension) se a meta de 5 ms falhar | Antes da C2 |
| Save da Etapa 4 (responsáveis por lugar), com migração | Etapa 4 |
| Telemetria opcional para testes (§12) | Etapa 4 |
| Co-op | Depois da V1 (o código já usa comandos) |

---

## 12. Métricas de sucesso e testes de jogo

### 12.1 O que medir em cada protótipo no itch.io
**Como medir (Proposta):** um arquivo de registro **local e opcional** (o jogador escolhe enviar), mais um formulário de 5 perguntas no fim da sessão.

| Protótipo | Pergunta que ele responde | Métricas | Passou se |
|---|---|---|---|
| **Etapa 1 (vídeo)** | Ver o mapa ficar verde é gostoso? | Comentários; quantos assistem até o fim | Você + 3 pessoas querem ver mais (plano) |
| **Etapa 2** | O combate e a sucessão funcionam? | Tempo até a 1ª morte; quantos jogam a 2ª e a 3ª vida; usos de Empenho por luta | 5 jogam 2 vidas; 3 querem a 3ª |
| **Etapa 3** | A vila "já é um jogo"? | Minutos até fundar a vila; construções por sessão; moradores que saíram; sessões acima de 30 min | Você joga 2 vidas e acha que já é um jogo |
| **Etapa 4 (MVP itch.io)** | A morte "virar outra pessoa" é interessante? | % que continua depois da 1ª morte; tempo até o novo caído ganhar o 1º lugar; coisas identificadas; problemas resolvidos por diálogo × ação | 10 a 20 testadores jogam 2 vidas e querem continuar; metade acha a morte interessante, não castigo; sabem explicar o jogo |
| **C1** | A Umbra é memorável? | % que se preparou para ela; o que perderam; "qual o momento mais marcante?" | A Umbra é o mais citado |
| **C3** | A tentação da poluição funciona? | % que usou fóssil; quanto tempo ficou; se limpou depois | Alguém polui e se arrepende |

### 12.2 Perguntas do formulário (sempre as mesmas, para comparar)
1. Explique o jogo em uma frase.
2. Qual foi o momento mais marcante?
3. Quando você morreu, o que sentiu? (castigo / curiosidade / indiferença)
4. Onde você ficou perdido?
5. Quer jogar de novo? (0 a 10)

### 12.3 O que balancear primeiro (do Módulo 12 do GDD 2024)
1. **Ritmo da ecologia:** quanto tempo até a área da vila ficar verde (alvo: 1 estação de esforço).
2. **Combate:** tempo para matar cada inimigo com e sem Empenho (alvo: rato 1 golpe, javali 3 golpes ou 1 com Empenho cheio).
3. **Fome da vila × produção:** quantos moradores uma estufa sustenta (hoje 2 de comida por dia; 5 moradores comem 1 por dia).

---

## 13. Riscos de design e como cortar escopo

### 13.1 Riscos
| # | Risco | Como reduzir |
|---|---|---|
| 1 | **Sistemas sociais demais** (responsáveis, Confiança, ânimo, Concentração, acordos, favores, 20 problemas) | Um medidor visível por vez; cada sistema entra numa camada |
| 2 | **Responsáveis por lugar irritam** em vez de interessar | Lugar "feito junto" não fica vago; convencer leva só 2 a 4 dias |
| 3 | **O ano de 3 a 4 h fica parado** | Estações com pressão própria; problemas no ritmo Ventania |
| 4 | **Combate sem graça** | Pequeno e bom; sinais claros (windup) |
| 5 | **Economia sem dinheiro confunde** | Balança com pesos visíveis (G7) |
| 6 | **Simulação lenta** com o mundo em pedaços | Raio 1 de simulação; resumo para pedaços longe |
| 7 | **A tentação da poluição não tenta** | Fóssil rende 2 a 3× de verdade |
| 8 | **A Umbra frustra** | Aviso de 3 dias; Baile da Umbra; intensidade ajustável |
| 9 | **Largura de conteúdo** (povos, inimigos, origens) | Um povo por vez (D27 já cortou) |
| 10 | **Burnout** | Marcos de 4 a 8 semanas com um post |

### 13.2 O que nunca se corta (o núcleo)
A grade ecológica; o caído com Vida, Fôlego, Empenho e Grau; a vila com moradores; morte → outra pessoa sem cargos; coisas estranhas com identificação; a Umbra.

### 13.3 Ordem de corte, se faltar tempo
| Ordem | Cortar | O que sobra |
|---|---|---|
| 1 | Energia cinética e Baile da Umbra | A Umbra continua forte |
| 2 | Conquistar à força com Ressentimento | Convencer e trocar |
| 3 | Lazara e Rediva | Sucessão normal |
| 4 | De 15 para 10 origens | D3 aceita 10 |
| 5 | Formas de governo (só Assembleia) | "Deixar melhorar" continua |
| 6 | Crianças e nova geração | Contratar, convencer e treinar (D30 aceita) |
| 7 | Cais dos Volantes visitável | **Não cortar sem falar com o Giovanni**: é D21 |

---

## 14. Perguntas de design em aberto (novas)

### 14.0 Respondidas pelo Giovanni (10/12) — Canon

| # | Resposta | Virou |
|---|---|---|
| G1 | **Duração do dia:** começar com **1,75 min por dia** (ano de cerca de 3,5 h), noite curta e dormir pula a noite. O valor final sai dos testes jogando. | D41 |
| G2 | **A vila continua viva quando o caído está longe.** Se não tiver defesa ou se a defesa for fraca, **ela pode ser atacada**. | D42 |
| G3 | **Material contaminado precisa ser limpo antes de construir** (pela oficina ou pelo filtro). | D43 |
| G4 | **Lugar e vila sem gente depende da situação:** podem seguir um tempo sozinhos e depois parar, ou morrer tudo e perder a população. | D44 |
| G5 | **Gastar Achados é um dilema do jogador:** ensinar a vila (para sempre) ou evoluir o caído (some com ele). A tela mostra a comparação. | D45 |
| G6 | **O jogo nunca termina.** Se a vila cair, a ideia é sobreviver, mesmo recomeçando do zero. O jogador decide se vale continuar no mesmo lugar ou mudar. O aviso vem **dentro do mundo**, sem quebrar a imersão (ex.: um morador, a Crônica, um sinal na paisagem). | D46 |
| G7 | **A balança de troca** mostra 3 níveis por item ("precisam muito / um pouco / não precisam"), e o número só aparece na dica do mouse. | D47 |

| G8 | **V1 com 12 a 20 moradores**, testando 12 primeiro na Etapa 4. | D48 |

Todas as G1–G8 estão respondidas.


As perguntas de mundo P1 a P13 estão na narrativa §16 e na aba "Perguntas" da planilha. Estas são novas, só de jogabilidade.

| # | Pergunta | Exemplo concreto | Recomendação |
|---|---|---|---|
| **G1** | **Quanto dura um dia em tempo real?** | Hoje 1 dia = 2 s. Para D14 (3 a 4 h por ano) com 120 dias, 1 dia ≈ 1,5 a 2 min. Com 1,5 min o ano dura 3 h; com 2 min, 4 h | **1,75 min por dia** (ano de 3,5 h); noite curta e **dormir pula a noite**. Os 10× ficam para quem quer acelerar |
| **G2** | **A vila trabalha sozinha quando o caído está longe?** | Você passa 3 dias no Fosso. A estufa produz? Os moradores comem? Um ataque acontece sem você? | **Sim, a vila vive** (resumo simplificado longe do jogador), mas **sem ataques grandes enquanto você está a mais de 2 pedaços**: só avisos e danos pequenos no muro |
| **G3** | **O material contaminado precisa ser limpo antes de construir?** | Hoje o painel solar custa 3 de material contaminado direto. A narrativa diz que ele "precisa ser limpo na vila" | **Sim, a partir da Etapa 4:** construções usam **peças** (a oficina já converte 2 material → 1 peça) ou material limpo no filtro. Só o muro aceita material contaminado. Assim matar continua útil, mas exige a vila (pilar 2) |
| **G4** | **Um lugar sem responsável para de vez, ou funciona pela metade?** | A Cida (responsável pela estufa) vai embora numa seca. A estufa para no mesmo dia e a vila passa fome? | **Funciona a 50% por 1 estação** ("de cabeça", os outros se viram) e depois para. Dá tempo de achar alguém sem tirar o peso de D30 |
| **G5** | **Em que se gastam os Achados?** | Você tem 10 Achados. Ensinar "Muros de pedra" (6) à vila, ou melhorar o próprio Jeito (Teimoso: −1 Fôlego por estágio de Empenho em luta)? | **Ensinar sempre rende mais por ponto** (efeito na vila inteira e para sempre); evoluir o caído é mais barato, mas some com ele. A tela mostra a comparação |
| **G6** | **A vila pode acabar?** | Uma seca e dois ataques: todos os 5 moradores vão embora. O jogo terminou? | **Nunca acaba** (D2). A vila vira **ruína recuperável**: construções ficam, moradores podem voltar quando a fome passar. Nada de "fim de jogo" |
| **G7** | **A balança de troca mostra números?** | Em Caldera, 1 cesto de comida "pesa 4". Mostrar "4" não é uma moeda disfarçada? | **Mostrar a balança e 3 níveis por item** ("eles precisam muito / um pouco / não precisam"), com o número só na dica do mouse. Sem número de "valor total" acumulado |
| **G8** | **Quantos moradores na V1?** | Hoje o teto é 5. RimWorld costuma ter 5 a 15 colonos; Against the Storm, 20 a 60 | **12 a 20 na V1.** Abaixo de 12 a sucessão por lugar fica fácil; acima de 20, o utility AI e a tela pesam. Testar 12 na Etapa 4 |

---

## 14A. Missões secundárias desenhadas

| Missão | Onde | Camada | Doc |
|---|---|---|---|
| **Uma Placa a Mais** *(prov.)*: uma família de Caldera esconde um filho sem licença (D58) | Caldera | C2 (versão mínima: saídas B, C, E e a Contagem Fechada) | `design/narrative/missoes-secundarias.md` (M01). Todas as missões secundárias ficam nesse arquivo |

**O que ela pede ao código:** sistema de missões com etapas, prazo e diário; Caldera como lugar; variável "Ar de Caldera" e licenças; Confiança por pessoa e por comunidade; estados do Sinete; crianças como moradores (C6).

---

## 15. Glossário de termos de jogo

| Termo | Em palavras simples |
|---|---|
| **Achados** | A "experiência" (XP). Vem de descobrir, nunca de matar. Metade some na morte se não foi gasta (D18) |
| **Ânimo** | O humor de um grupo de moradores. Baixo = trabalham devagar ou vão embora |
| **Balança** *(prov.)* | A tela de troca sem dinheiro: cada lado põe coisas até equilibrar |
| **Caído** | O personagem que você controla. Sempre alguém que saiu de Solenne |
| **Camada** | Uma atualização que acrescenta uma ideia ao jogo (C1 a C7 na V1) |
| **Carga** | Quantas Faíscas você aguenta carregar. Acima disso, Instabilidade |
| **Comando** | Toda ação do jogador vira uma mensagem para a simulação. Base do determinismo e do co-op |
| **Concentração de Poder** | Medidor de 0 a 100: quanto a sua vila virou "a comitiva" |
| **Confiança** | Relação de 0 a 100 com uma pessoa, um grupo ou uma comunidade |
| **Coração da vila** | O ponto central onde se deposita a mochila, se ensina e se troca |
| **Crônica** | O registro dos grandes feitos da partida |
| **Determinístico** | O jogo não sorteia o sucesso: se você tem o Grau, funciona (D16) |
| **Empenho** | Segurar o botão para gastar Fôlego e baixar o Grau (1 por estágio, até 3) |
| **Engenho / Enxerto / Faísca / Marca / Curio** | Os 5 tipos de relíquia (§5.4) |
| **Fazer junto** | A resposta cooperativa a "deixar melhorar", favorecida pelo jogo (D26) |
| **Fôlego** | A barra de energia para esforços (Empenho, esquiva, purificar) |
| **Grau** | Dificuldade de 0 a 10, mostrada na tela |
| **Instabilidade** | O castigo por carregar Faíscas demais: dano e poluição |
| **Jeito / Ofício / Origem** | As três partes da frase do caído (§5.6) |
| **Loop** | O ciclo que o jogador repete |
| **MVP** | A menor versão que já é um jogo de verdade (o núcleo, Etapas 0 a 4) |
| **Ninho** | Fonte de monstros que nasce da poluição. Purificar dá Achados |
| **Níveis de identificação** | ??? → Notado → Entendido → Dominado (D24) |
| **Pedaço** | Um bloco de 32×32 células do mundo em pedaços |
| **Responsável** | O morador que cuida de um lugar. Só ele, ou quem ele autoriza, usa o lugar (D30) |
| **Ressentimento** | O custo de conquistar à força (D31) |
| **Reviravolta** | Um cartão de complicação opcional que dá Achados |
| **Ritmo dos problemas** | A dificuldade: Calmo, Ventania (V1) ou Imprevisível (D33) |
| **Saber da vila** | Habilidade ensinada com Achados que fica para sempre |
| **Saturação** | Um item trocado várias vezes no mesmo lugar passa a valer menos |
| **Semente** | Número que gera o mundo. Mesma semente = mesmo mundo |
| **Sinete** *(prov.)* | Identidade no corpo. Prova a morte do anterior e devolve as coisas, não os cargos (D30) |
| **Tick (passo)** | A menor fatia de tempo da simulação: 0,05 s |
| **Umbra** | A sombra de Solenne, uma vez por ano |
| **Utility AI** | O jeito como os moradores escolhem o que fazer: cada coisa "anuncia" o que oferece |

---

## 16. Anexo: conflitos encontrados entre os documentos

| # | Conflito | Fontes | Resolução sugerida |
|---|---|---|---|
| **C1** | **Duração do dia:** o código tem 1 dia = 2 s (ano de 4 min); D14 pede ano de 3 a 4 h | `world.json` × D14 | O canon vence. O código já marca "protótipo acelerado"; a C1 muda para ~1,75 min por dia (G1) |
| **C2** | **Fim do MVP:** o pedido fala em "Etapas 0 a 3"; o plano v0.3 põe a Etapa 4 no MVP (aguarda ok ✱) | Pedido × plano | Tratar a Etapa 4 como MVP a confirmar pelo Giovanni |
| **C3** | **Testes e save:** "79 testes, save v4" (1ª parte da Etapa 3) × "88 testes, save v5" (mundo em pedaços) × "save v6" (Etapa 4 no plano) | Memória × plano | São momentos diferentes. Conferir no projeto antes de citar números |
| **C4** | **Material contaminado:** a narrativa diz que precisa ser limpo; o código usa direto para construir | Narrativa §12.2 × `village.json` | Ver G3 |
| **C5** | **Dinheiro na planilha:** as abas Comércio, Recursos e Povos falam em "vende", "compra", "preço alto", "subornos", "Dinheiro" e "Lucro" | `mundo-tabelas.xlsx` × D35 | D35 vence. Trocar por "oferece / quer / favores" na planilha |
| **C6** | **Vale Úmido e Prospera na planilha:** "Lugares" e "Comunidades" ainda dizem "V1 (opcional)" e "V1 só como ameaça" | Planilha × D27 | D27 vence: Depois |
| **C7** | **D20 (arte)** ainda diz "a decidir"; o guia visual fechou HD pixel art | D20 × direção visual | Pergunta P9 da narrativa |
| **C8** | **Os 8 problemas do MVP:** a narrativa propõe #1, 2, 4, 7, 8, 9, 13, 14; o plano dá outros exemplos | Narrativa §13.3 × plano Etapa 4 | Usar os da narrativa; os do plano viram variações (§5.14) |
| **C9** | **Nomes dos níveis de identificação:** "Estranho / Notado / Entendido / Dominado" × "??? / nome / uso / segredo" | Narrativa §7.5 × plano Etapa 4 | Juntar: "???" na tela para o nível 0; os outros com os nomes da narrativa (§5.4) |
| **C10** | **"Deixar e criar outra vila"** dá mais de uma vila ao jogador; D5 fala em uma vila só no host | Narrativa §10.5 × D5 | Depois da V1, e só se o co-op aceitar |

---

*Fim do GDD v0.1.*
