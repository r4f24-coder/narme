extends RefCounted
## Data bersama: daftar karakter orisinal, pilihan menu, setup input.

static var p1_char := 0
static var difficulty := 1  # 0 mudah, 1 normal, 2 sulit
static var skin_error := ""  # ditampilkan di layar bila skin gagal dimuat

const CHARS := [
	{
		"name": "KAGE", "desc": "Seimbang",
		"color": Color("3b6ea5"), "accent": Color("f2c14e"),
		"hp": 140.0, "speed": 220.0, "dmg": 1.0, "jump": -540.0, "skin": "",
	},
	{
		"name": "BAJA", "desc": "Berat dan kuat",
		"color": Color("8c2f39"), "accent": Color("d9d9d9"),
		"hp": 190.0, "speed": 170.0, "dmg": 1.2, "jump": -500.0, "skin": "",
	},
	{
		"name": "ANGIN", "desc": "Cepat dan lincah",
		"color": Color("2f8f5b"), "accent": Color("f4f1de"),
		"hp": 110.0, "speed": 290.0, "dmg": 0.9, "jump": -610.0, "skin": "",
	},
]


static func apply(f, idx: int) -> void:
	var c: Dictionary = CHARS[idx]
	f.body_color = c.color
	f.accent = c.accent
	f.max_hp = c.hp
	f.hp = f.max_hp
	f.speed = c.speed
	f.dmg_mult = c.dmg
	f.jump_vel = c.jump
	if f.is_player:
		skin_error = ""
	var sp: String = c.get("skin", "")
	if sp != "":
		var ok: bool = f.set_skin(sp)
		if f.is_player and (not ok or f.skin_msg != ""):
			skin_error = "SKIN %s %s: %s" % [c.name, "GAGAL" if not ok else "peringatan", f.skin_msg]
	elif f.is_player:
		for other in CHARS:
			if other.get("skin", "") != "":
				skin_error = "Karakter %s belum diberi skin (isi \"skin\" di game.gd)" % c.name
				break


static func setup_input() -> void:
	var map := {
		"left": [KEY_A, KEY_LEFT],
		"right": [KEY_D, KEY_RIGHT],
		"jump": [KEY_W, KEY_UP, KEY_SPACE],
		"attack": [KEY_J, KEY_Z],
		"skill1": [KEY_K, KEY_X],
		"skill2": [KEY_L, KEY_C],
	}
	for a in map:
		if InputMap.has_action(a):
			continue
		InputMap.add_action(a)
		for k in map[a]:
			var ev := InputEventKey.new()
			ev.physical_keycode = k
			InputMap.action_add_event(a, ev)
