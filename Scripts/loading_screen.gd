extends Node

const MAIN_PATH = "res://Scenes/menu.tscn"
@onready var bar: ProgressBar = $ProgressBar

func _ready() -> void:
	ResourceLoader.load_threaded_request(MAIN_PATH)

func _process(_delta: float) -> void:
	var progress := []
	var status = ResourceLoader.load_threaded_get_status(MAIN_PATH, progress)
	bar.value = progress[0] * 100
	if status == ResourceLoader.THREAD_LOAD_LOADED:
		get_tree().change_scene_to_packed(ResourceLoader.load_threaded_get(MAIN_PATH))
