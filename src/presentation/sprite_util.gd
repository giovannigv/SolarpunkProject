class_name SpriteUtil
extends RefCounted
## Ajuda a desenhar a arte de assets/art/: carrega com cache e desenha
## pelos pés (meio da borda de baixo do quadro), como pede a lista de arte.
##
## Tiras de animação: quadros lado a lado, da esquerda para a direita, todos
## do mesmo tamanho. Use [method frame] para pegar um quadro.
## Se o PNG ainda não existe, [method tex] devolve null e quem chama desenha
## a forma provisória: dá para ligar a arte aos poucos.

static var _cache: Dictionary = {}


## Textura em res://assets/art/<path> (ex.: "nature/nature_arvore_adulta.png"), ou null.
static func tex(path: String) -> Texture2D:
	if _cache.has(path):
		return _cache[path]
	var full := "res://assets/art/" + path
	var t: Texture2D = load(full) if ResourceLoader.exists(full) else null
	_cache[path] = t
	return t


## Quadro [param i] de uma tira com [param count] quadros.
static func frame(strip: Texture2D, count: int, i: int) -> AtlasTexture:
	var a := AtlasTexture.new()
	a.atlas = strip
	var w := strip.get_width() / maxi(count, 1)
	a.region = Rect2(posmod(i, count) * w, 0, w, strip.get_height())
	return a


## Quadro da tira que vale agora, a [param fps] quadros por segundo.
static func frame_now(strip: Texture2D, count: int, fps: float) -> AtlasTexture:
	return frame(strip, count, int(Time.get_ticks_msec() / 1000.0 * fps))


## Desenha [param t] em [param ci] com os pés em [param feet] (coordenadas locais).
static func draw_at_feet(ci: CanvasItem, t: Texture2D, feet: Vector2, modulate := Color.WHITE, flip_h := false) -> void:
	var size := t.get_size()
	var pos := (feet - Vector2(size.x / 2.0, size.y)).round()
	if flip_h:
		ci.draw_texture_rect(t, Rect2(pos + Vector2(size.x, 0), Vector2(-size.x, size.y)), false, modulate)
	else:
		ci.draw_texture(t, pos, modulate)


## O grupo de sprites [param pool_name] dentro do nó "Profundidade" (irmão de [param view]).
## Se a cena ainda não tem "Profundidade", cria um logo antes do FieldView.
static func depth_pool(view: Node, pool_name: String) -> SpritePool:
	var parent := view.get_parent()
	var depth := parent.get_node_or_null("Profundidade") as Node2D
	if depth == null:
		depth = Node2D.new()
		depth.name = "Profundidade"
		depth.y_sort_enabled = true
		parent.add_child(depth)
		var field := parent.get_node_or_null("FieldView")
		if field != null:
			parent.move_child(depth, field.get_index())
	var pool := depth.get_node_or_null(pool_name) as SpritePool
	if pool == null:
		pool = SpritePool.new()
		pool.name = pool_name
		depth.add_child(pool)
	return pool


static var _shadows: Dictionary = {}


## Sombra oval (largura [param w] px) para pôr sob personagens; altura = 40% da largura.
static func shadow(w: int) -> Texture2D:
	if _shadows.has(w):
		return _shadows[w]
	var h := maxi(int(w * 0.4), 3)
	var img := Image.create(w, h, false, Image.FORMAT_RGBA8)
	for y in h:
		for x in w:
			var dx := (x + 0.5 - w / 2.0) / (w / 2.0)
			var dy := (y + 0.5 - h / 2.0) / (h / 2.0)
			if dx * dx + dy * dy <= 1.0:
				img.set_pixel(x, y, Color(0, 0, 0, 0.32))
	var t := ImageTexture.create_from_image(img)
	_shadows[w] = t
	return t


## Nome da direção da lista de arte para um vetor: "down", "up", "left" ou "right".
static func dir_name(v: Vector2) -> String:
	if absf(v.x) > absf(v.y):
		return "right" if v.x > 0.0 else "left"
	return "down" if v.y >= 0.0 else "up"


## Quadro atual de um personagem [param prefix] (ex.: "chars/char_caido"), na direção
## [param dir], andando ou parado. Procura a tira de andar (6 quadros), a de parado
## (4 quadros) e por fim um quadro só. Sem "left", usa "right" espelhado.
## Devolve [textura, espelhar] ou [] se não houver arte.
static func char_frame(prefix: String, dir: String, moving: bool) -> Array:
	var tries := []
	if moving:
		tries.append(["walk", 6, 10.0])
	tries.append(["idle", 4, 5.0])
	tries.append(["idle", 1, 1.0])
	for t: Array in tries:
		for d: String in ([dir, "right"] if dir == "left" else [dir]):
			var strip := tex("%s_%s_%s_%df.png" % [prefix, t[0], d, t[1]])
			if strip != null:
				var f: Texture2D = strip if int(t[1]) == 1 else frame_now(strip, int(t[1]), float(t[2]))
				return [f, d != dir]
	return []
