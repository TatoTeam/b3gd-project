extends Node2D

@export var label_settings:LabelSettings
@export var key_count: int = 4:
	set(value):
		key_count = value
		update_key_count()

@export var texture: Texture
@export var grid_size: Vector2i = Vector2i(11, 3)
@export var row = 1

@onready var multikey_layouts = load("res://b3gd/key_layouts.json")

func _ready() -> void:
	update_key_count()

func value_changed(value: float) -> void:
	key_count = value

func update_key_count():
	for child in get_children():
		child.queue_free()
	
	for i in key_count:
		var sprite = Sprite2D.new()
		sprite.texture = texture
		sprite.hframes = grid_size.x
		sprite.vframes = grid_size.y
		sprite.frame_coords = Vector2i(multikey_layouts.data[str(key_count)][i], row)
		sprite.position.x = (64 * i) - (32 * key_count)
		add_child(sprite)
		var key_actions = InputMap.action_get_events("note_input_" + str(key_count) + "k" + str(i))
		if key_actions.size() == 0:
			continue
		var label = Label.new()
		var key_action = key_actions[0]
		
		if key_action is InputEventKey:
			if key_action.physical_keycode == 0:
				label.text = OS.get_keycode_string(key_action.keycode)
			else:
				label.text = OS.get_keycode_string(key_action.physical_keycode)
		
		label.label_settings = label_settings
		
		sprite.add_child(label)


func _on_keybind_changer_input_updated() -> void:
	update_key_count()
