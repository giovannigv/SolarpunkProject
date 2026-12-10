class_name TileLayout
extends RefCounted
## Onde fica cada peça no atlas de tiles do chão (assets/art/tiles/chao.png).
##
## Tiles de 32 px. A metade ESQUERDA do atlas (colunas 0-7) é o chão MORTO;
## a DIREITA (colunas 8-15) é o mesmo chão VIVO, na mesma posição. O shader
## da ecologia mistura as duas metades conforme a célula melhora.
##
## Linha 0: terra (4 variações), manchas de poluição (colunas 4-6).
## Linhas 1-2: terra <-> água. Linhas 3-4: terra <-> trilha. Linhas 5-6: terra <-> rocha.
##   Em cada par, a posição k (0-15) é a máscara dos cantos que são o outro material:
##   cima-esq = 1, cima-dir = 2, baixo-esq = 4, baixo-dir = 8. Coluna = k % 8, linha = início + k / 8.
## Linha 7: água cheia animada (4 quadros, colunas 0-3) e frente do penhasco (colunas 4-7).
@warning_ignore_start("integer_division")

const TILE := 32
const ATLAS_PATH := "res://assets/art/tiles/chao.png"
const TILESET_PATH := "res://assets/art/tiles/chao.tres"
## Colunas de distância entre a peça morta e a viva.
const LIVE_OFFSET_COLS := 8
const SOIL_VARIANTS := 4
const WATER_FRAMES := 4
const WATER_FULL := Vector2i(0, 7)
const CLIFF_FIRST := Vector2i(4, 7)
const DECALS := [Vector2i(4, 0), Vector2i(5, 0), Vector2i(6, 0)]

## Primeira linha de cada par "terra + X", por terreno.
const PAIR_ROW := {
	EcoGrid.Terrain.WATER: 1,
	EcoGrid.Terrain.TRAIL: 3,
	EcoGrid.Terrain.ROCK: 5,
}


## Coordenada no atlas para uma máscara de cantos de um par.
static func pair_coords(terrain: int, mask: int) -> Vector2i:
	return Vector2i(mask % 8, int(PAIR_ROW[terrain]) + mask / 8)


## Máscara (cima-esq=1, cima-dir=2, baixo-esq=4, baixo-dir=8) dos cantos que são [param x].
static func mask_of(corners: PackedByteArray, x: int) -> int:
	var m := 0
	for b in 4:
		if corners[b] == x:
			m |= 1 << b
	return m


## Tile do atlas para 4 cantos (já resolvidos: só terra e um outro material).
## [param variant] escolhe a variação da terra cheia (0-3).
static func coords_for(corners: PackedByteArray, variant: int) -> Vector2i:
	var x := EcoGrid.Terrain.SOIL
	for c in corners:
		if c != EcoGrid.Terrain.SOIL:
			x = c
			break
	if x == EcoGrid.Terrain.SOIL:
		return Vector2i(posmod(variant, SOIL_VARIANTS), 0)
	var mask := mask_of(corners, x)
	if mask == 15 and x == EcoGrid.Terrain.WATER:
		return WATER_FULL
	return pair_coords(x, mask)
