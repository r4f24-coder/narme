extends Control
## Menu utama: pilih karakter, kesulitan, lalu mulai 1 vs 1 atau Survival.

const Game = preload("res://scripts/game.gd")
const DIFF_NAMES := ["MUDAH", "NORMAL", "SULIT"]

var diff_button: Button


func _ready() -> void:
	var group := ButtonGroup.new()
	for i in Game.CHARS.size():
		var c: Dictionary = Game.CHARS[i]
		var b := Button.new()
		b.toggle_mode = true
		b.button_group = group
		b.position = Vector2(140 + i * 340, 200)
		b.size = Vector2(300, 250)
		b.button_pressed = (i == Game.p1_char)
		b.pressed.connect(_on_char.bind(i))
		add_child(b)

		var sw := ColorRect.new()
		sw.color = c.color
		sw.position = Vector2(110, 20)
		sw.size = Vector2(80, 80)
		sw.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(sw)

		var l := Label.new()
		l.text = "%s\n%s\nHP %d   SPD %d   ATK x%.1f" % [c.name, c.desc, int(c.hp), int(c.speed), c.dmg]
		l.position = Vector2(10, 115)
		l.size = Vector2(280, 130)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		l.add_theme_font_size_override("font_size", 22)
		b.add_child(l)

	diff_button = _make_button("", Vector2(490, 465), Vector2(300, 60))
	diff_button.pressed.connect(_on_diff)
	_refresh_diff()

	var vs := _make_button("MULAI 1 vs 1", Vector2(330, 560), Vector2(300, 80))
	vs.pressed.connect(func(): get_tree().change_scene_to_file("res://versus.tscn"))
	var sv := _make_button("SURVIVAL", Vector2(650, 560), Vector2(300, 80))
	sv.pressed.connect(func(): get_tree().change_scene_to_file("res://main.tscn"))


func _make_button(text: String, pos: Vector2, sz: Vector2) -> Button:
	var b := Button.new()
	b.text = text
	b.position = pos
	b.size = sz
	b.add_theme_font_size_override("font_size", 28)
	add_child(b)
	return b


func _on_char(i: int) -> void:
	Game.p1_char = i


func _on_diff() -> void:
	Game.difficulty = (Game.difficulty + 1) % 3
	_refresh_diff()


func _refresh_diff() -> void:
	diff_button.text = "CPU: " + DIFF_NAMES[Game.difficulty]


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		get_tree().quit()


func _draw() -> void:
	for i in 12:
		var c := Color("1b1f3b").lerp(Color("e07a5f"), float(i) / 11.0)
		draw_rect(Rect2(0, i * 60, 1280, 61), c)
	var font := ThemeDB.fallback_font
	draw_string(font, Vector2(0, 100), "SHADOW BRAWL", HORIZONTAL_ALIGNMENT_CENTER, 1280, 72)
	draw_string(font, Vector2(0, 160), "Pilih karakter", HORIZONTAL_ALIGNMENT_CENTER, 1280, 28)
