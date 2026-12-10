class_name VillageView
extends Node2D
## Desenha a vila: o coração, a borda e as construções.
## Usa os PNGs de assets/art/buildings/ quando existem; senão, as formas provisórias.
## A base de cada construção fica na célula dela (pés no meio da borda de baixo).

const _COLORS := {
	"solar_panel": Color("2b3555"),
	"workshop": Color("8a5a3a"),
	"cistern": Color("4a8fb0"),
	"greenhouse": Color("9cff6b"),
	"filter": Color("6ff2e8"),
	"wall": Color("7d7468"),
}
## Tipo da construção -> PNG em assets/art/.
const _SPRITES := {
	"solar_panel": "buildings/building_painel_solar.png",
	"workshop": "buildings/building_oficina.png",
	"cistern": "buildings/building_cisterna.png",
	"greenhouse": "buildings/building_estufa.png",
	"filter": "buildings/building_filtro.png",
	"wall": "buildings/building_muro.png",
}
const _HEART := "buildings/building_coracao.png"
## Construção sem energia fica mais escura (até existir a versão "_sem_energia").
const _UNPOWERED := Color(0.62, 0.62, 0.7)

var village: VillageState
var tile_size := 32
## Tipo em modo de construção ("" = fora do modo) e a célula sob o mouse.
var ghost_type := ""
var ghost_cell := Vector2i.ZERO
## Sprites das construções, ordenados por y com árvores e personagens.
var _pool: SpritePool


func _process(_delta: float) -> void:
	queue_redraw()


func _draw() -> void:
	if _pool == null:
		_pool = SpriteUtil.depth_pool(self, "Vila")
	_pool.begin()
	if village == null:
		_pool.finish()
		return
	var t := float(tile_size)
	var c := (Vector2(village.center) + Vector2(0.5, 0.5)) * t
	draw_arc(c, village.radius * t, 0, TAU, 64, Color(0.61, 1.0, 0.42, 0.35), 2)
	# O coração é chato, rente ao chão: fica embaixo de todos.
	_draw_heart(c)
	for b in village.buildings:
		var cell := Vector2i(int(b.x), int(b.y))
		var powered: bool = b.get("powered", true)
		var tex := SpriteUtil.tex(str(_SPRITES.get(b.type, "")))
		if tex != null:
			_pool.put(tex, _feet(cell), Color.WHITE if powered else _UNPOWERED)
		else:
			_draw_placeholder(cell, str(b.type), powered)
	if ghost_type != "":
		var gtex := SpriteUtil.tex(str(_SPRITES.get(ghost_type, "")))
		var gr := Rect2(Vector2(ghost_cell) * t, Vector2(t, t))
		draw_rect(gr, Color(1, 1, 1, 0.18))
		draw_rect(gr, Color.WHITE, false, 1.0)
		if gtex != null:
			_pool.put(gtex, _feet(ghost_cell), Color(1, 1, 1, 0.55))
		else:
			draw_rect(gr.grow(-3), (_COLORS.get(ghost_type, Color.WHITE) as Color) * Color(1, 1, 1, 0.5))
	_pool.finish()


func _feet(cell: Vector2i) -> Vector2:
	return (Vector2(cell) + Vector2(0.5, 1.0)) * float(tile_size)


## Coração: a fogueira fica centrada na célula do centro, com o fogo tremendo.
func _draw_heart(c: Vector2) -> void:
	var tex := SpriteUtil.tex(_HEART)
	if tex == null:
		draw_circle(c + Vector2(0, 6), 10, Color("5b4a3a"))
		draw_circle(c, 6, Color("d9572b"))
		draw_circle(c + Vector2(0, -3), 3, Color("ffd23f"))
		return
	var size := tex.get_size()
	draw_texture(tex, (c - size / 2.0).round())
	# Brilho do fogo (até chegar a tira building_coracao_fogo_4f).
	var s := Time.get_ticks_msec() / 1000.0
	var flick := 0.5 + 0.25 * sin(s * 9.0) + 0.15 * sin(s * 23.0)
	draw_circle(c + Vector2(0, -2), 7.0 + flick * 2.0, Color(1.0, 0.6, 0.2, 0.18 + 0.1 * flick))
	draw_circle(c + Vector2(0, -3), 3.0 + flick, Color(1.0, 0.85, 0.35, 0.35))


func _draw_placeholder(cell: Vector2i, type: String, powered: bool) -> void:
	var t := float(tile_size)
	var r := Rect2(Vector2(cell) * t + Vector2(3, 3), Vector2(t - 6, t - 6))
	draw_rect(r, _COLORS.get(type, Color.MAGENTA))
	draw_rect(r, Color(1, 1, 1, 0.6) if powered else Color(0, 0, 0, 0.6), false, 1.5)
