extends CanvasLayer

var rect := ColorRect.new()
var busy := false

func _ready() -> void:
	layer = 100
	process_mode = Node.PROCESS_MODE_ALWAYS
	rect.color = Color.BLACK
	rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rect.modulate.a = 1.0
	add_child(rect)
	create_tween().tween_property(rect, "modulate:a", 0.0, 0.5)

func go_to(target, time := 0.5) -> void:
	if busy:
		return
	busy = true
	rect.mouse_filter = Control.MOUSE_FILTER_STOP
	var t := create_tween()
	t.tween_property(rect, "modulate:a", 1.0, time)
	await t.finished
	get_tree().paused = false
	if target is PackedScene:
		get_tree().change_scene_to_packed(target)
	else:
		get_tree().change_scene_to_file(target)
	await get_tree().process_frame
	busy = false
	t = create_tween()
	t.tween_property(rect, "modulate:a", 0.0, time)
	await t.finished
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	
