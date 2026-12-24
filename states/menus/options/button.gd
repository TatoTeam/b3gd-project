extends Button

@export var keybind_changer: Node
@export var keybind_range: Range

func _pressed() -> void:
	keybind_changer.set_key_count_keybinds(keybind_range.value)
