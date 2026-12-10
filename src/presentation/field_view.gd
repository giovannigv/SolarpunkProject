class_name FieldView
extends Node2D
## Desenha o campo (caído, inimigos, ninho, ruína, túmulos) com formas simples.
## São marcadores provisórios no tamanho da arte final (personagem ~24x40 px),
## para trocar por sprites depois sem mexer na simulação (ADR-001).

const _FALLER := Color("e8c39e")
const _FALLER_CLOTH := Color("3f6b4a")
const _STRATA_LILAC := Color("b9a6e0")
const _STRATA_CYAN := Color("6ff2e8")
const _FUMARA := Color("d9572b")
const _UMBRA := Color("2b3555")
const _REGEN := Color("9cff6b")
const _STONE := Color("7d7468")
const _WARN := Color("ffd23f")
const _ENEMY_COLORS := {
	"rust_rat": Color("a0522d"),
	"sludge_boar": Color("5b4a3a"),
	"spitter_toad": Color("8a9a3a"),
}
## Inimigo -> prefixo do sprite em assets/art/ e altura visível (para a barra de vida).
const _ENEMY_SPRITES := {
	"rust_rat": ["creatures/creature_rato_ferrugem", 20, 18],
	"spitter_toad": ["creatures/creature_sapo_cuspidor", 26, 22],
	"sludge_boar": ["creatures/creature_javali_lodo", 56, 40],
}
const _ENEMY_SIZES := {
	"rust_rat": Vector2(20, 12),
	"sludge_boar": Vector2(30, 22),
	"spitter_toad": Vector2(22, 16),
}

var field: FieldState
var field_config: Dictionary
var tile_size := 32
## Estágios de Empenho sendo carregados agora (só para desenhar).
var charging_stages := 0
## Sprites dos atores, ordenados por y com árvores e construções.
var _pool: SpritePool
## Última posição vista de cada ator (para saber se está andando).
var _last_pos: Dictionary = {}


func _process(_delta: float) -> void:
	queue_redraw()


func _px(cell_pos: Vector2) -> Vector2:
	return cell_pos * tile_size


func _draw() -> void:
	if _pool == null:
		_pool = SpriteUtil.depth_pool(self, "Campo")
	_pool.begin()
	if field == null:
		_pool.finish()
		return
	for a in field.of_kind(Actor.RUIN):
		_draw_ruin(a)
	for a in field.of_kind(Actor.NEST):
		_draw_nest(a)
	for a in field.of_kind(Actor.GRAVE):
		_draw_grave(a)
	# Quem está mais abaixo na tela é desenhado por cima.
	var movers: Array[Actor] = field.of_kind(Actor.ENEMY)
	movers.append_array(field.of_kind(Actor.VILLAGER))
	for t in field.of_kind(Actor.TRADER):
		_draw_trader(t)
	var me := field.faller()
	if me != null:
		movers.append(me)
	movers.sort_custom(func(a: Actor, b: Actor) -> bool: return a.pos.y < b.pos.y)
	for a in movers:
		if a.kind == Actor.FALLER:
			_draw_faller(a)
		elif a.kind == Actor.VILLAGER:
			_draw_villager(a)
		else:
			_draw_enemy(a)
	_pool.finish()


## Está andando desde o último quadro desenhado?
func _moving(a: Actor) -> bool:
	var before: Vector2 = _last_pos.get(a.id, a.pos)
	_last_pos[a.id] = a.pos
	return before.distance_squared_to(a.pos) > 0.000001


## Bicho visto de lado: só tem o quadro virado para a direita; espelha quando vai para a esquerda.
func _put_creature(a: Actor, prefix: String, shadow_w: int, modulate_color: Color) -> bool:
	var moving := _moving(a)
	var strip := SpriteUtil.tex(prefix + "_idle_right_1f.png")
	if strip == null:
		return false
	var feet := _px(a.pos)
	if moving:
		feet.y -= float(int(Time.get_ticks_msec() / 110) % 2)
	var sh := SpriteUtil.shadow(shadow_w)
	var s := _pool.put(sh, _px(a.pos))
	s.position.y -= 1.0
	s.offset = Vector2(-floorf(shadow_w / 2.0), -floorf(sh.get_height() / 2.0) + 1.0)
	_pool.put(strip, feet, modulate_color, a.facing.x < -0.1)
	return true


## Desenha um personagem como sprite (com sombra). Devolve false se não há arte.
func _put_char(a: Actor, prefix: String, shadow_w: int, modulate_color := Color.WHITE) -> bool:
	var moving := _moving(a)
	var got := SpriteUtil.char_frame(prefix, SpriteUtil.dir_name(a.facing), moving)
	if got.is_empty():
		return false
	var feet := _px(a.pos)
	var tex: Texture2D = got[0]
	# Com um quadro só, um pulinho a cada passo mostra que está andando.
	if moving and tex.get_height() == 48 and not (tex is AtlasTexture):
		feet.y -= float(int(Time.get_ticks_msec() / 140) % 2)
	# A sombra fica 1 px "acima" na ordenação para sempre sair embaixo do corpo.
	var sh := SpriteUtil.shadow(shadow_w)
	var s := _pool.put(sh, _px(a.pos))
	s.position.y -= 1.0
	s.offset = Vector2(-floorf(shadow_w / 2.0), -floorf(sh.get_height() / 2.0) + 1.0)
	_pool.put(tex, feet, modulate_color, got[1])
	return true


