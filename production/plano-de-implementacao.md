# Plano do jogo e do marketing — versão 0.6: onde estamos e aonde vamos

> **Status:** proposta para o Giovanni aprovar. As datas são estimativas, não promessas.
> **Data:** 10/12/2026
> **Quem trabalhou:** producer (cronograma, riscos), technical-director (estado do código), game-designer (escopo da V1) e community-manager (marketing), seguindo `.claude/agents/`.
> **Base:** narrativa v0.7.1 (D1–D60), GDD v0.1 (§3, §14.0), `design/narrative/missoes-secundarias.md`, `design/marketing/instagram-plano-v0.1.md`, `production/assets-para-gerar.md` e o código no PC em 10/12.
> **0.6 (10/12):** plano refeito do zero a pedido do Giovanni: um painel de onde estamos, aonde queremos chegar e um **cronograma único com o jogo e o marketing lado a lado**. O detalhe de cada etapa e camada (o que entra, requisitos, critérios) continua valendo e está em `production/plano-de-implementacao-v0.5.md`.

---

## 1. Onde estamos (10/12/2026)

### 1.1 O jogo

| Parte | Estado | O que já existe |
|---|---|---|
| Etapa 0, fundação | ✅ Feita | Projeto Godot 4.7.2, 32 px, 640×360, testes automáticos, textos PT/EN com chave |
| Etapa 1, grade ecológica | ✅ Feita | Terreno, rio, poluição que se espalha, plantas que limpam, Crônica inicial |
| Etapa 2, uma vida | ✅ Feita | Caído, Vida + Fôlego (D50), Empenho ("Effort", D55), 1 arma, 3 inimigos, ninho, morte e próximo caído |
| Etapa 3, a vila | 🟡 Quase | Vila, 6 construções, ataques, moradores, ensinar, caravana, Umbra, HUD, mundo em pedaços. **B1** menu, pausa e saves ✅. **B2** Riverfield no mapa ✅. Dia de 1,75 min (D41) e até 12 moradores (D48) ✅ |
| Arte (PixelLab) | 🟡 Em andamento | Terreno, lugares, Riverfield, 3 inimigos, ninho e túmulo no jogo. Faltam o caído andando, moradores, caravana, plantas e ícones |
| Testes automáticos | ✅ | 96 testes passando |
| Etapa 4, a sociedade | ⚪ Não começada | Próximo bloco: **B5, responsáveis por lugar** |
| Backup (GitHub) | 🔴 Falta | A pasta do PC **ainda não tem Git**. Se o disco falhar, perde-se tudo |

### 1.2 O design
- **Narrativa** v0.7.1 com **D1 a D60** decididas. Todas as perguntas de mundo foram respondidas em 10/12.
- **GDD** v0.1 com 17 sistemas; as perguntas G1 a G8 viraram D41 a D48.
- **Missões secundárias:** M01 "Uma Placa a Mais" desenhada (Caldera, camada C2); 7 ideias no banco.

### 1.3 O marketing
- Conta: **@studios_brotherhood** (do estúdio), legendas em PT com resumo em EN.
- Plano do Instagram pronto, com os 9 primeiros posts. **Nenhum post publicado ainda.**
- Decidido: o 1º post é o vídeo **"O que é solarpunk?"** (D53); o nome do mundo sai de uma **votação no Instagram** (D49).
- Falta: as 3 opções de nome, o roteiro do vídeo, os modelos no Canva, os destaques e a bio.

---

## 2. Aonde queremos chegar

| Marco | O que é | Quando (estimativa) |
|---|---|---|
| **MVP público** | Etapas 0 a 4 no **itch.io**, grátis: batalha, base, coisas estranhas, responsáveis por lugar, 8 problemas | **Início de fevereiro de 2027** |
| **Página na Steam** | Wishlist aberta, com capturas e trailer curto | **Março de 2027** |
| **Demo na Steam Next Fest** | O MVP + C1 (o ano e a Umbra) + C2 (Caldera) | **Junho de 2027** |
| **Decisão: Acesso Antecipado?** | Vender na Steam enquanto cresce, ou seguir grátis até a 1.0 | **Julho de 2027**, depois da Next Fest |
| **1.0 (V1)** | MVP + camadas C1 a C6, **sem final** (D24), 1 jogador (D5), Riverfield e Caldera (D27) | **Abril de 2028** |
| **Depois da 1.0** | Primeiro o **Vale Úmido** (D51); depois a história principal e os finais (D23), rei, co-op e o resto do banco de sementes. **Por último, se valer a pena:** o Cais dos Volantes (D52) | 2028 em diante |

