extends Node

const GAME_PATH = "res://Scenes/Main.tscn"
const LOADING_PATH = "res://Scenes/loading_screen.tscn"

@onready var label: Label = $Control/TextureRect/Label
@onready var label_2: Label = $Control/TextureRect/Label2
@onready var play_button: TextureButton = $Control/TextureButton
@onready var animation_player: AnimationPlayer = $"3d_stuff/RUN_GUY_V1/AnimationPlayer"

func _ready() -> void:
	label.text = str(Globals.crystals)
	label_2.text = str(Globals.max_distance)
	animation_player.play("idle")

	if not play_button.pressed.is_connected(_on_texture_button_pressed):
		play_button.pressed.connect(_on_texture_button_pressed)
		
func _on_texture_button_pressed() -> void:
	Globals.button_sound = true
	Globals.next_scene = GAME_PATH
	Transition.go_to(LOADING_PATH)
