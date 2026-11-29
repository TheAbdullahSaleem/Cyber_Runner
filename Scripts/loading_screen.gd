extends Node

@onready var bar: ProgressBar = $ProgressBar
var target := ""

func _ready() -> void:
	target = Globals.next_scene
	ResourceLoader.load_threaded_request(target)

func _process(_delta: float) -> void:
	var progress := []
	var status = ResourceLoader.load_threaded_get_status(target, progress)
	bar.value = progress[0] * 100
	if status == ResourceLoader.THREAD_LOAD_LOADED:
		set_process(false)
		Transition.go_to(ResourceLoader.load_threaded_get(target))