**Por que as datas encurtaram em relação à v0.2 (17 a 24 meses):** o código está andando muito mais rápido do que o estimado (as Etapas 0 a 3 saíram em 3 dias). O ritmo agora é ditado por **três coisas que dependem de você**: os testes humanos, a arte e as decisões. Se alguma delas atrasar, o cronograma anda junto.

---

## 3. Cronograma do jogo e do marketing, lado a lado

Ritmo do Instagram: **2 a 3 posts por semana + Stories**. No máximo **uma votação que gera trabalho por marco** (regra da §19 da narrativa).

### 3.1 Dezembro de 2026: fechar a Etapa 3 e preparar o lançamento do Instagram

| Semana | Jogo (eu programo) | Você testa ou faz | Marketing |
|---|---|---|---|
| 10 a 13/12 | B3 sprites que já chegaram; começar **B5 responsáveis por lugar** | Criar o repositório no GitHub (eu faço o primeiro commit) | Escolher as **3 opções de nome do mundo**; eu escrevo o **roteiro do vídeo** |
| 14 a 20/12 | B5 e **B6 confiança e conseguir gente** | Gerar a arte do caído andando e dos moradores; testar B5 (10 min) | Modelos no Canva, destaques, hashtag `#ProjetoSemente`, bio do estúdio |
| 21/12 a 3/1 | **B4 balanço do MVP**, B7 Sinete (ritmo mais leve, fim de ano) | Uma partida de 30 min: dá vontade de continuar? | Gravar e editar o vídeo; escrever os posts 1b a 3 |

**Por que começar a postar só em janeiro:** dá 3 semanas para fazer o vídeo e os modelos sem pressa, foge do fim de ano e ainda deixa 4 semanas de posts antes do itch.io. Se quiser começar antes, o post 1 pode sair em 15/12 e o resto do calendário anda 3 semanas para trás.

### 3.2 Janeiro de 2027: Etapa 4 e as primeiras 4 semanas do Instagram

| Semana | Jogo | Você | Instagram (post e dia) |
|---|---|---|---|
| 4 a 10/1 | **B8 coisas estranhas**, B9 materiais e ferramentas | Testar B6 e B7 | **Ter 5/1:** vídeo "O que é solarpunk?" · **Qui 7/1:** "De quem é o sol?" (fixado) · **Sáb 9/1:** bastidores "faço um jogo com IA, em público" |
| 11 a 17/1 | **B10 os 8 problemas** | Testar B8 e B9 | **Dom 10/1:** 🗳 votação do nome do mundo nos Stories (fecha sáb 16/1) · **Ter 12/1:** post explicando o mundo e os 3 nomes · **Qui 14/1:** devlog com o timelapse do mapa ficando verde (já existe) |
| 18 a 24/1 | **B11 Riverfield como lugar** | Testar B10 | **Ter 19/1:** ✅ "O mundo se chama…" · **Qui 21/1:** os povos em silhueta · **Sáb 23/1:** "O caído: qual seria a sua frase?" |
| 25 a 31/1 | **B12 pacote itch.io** (tutorial, build, página) | Jogar do zero a build do itch.io | **Ter 26/1:** **chamada de testadores** (formulário) · **Qui 28/1:** Reels de luta e purificação do ninho |

### 3.3 Fevereiro a junho de 2027: MVP público, Steam e Next Fest

| Período | Jogo | Marketing |
|---|---|---|
| **Início de fev** | 🚀 **MVP no itch.io** (Etapa 4 completa). Recolher o retorno de 10 a 20 testadores | Post + Reels do lançamento; link na bio; Discord quando passar de 100 a 200 seguidores engajados |
| Fev a meados de mar | **C1, o ano e a Umbra:** ano de 3 a 4 h, dia e noite, Solenne levada pelos ventos (D22), Volantes; **sistema de missões** (pedido pela M01) | Devlog semanal; Reels "a Umbra passando"; 🗳 votação: nome de uma coisa estranha |
| **Março** | Atualização 0.2 no itch.io (C1) | **Página na Steam** com wishlist; trailer de 30 s; capturas novas |
| Meados de mar a maio | **C2, Caldera e os Laval:** vila termal, entrada difícil em etapas (D37, com a ajuda ao herói da D60), contratar gente de lá; **M01 "Uma Placa a Mais"** na versão mínima | Série de lore "Caldera por dentro"; teaser da M01 sem spoilers; **inscrição na Next Fest de junho** (fecha semanas antes, confirmar a data na Steam) |
| **Junho** | **Demo da Next Fest** = MVP + C1 + C2 | Campanha da Next Fest: transmissão ao vivo, Reels diários na semana do evento, chamada para a wishlist |

