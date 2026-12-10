# Etapa 3: a vila (guia, 1ª parte)

Data: 08/12/2026. Estado: jogável, para você testar. Ainda faltam peças antes do itch.io (lista no fim).

## O ciclo do jogo agora

1. Você cai, explora e mata fauna, que dá **material contaminado**.
2. Aperta **F** num lugar longe do ninho para **fundar a vila** (o coração é uma fogueira).
3. Volta à fogueira e aperta **E** para guardar o material no estoque da vila (e pegar sementes da estufa).
4. Aperta **B** para escolher uma construção e o **botão direito** para colocar.
5. Moradores chegam (1 a cada 2 construções, até 5), bebem, comem, plantam e trabalham na oficina.
6. De tempos em tempos a fauna do ninho **ataca a vila**. Purificar o ninho acaba com os ataques.
7. Na fogueira, **T** e **Enter** ensinam uma habilidade à vila com os seus Achados. Ela fica para sempre.
8. A caravana de **Riverfield** aparece de vez em quando. **G** e **Enter** trocam.
9. Uma vez por ano a **Umbra** passa (a sombra de Solenne, levada pelos ventos). Os painéis quase param.

## Construções

| Construção | Custo | O que faz por dia |
|---|---|---|
| Painel solar | 3 material | +2 de energia (quase nada na sombra da Umbra) |
| Oficina | 4 material | Usa 1 de energia: 2 material viram 1 peça |
| Cisterna | 2 material + 1 peça | Molha o chão em volta (raio 3). Moradores bebem aqui |
| Estufa | 2 material + 2 peças | Usa 1 de energia: +1 semente, +2 comida, aduba em volta |
| Filtro | 3 material + 2 peças | Usa 1 de energia: tira poluição em volta (raio 3) |
| Muro | 1 material | Só aguenta pancada (12 de vida). Os bichos batem no que estiver mais perto |

Uma borda branca na construção quer dizer que ela tem energia hoje. Uma borda escura quer dizer que ficou sem.

## Habilidades para ensinar (custam Achados)

| Habilidade | Custo | Efeito |
|---|---|---|
| Saber da água | 3 | Cisternas molham 1 célula mais longe |
| Compostagem | 4 | Estufa dá +1 semente e aduba o dobro |
| Ajuste solar | 5 | Painéis geram 50% mais |
| Muros de pedra | 6 | Muros levam metade do dano |

Isso fecha a regra D18: Achados ensinados nunca se perdem. Os não gastos perdem metade quando o caído morre.

## Moradores (como pensam)

Cada construção "anuncia" o que oferece, e o morador escolhe a de maior peso:

| Tarefa | Peso | Onde |
|---|---|---|
| Beber | sede × 1,2 | Cisterna |
| Comer | fome × 1,0 | Estufa (se tiver comida) |
| Plantar | 0,35 | Célula vazia e limpa dentro da vila (gasta semente do estoque) |
| Trabalhar | 0,3 | Oficina (transforma material em peça) |
| Passear | 0,05 | Qualquer lugar da vila |

Sede e fome sobem todo dia. Se uma delas chegar ao máximo, o morador vai embora. Uma gota azul ou um ponto laranja em cima da cabeça é o aviso.

## Umbra (P2 = B, levada pelos ventos)

| Regra | Valor |
|---|---|
| Quando | 1x por ano, por volta do dia 60 (pode variar 12 dias para mais ou para menos) |
| Duração | 8 dias, como uma faixa de sombra que cruza o vale |
| Direção | Sorteada a cada ano (o vento muda) |
| Aviso | 3 dias antes ("os ventos mudaram") e um contador no topo da tela |
| Efeito | Luz cai até 15%: painéis quase não geram e as plantas crescem mais devagar |

## Teclas novas

| Tecla | Faz |
|---|---|
| F | Fundar a vila onde o caído está |
| B | Modo construir (B de novo troca o tipo, botão direito coloca) |
| T | Modo ensinar (T troca, Enter ensina; precisa estar na fogueira) |
| G | Modo trocar com Riverfield (G troca, Enter aceita) |
| Esc | Sai do modo |

## Por dentro

| Peça | Mudança |
|---|---|
| Dados | assets/data/core/village.json (construções, moradores, habilidades, comércio, ataques) e umbra.json |
| Código | src/core/village: VillageState, VillageSystem, Villagers, UmbraSystem |
| Save | Versão 4. Saves da Etapa 2 abrem, ainda sem vila |
| Testes | 79 passando (19 novos), sem avisos |

## O que falta para o itch.io

1. **Riverfield de verdade**: por enquanto é só a caravana. Falta a vila vizinha no mapa.
2. **Mapa maior**, com simulação detalhada só perto do jogador (é a decisão de desempenho adiada da Etapa 1).
3. **Menu inicial, opções e tela de pausa**.
4. **Arte**: trocar as formas pelos sprites que você fizer.
5. **Build para Windows**. No seu Godot: Projeto > Exportar > Adicionar > Windows (o editor pede para baixar os "export templates", que são os arquivos que montam o .exe).
6. **Ajustar os números** depois que você e mais gente jogarem.

## O que você precisa fazer

Jogue umas 2 vidas e me diga:
- Os ataques à vila estão fortes ou fracos demais?
- Os custos fazem sentido?
- Os moradores parecem vivos?
