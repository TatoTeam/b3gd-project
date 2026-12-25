extends Node

var volume: float = 1.0:
	set(value):
		volume = value
		value_to_change.value = value
		var volume_adj = pow(volume, 2)
		AudioServer.set_bus_volume_linear(0, volume_adj)
		
		SaveManager.current_save.custom_data.volume = volume

@export var volume_step = 0.1

@export_group("Visual Updater")
@export var animation_player: AnimationPlayer
@export var enter_animation_name: String
@export var exit_animation_name: String
@export var value_to_change: Range
@export var click_player: AudioStreamPlayer

var volume_bar_visible = false
var timer: Timer = null

func _ready() -> void:
	timer = Timer.new()
	add_child(timer)
	timer.one_shot = true
	timer.timeout.connect(hide_volume_bar)
	
	if SaveManager.current_save.custom_data.has("volume"):
		volume = SaveManager.current_save.custom_data.volume
	else:
		SaveManager.current_save.custom_data.volume = 1.0

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("volume_down"):
		volume = max(volume - volume_step, 0.0)
		click_player.play()
		show_volume_bar()
	
	if event.is_action_pressed("volume_up"):
		volume = min(volume + volume_step, 1.0)
		click_player.play()
		show_volume_bar()


func show_volume_bar():
	if volume_bar_visible:
		timer.start(1.0)
		return
	
	volume_bar_visible = true
	animation_player.play(enter_animation_name)
	timer.start(1.0)

func hide_volume_bar():
	volume_bar_visible = false
	animation_player.play(exit_animation_name)
