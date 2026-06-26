extends CanvasLayer

@onready var background = $Background
@onready var logo = $Logo
@onready var label = $text_loading

var logo_godot = preload("res://assets/ui/Logo_Godot.png")
var logo_ipb = preload("res://assets/ui/Logo_IPB.png")
var bg_godot = preload("res://assets/ui/LoadingGodot.png")
var bg_ipb = preload("res://assets/ui/LoadingIpb.png")
var bg_nama = preload("res://assets/ui/LoadingNama.png")

var current_screen = 0

func _ready():
	show_screen(0)

func show_screen(index: int):
	match index:
		0:
			background.texture = bg_godot
			logo.texture = logo_godot
			logo.visible = true
			label.visible = false
		1:
			background.texture = bg_ipb
			logo.texture = logo_ipb
			logo.visible = true
			label.visible = false
		2:
			background.texture = bg_nama
			logo.visible = false
			label.visible = true
			label.text = "GKV TEAM HACKER ANONYMOUS\n\nMuhammad Alif Baha Badiuzzaman (M0403241129)\nMaulana Syarif Hidayatullah (M0403241049)\nAlden Nara Nabiha Kayana Hylmi (M0403241025)\nFatima Feyruz Chalisa (M0403241056)"

	background.modulate.a = 0.0
	logo.modulate.a = 0.0
	label.modulate.a = 0.0

	var tween = create_tween()
	tween.tween_property(background, "modulate:a", 1.0, 1.0)
	tween.parallel().tween_property(logo, "modulate:a", 1.0, 1.0)
	tween.parallel().tween_property(label, "modulate:a", 1.0, 1.0)
	tween.tween_interval(2.0)
	tween.tween_property(background, "modulate:a", 0.0, 1.0)
	tween.parallel().tween_property(logo, "modulate:a", 0.0, 1.0)
	tween.parallel().tween_property(label, "modulate:a", 0.0, 1.0)
	tween.tween_callback(func():
		current_screen += 1
		if current_screen < 3:
			show_screen(current_screen)
		else:
			get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")
	)
	
