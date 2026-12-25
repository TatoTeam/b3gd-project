extends Button

func _pressed() -> void:
	SceneQueue.end_scene()
	SaveManager.save_current_save_to_file()
