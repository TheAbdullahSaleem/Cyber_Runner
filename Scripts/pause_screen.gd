extends CanvasLayer
@export var menu : CanvasLayer
@export var main : Node3D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.hide()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_texture_button_pressed() -> void:
	Globals.restart = true
	Globals.button_sound = true

func _on_texture_button_2_pressed() -> void:
	Globals.pause = false
	Globals.button_sound = true
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")

func _on_texture_button_3_pressed() -> void:
	Globals.button_sound = true
	Globals.pause = false
	main.get_tree().paused = false
	self.hide()