### 3.4 Julho de 2027 a abril de 2028: até a 1.0

| Período | Jogo | Marketing |
|---|---|---|
| **Julho** | ⚖ **Decisão do Acesso Antecipado**, com os números da Next Fest (wishlists, retenção da demo) | Post de resultados da Next Fest ("vocês jogaram, isto mudou") |
| Jul a ago | **C3, poluição com custo e a Fumara** | Votação de sabor: visual de uma máquina fóssil |
| Set a out | **C4, relíquias** (Faísca, Engenho, Enxerto, Marca, Curio) | Série "coisas estranhas"; possível Next Fest de outubro com a demo nova |
| Nov a dez | **C5, a Crônica e os 20 problemas** (D29) | Escolhas da comunidade viram eventos no jogo; posts "vocês escolheram, aqui está" |
| Jan a fev 2028 | **C6, origens, famílias e gerações** (10 a 15 origens, crianças, Lazara e Rediva) | 🗳 votação: a próxima origem |
| Mar a abr 2028 | Polimento, saves de todas as versões migrando, conquistas | Data de lançamento, trailer, contagem regressiva |
| **Abril de 2028** | 🎉 **1.0 na Steam** | Lançamento; créditos para quem votou e testou |

---

## 4. O que é de quem

| Quem | Faz |
|---|---|
| **Eu (Claude)** | Programo os blocos inteiros, com testes automáticos; gravo no PC; aviso o que testar; mantenho o plano, o GDD e o Miro em dia; escrevo roteiros e legendas |
| **Você** | Testes humanos (uns 10 min por bloco); gerar a arte no PixelLab; gravar e publicar no Instagram; decidir o que só você decide |
| **Comunidade** | Vota sabor (nomes, visuais, a próxima origem), testa o itch.io, e as escolhas dela viram eventos |

**Gargalos conhecidos:**
- **Arte:** o PixelLab dá cerca de **5 gerações por dia**. A prioridade 1 de `production/assets-para-gerar.md` precisa estar pronta até meados de janeiro para o itch.io não sair com formas provisórias.
- **Testes:** cada bloco espera o seu teste antes do próximo grande. Uma semana sem teste é uma semana de atraso.
- **Fim de ano:** o cronograma já assume um ritmo mais leve de 21/12 a 3/1.

---

## 5. Riscos e o que fazemos

| Risco | Chance | O que fazemos |
|---|---|---|
| **Perder o projeto** (sem Git nem GitHub) | Média | Criar o repositório esta semana; eu faço o primeiro commit e configuro o Git LFS |
| Arte não chega a tempo do itch.io | Média | Formas provisórias limpas; trocar depois é só colocar o PNG |
| Instagram toma mais tempo que o jogo | Média | Posts curtos, modelos prontos, eu escrevo as legendas; 2 posts por semana bastam |
| Poucos testadores no itch.io | Média | Chamada no Instagram 1 semana antes; comunidades de devs brasileiros e de solarpunk |
| Escopo cresce com ideias novas | Alta | Toda ideia nova vai para o **banco de sementes** e só entra numa camada com o seu ok |
| Next Fest de junho apertada | Média | Se a C2 não fechar a tempo, a demo vai com MVP + C1, ou vamos para a de outubro |

---

## 6. O que preciso de você agora

1. **Criar o repositório no GitHub** e me dar acesso (é o risco mais sério hoje).
2. **Escolher as 3 opções de nome do mundo** para a votação de 10/1.
3. **Aprovar este cronograma**, principalmente o início do Instagram em 5/1 (ou dizer que prefere 15/12).
4. Continuar a arte da prioridade 1 no PixelLab: o caído andando e os moradores.

## Atualizar documentos
- `design/marketing/instagram-plano-v0.1.md`: o post 9 ("votação da segunda vila") não faz mais sentido, porque a Caldera já está decidida (D27). Ele vira a **chamada de testadores** e a votação do nome de uma coisa estranha.
- Miro: frame "Plano de implementação" com o cronograma da §3.
- GDD §3.2: Etapa 3 com B1 e B2 feitos.
