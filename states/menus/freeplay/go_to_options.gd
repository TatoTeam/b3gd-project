extends Button

var options = "res://states/menus/options/options.tscn"

func _pressed() -> void:
	SceneQueue.start_scene_queue([options])
