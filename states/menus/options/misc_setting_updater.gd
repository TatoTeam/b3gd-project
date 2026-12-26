extends Node

@export var offset: SpinBox
@export var downscroll: CheckBox

func _ready() -> void:
	offset.value = SaveManager.current_save.offset * 1000
	downscroll.button_pressed = SaveManager.current_save.downscroll

func offset_changed(value: float) -> void:
	SaveManager.current_save.offset = value * 0.001

func downscroll_toggled(toggled_on: bool) -> void:
	SaveManager.current_save.downscroll = toggled_on