func _shadow(p: Vector2, w: float) -> void:
	draw_set_transform(p, 0.0, Vector2(1.0, 0.4))
	draw_circle(Vector2.ZERO, w / 2.0, Color(0, 0, 0, 0.35))
	draw_set_transform(Vector2.ZERO)


func _draw_faller(me: Actor) -> void:
	var feet := _px(me.pos)
	var flash := me.timer("hurt_flash") > 0.0
	var dodge := me.timer("dodge") > 0.0
	var alpha := 0.5 if dodge else 1.0
	var tint := Color(2.5, 2.5, 2.5, alpha) if flash else Color(1, 1, 1, alpha)
	if _put_char(me, "chars/char_caido", 20, tint):
		_draw_faller_overlay(me, feet)
		return
	_shadow(feet, 22)
	var body := Rect2(feet + Vector2(-9, -28), Vector2(18, 22))
	draw_rect(body, (Color.WHITE if flash else _FALLER_CLOTH) * Color(1, 1, 1, alpha))
	draw_rect(Rect2(feet + Vector2(-8, -6), Vector2(6, 6)), _UMBRA * Color(1, 1, 1, alpha))
	draw_rect(Rect2(feet + Vector2(2, -6), Vector2(6, 6)), _UMBRA * Color(1, 1, 1, alpha))
	draw_circle(feet + Vector2(0, -34), 7, (Color.WHITE if flash else _FALLER) * Color(1, 1, 1, alpha))
	# Asa quebrada (é um caído das Velas): um traço lilás nas costas.
	draw_line(feet + Vector2(-10, -26), feet + Vector2(-16, -36), _STRATA_LILAC, 2)
	_draw_faller_overlay(me, feet)


## Golpe, bastão e Empenho: por cima de tudo (até chegar a animação de ataque).
func _draw_faller_overlay(me: Actor, feet: Vector2) -> void:
	# Bastão de cobre, apontando para onde está virado (só durante o golpe).
	var hand := feet + Vector2(0, -18)
	var swing := me.timer("swing") > 0.0
	if swing:
		draw_line(hand, hand + me.facing * tile_size * 1.2, Color("c07a3a"), 3)
		var reach := float(field_config.get("weapon", {}).get("reach", 1.4)) * tile_size
		var half := deg_to_rad(float(field_config.get("weapon", {}).get("arc_degrees", 120))) / 2.0
		draw_arc(feet, reach, me.facing.angle() - half, me.facing.angle() + half, 16, Color(1, 1, 1, 0.5), 2)
	if charging_stages > 0:
		for i in charging_stages:
			draw_circle(feet + Vector2(-8 + i * 8, -52), 3, _WARN)


func _draw_enemy(e: Actor) -> void:
	var feet := _px(e.pos)
	var size: Vector2 = _ENEMY_SIZES.get(e.type_id, Vector2(20, 16))
	var spr: Array = _ENEMY_SPRITES.get(e.type_id, [])
	var flash := e.timer("hurt_flash") > 0.0
	var winding: bool = e.data.get("winding", false)
	var tint := Color(2.5, 2.5, 2.5) if flash else (Color(1.35, 1.1, 0.8) if winding else Color.WHITE)
	if not spr.is_empty() and _put_creature(e, str(spr[0]), int(spr[2]), tint):
		size = Vector2(maxf(size.x, 20.0), float(spr[1]))
	else:
		var color: Color = _ENEMY_COLORS.get(e.type_id, Color.MAGENTA)
		_shadow(feet, size.x)
		if flash:
			color = Color.WHITE
		draw_rect(Rect2(feet + Vector2(-size.x / 2, -size.y), size), color)
		# Olho e manchas de poluição (fauna mutada).
		var eye := feet + Vector2(signf(e.facing.x if absf(e.facing.x) > 0.1 else 1.0) * size.x * 0.3, -size.y * 0.7)
		draw_circle(eye, 2, _FUMARA)
		draw_circle(feet + Vector2(-size.x * 0.2, -size.y * 0.4), 2, Color("6a7b2a"))
	# Aviso de golpe: um "!" amarelo e o alcance.
	if e.data.get("winding", false):
		var spec: Dictionary = field_config.get("enemies", {}).get(e.type_id, {})
		draw_arc(feet, float(spec.get("reach", 1.0)) * tile_size, 0, TAU, 24, Color(1, 0.8, 0.2, 0.6), 1.5)
		draw_rect(Rect2(feet + Vector2(-2, -size.y - 18), Vector2(4, 9)), _WARN)
		draw_rect(Rect2(feet + Vector2(-2, -size.y - 7), Vector2(4, 3)), _WARN)
	# Vida e Grau (pontinhos).
	var w := size.x
	draw_rect(Rect2(feet + Vector2(-w / 2, -size.y - 5), Vector2(w, 3)), Color(0, 0, 0, 0.6))
	draw_rect(Rect2(feet + Vector2(-w / 2, -size.y - 5), Vector2(w * clampf(e.hp / e.max_hp, 0, 1), 3)), _FUMARA)
	for i in e.grau:
		draw_rect(Rect2(feet + Vector2(-w / 2 + i * 5, -size.y - 10), Vector2(3, 3)), _STRATA_LILAC)


