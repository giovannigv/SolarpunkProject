class_name SettlementView
extends Node2D
## Desenha os lugares do mundo que não são a vila do jogador (B2: Riverfield):
## as construções viram sprites no grupo "Lugares" de "Profundidade", para se
## ordenarem com árvores e personagens. Sem PNG, desenha um bloco provisório.
## Só lê config.settlements; quem diz o que é sólido é o [Settlements].

var tile_size := 32
## config.settlements ({id: spec}).
var settlements: Dictionary = {}:
	set(value):
		settlements = value
		_dirty = true
## Mostra o nome do lugar sobre ele.
var font: Font

var _pool: SpritePool
var _dirty := true


func _process(_delta: float) -> void:
	if _dirty:
		_dirty = false
		_rebuild()
		queue_redraw()


func _rebuild() -> void:
	if _pool == null:
		_pool = SpriteUtil.depth_pool(self, "Lugares")
	_pool.begin()
	for id: String in settlements:
		for b: Dictionary in settlements[id].get("buildings", []):
			var t := SpriteUtil.tex("buildings/building_%s.png" % str(b.get("type", "")))
			if t != null:
				_pool.put(t, Settlements.feet(b) * tile_size)
	_pool.finish()


func _draw() -> void:
	for id: String in settlements:
		var spec: Dictionary = settlements[id]
		for b: Dictionary in spec.get("buildings", []):
			if SpriteUtil.tex("buildings/building_%s.png" % str(b.get("type", ""))) != null:
				continue
			var cell := Settlements._vec2(b.get("cell"))
			var size := Settlements._vec2(b.get("size"), Vector2.ONE)
			draw_rect(Rect2(cell * tile_size, size * tile_size), Color("8a5a3a", 0.85))
		# Lugar de troca: um tapete claro na frente da barraca.
		if spec.has("trade_spot"):
			var spot := Settlements.trade_spot(spec) * tile_size
			draw_circle(spot, tile_size * 0.45, Color(1.0, 0.95, 0.8, 0.18))
