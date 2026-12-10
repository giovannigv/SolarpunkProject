# Etapa 2: uma vida (guia)

Data: 08/12/2026. Estado: pronta para você testar no editor.

## O que dá para fazer

Você cai no meio do vale como o primeiro caído (sempre o guarda das Velas, lutador).
Anda, planta, colhe sementes de árvores, lê uma ruína dos Strata, luta com a fauna mutada
e purifica o ninho. Quando morre, fica um túmulo, e você escolhe quem cai agora entre 3.

## Controles (provisórios)

| Tecla | O que faz |
|---|---|
| WASD ou setas | Andar (na água é mais lento) |
| Clique esquerdo | Golpe com o bastão de cobre, na direção do mouse |
| Segurar o clique | Carrega o **Empenho** (bolinhas amarelas). Soltar = golpe forte |
| Clique direito | Plantar uma semente na célula do mouse (precisa estar perto) |
| E | Interagir: ler ruína, pegar o túmulo, colher sementes de uma árvore |
| Segurar E perto do ninho | Purificar (custa Fôlego enquanto segura) |
| Espaço | Esquiva rápida (custa Fôlego) |
| P | Pausa |
| 1 a 4 | Velocidade. Depois de morrer, 1 a 3 escolhem o próximo caído |
| Tab | Mapa de calor das camadas |
| Roda do mouse | Zoom |
| F5 / F9 | Salvar / carregar |
| F2 | Trocar idioma |

## As regras, em palavras simples

| Termo | O que é |
|---|---|
| **Vida** | Barra vermelha. Chegou a zero, o caído morre. Volta devagar se ficar 6 s sem apanhar |
| **Fôlego** | Barra verde. Gasta em Empenho, esquiva e purificação. Volta rápido quando você para de gastar |
| **Grau** | Dificuldade do alvo (pontinhos lilás em cima do inimigo). Cada ponto tira 1 do seu dano |
| **Empenho** | Cada estágio carregado anula 1 ponto de Grau e custa 2 de Fôlego. Golpe com Empenho também interrompe o ataque do inimigo |
| **Aviso de golpe** | Antes de bater, o inimigo mostra um "!" amarelo e um círculo do alcance. Dá para sair ou esquivar |
| **Material contaminado** | O que matar inimigos dá (vai para a mochila; será usado na vila, Etapa 3) |
| **Achados** | A "experiência" por descoberta. Só vem de ler ruínas e purificar ninhos, nunca de matar |
| **Túmulo** | Ao morrer, a mochila e metade dos Achados ficam lá. O próximo caído pode pegar |

## Os inimigos (números em assets/data/core/field.json)

| Inimigo | Vida | Grau | Velocidade | Dano | Jeito de lutar |
|---|---|---|---|---|---|
| Rato-ferrugem | 4 | 0 | rápido | 1 | Chega rápido, morre com 1 golpe |
| Javali-de-lodo | 9 | 2 | médio | 3 | Prepara o golpe devagar: use Empenho ou esquive |
| Sapo-cuspidor | 5 | 1 | lento | 2 | Cospe de longe e suja o chão (poluição) |

O ninho cria um inimigo a cada ~9 s (mais rápido se a área estiver poluída), no máximo 4 vivos.
Purificar leva 6 s segurando E. Depois ele para de criar e limpa a poluição em volta.

## Os caídos (a frase)

"Sou um [Jeito] [Ofício] que [Origem]." Nesta etapa:

| Parte | Opções | Efeito |
|---|---|---|
| Jeito | teimoso, curioso, gentil, astuto, bruto, sonhador | Só sabor por enquanto |
| Ofício | lutador (+3 Vida, +1 dano), inventor (+2 Fôlego, purifica 30% mais rápido), andarilho (mais rápido, +2 Fôlego), falante (+1 Vida, +1 Achado por descoberta) | Números |
| Origem | guarda das Velas (+1 dano, objetivo: descobrir quem o traiu), tempestade (mais rápido, objetivo: voltar para casa) | Números e objetivo |

## O que mudou por dentro

| Peça | Mudança |
|---|---|
| Tempo | Agora o jogo anda em "passos" de 0,05 s (ticks). 40 passos = 1 dia. Os inimigos decidem 2 vezes por segundo |
| Save | Versão 3. Saves da Etapa 1 abrem e ganham um campo novo |
| Código | Pasta nova src/core/field (Actor, FieldState, FieldGen, FieldSystem, Fallers). A tela só desenha (field_view.gd, hud_bars.gd) |
| Desenho | Formas simples no tamanho da arte final (personagem ~24x40 px). Trocar por sprites depois não mexe nas regras |
| Testes | 60 testes passando (23 novos da Etapa 2), sem avisos |
| Desempenho | ~0,1 ms por passo, folgado |

Teste com um "robô" que vai direto ao ninho e só bate: em 2 de 3 mundos ele purifica sem sofrer; em 1 quase morre (sobra 0,5 de Vida).
Ou seja, ir de peito aberto é arriscado, o que é o que queremos.

## O que você precisa fazer

1. Abrir o projeto no Godot e apertar F5 (rodar). Jogar uns 10 minutos.
2. Me dizer: o combate está rápido ou lento demais? O Empenho é claro? Morrer é justo?
3. Se puder, gravar um vídeo curto (bom para o Instagram).
4. Ainda pendente: apagar a pasta src/solarpunk/ (é um 2º projeto vazio) e ativar o gdUnit4 em Projeto > Configurações > Plugins.

## Próxima etapa

Etapa 3: a vila (construir com o material contaminado, moradores, ensinar Achados) e a 1ª versão no itch.io.