func _draw_nest(n: Actor) -> void:
	var c := _px(n.pos)
	var active: bool = n.data.get("active", false)
	var tex := SpriteUtil.tex("creatures/creature_ninho_ativo.png" if active else "creatures/creature_ninho_purificado.png")
	if tex != null:
		# O ninho pulsa devagar enquanto está ativo.
		var pulse := 1.0 + (0.12 * sin(Time.get_ticks_msec() / 300.0) if active else 0.0)
		_pool.put(tex, c + Vector2(0, 20), Color(pulse, pulse, pulse))
	if active:
		if tex == null:
			draw_circle(c, 15, Color("3a2d24"))
			draw_circle(c + Vector2(-5, -3), 4, _FUMARA)
			draw_circle(c + Vector2(6, 2), 3, _FUMARA)
		var needed := float(field_config.get("nest", {}).get("purify_seconds", 6.0))
		var p := clampf(float(n.data.get("progress", 0.0)) / needed, 0.0, 1.0)
		if p > 0.0:
			draw_arc(c, 19, -PI / 2, -PI / 2 + TAU * p, 32, _REGEN, 3)
		for i in n.grau:
			draw_rect(Rect2(c + Vector2(-8 + i * 6, -34), Vector2(4, 4)), _STRATA_LILAC)
	elif tex == null:
		draw_circle(c, 13, Color("4a5a2a"))
		draw_circle(c, 5, _REGEN)


func _draw_ruin(r: Actor) -> void:
	var feet := _px(r.pos)
	var read: bool = r.data.get("read", false)
	draw_rect(Rect2(feet + Vector2(-12, -36), Vector2(9, 36)), _STRATA_LILAC.darkened(0.3))
	draw_rect(Rect2(feet + Vector2(4, -24), Vector2(9, 24)), _STRATA_LILAC.darkened(0.4))
	draw_rect(Rect2(feet + Vector2(-12, -38), Vector2(25, 4)), _STRATA_LILAC.darkened(0.2))
	draw_rect(Rect2(feet + Vector2(-10, -30), Vector2(5, 3)), _STRATA_CYAN if not read else _STRATA_CYAN.darkened(0.6))


func _draw_grave(g: Actor) -> void:
	var feet := _px(g.pos)
	var tex := SpriteUtil.tex("props/props_tumulo.png")
	if tex != null:
		_pool.put(tex, feet + Vector2(0, 4))
		return
	draw_rect(Rect2(feet + Vector2(-7, -18), Vector2(14, 18)), _STONE)
	draw_rect(Rect2(feet + Vector2(-1, -15), Vector2(2, 10)), _UMBRA)
	draw_rect(Rect2(feet + Vector2(-4, -12), Vector2(8, 2)), _UMBRA)
	draw_circle(feet + Vector2(0, -22), 2, _STRATA_CYAN)


func _draw_villager(p: Actor) -> void:
	var feet := _px(p.pos)
	_shadow(feet, 16)
	var hue := float(hash(str(p.data.get("name", ""))) % 360) / 360.0
	draw_rect(Rect2(feet + Vector2(-7, -22), Vector2(14, 17)), Color.from_hsv(hue, 0.45, 0.75))
	draw_rect(Rect2(feet + Vector2(-6, -5), Vector2(5, 5)), _UMBRA)
	draw_rect(Rect2(feet + Vector2(1, -5), Vector2(5, 5)), _UMBRA)
	draw_circle(feet + Vector2(0, -27), 5, _FALLER)
	# Necessidade alta: uma gota (sede) ou um ponto (fome) em cima da cabeça.
	if float(p.data.get("thirst", 0.0)) > 0.6:
		draw_circle(feet + Vector2(-4, -38), 2.5, Color("4a8fb0"))
	if float(p.data.get("hunger", 0.0)) > 0.6:
		draw_circle(feet + Vector2(4, -38), 2.5, _FUMARA)


func _draw_trader(t: Actor) -> void:
	var feet := _px(t.pos)
	_shadow(feet, 34)
	draw_rect(Rect2(feet + Vector2(-16, -22), Vector2(32, 16)), Color("8a5a3a"))
	draw_rect(Rect2(feet + Vector2(-14, -32), Vector2(28, 10)), Color("e8d9b0"))
	draw_circle(feet + Vector2(-10, -4), 4, Color("4a443c"))
	draw_circle(feet + Vector2(10, -4), 4, Color("4a443c"))
	draw_rect(Rect2(feet + Vector2(-4, -30), Vector2(8, 6)), Color("4a8fb0"))
