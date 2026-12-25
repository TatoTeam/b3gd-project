extends Node

func offset_changed(value: float) -> void:
	SaveManager.current_save.offset = value * 0.001

func downscroll_toggled(toggled_on: bool) -> void:
	SaveManager.current_save.downscroll = toggled_on
