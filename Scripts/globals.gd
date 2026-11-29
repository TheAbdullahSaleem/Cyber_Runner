extends Node
var crystals = 0
var speed_powerup : bool = false
var speed_powerup_timer := 0.0
var player_speed : float
var distance_covered : int = 0
var max_distance : int = 0
@export var boost_durtion : float = 30.0
var jump_powerup : bool = false
var jump_powerup_timer := 0.0
var Dead : bool = false
var restart : bool = false
var menu : bool = true
var pause : bool = false
var distance : int = 0
var button_sound : bool = false
var crystals_sound : bool = false
var idle_sound : bool = false
var powerup_sound : bool = false
var jumping_sound : bool = false
var running_sound : bool = false
var dead_sound : bool = false
var on_floor : bool = true
var next_scene : String = "res://Scenes/menu.tscn"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

# Called every frame. 'delta' is the elapsed time since the previous frame.

func _process(delta: float) -> void:
	if max_distance <= distance_covered:
		max_distance = distance_covered
	if restart == true:
		restart1()
func activate_speedpup():
	speed_powerup = true
	speed_powerup_timer = boost_durtion
func activate_jumppup():
	jump_powerup = true
	jump_powerup_timer = boost_durtion
func restart1():
	menu = false
	restart = false
	pause = false
	Transition.go_to(get_tree().current_scene.scene_file_path)
func pause1():
	if pause:
		get_tree().paused = true
	else :
		get_tree().paused = false
