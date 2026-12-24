extends CanvasLayer

func _init() -> void:
	hide()

@export var song: AudioStreamPlayer
var freeplay = preload("res://states/menus/freeplay/freeplay.tscn")

var paused = false:
	set(value):
		paused = value
		get_tree().paused = value
		if paused:
			show()
			song.play()
		else:
			hide()
			song.stop()

func _input(event: InputEvent) -> void:
	if get_tree().paused != paused:
		return
	if ChartEditor.instance != null and ChartEditor.instance.visible:
		return
	if event.is_action_pressed("pause"):
		paused = !paused


func _on_unpause_pressed() -> void:
	if get_tree().paused != paused:
		return
	paused = false

func _on_freeplay_pressed() -> void:
	paused = false
	get_tree().change_scene_to_packed(freeplay)
