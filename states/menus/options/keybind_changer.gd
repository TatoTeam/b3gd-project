extends Node

var setting_note_input_keybinds = false
var current_note = -1
var key_count = -1

signal input_updated

func _ready() -> void:
	set_process_unhandled_input(true)

func set_key_count_keybinds(count: int) -> void:
	key_count = count
	current_note = 0
	setting_note_input_keybinds = true

func finish_key_count_keybinds() -> void:
	key_count = -1
	current_note = -1
	setting_note_input_keybinds = false
	
	for action in InputMap.get_actions():
		if action.begins_with("ui_"):
			continue

func _input(event: InputEvent) -> void:
	if !(event is InputEventKey or event is InputEventJoypadButton):
		return
	
	if event.is_echo():
		return
	if !event.is_pressed():
		return
	
	var action_to_set = ""
	if setting_note_input_keybinds:
		action_to_set = "note_input_" + str(key_count) + "k" + str(current_note)
	
	if action_to_set == "":
		return
	
	if !InputMap.has_action(action_to_set):
		InputMap.add_action(action_to_set)
	InputMap.action_erase_events(action_to_set)
	InputMap.action_add_event(action_to_set, event)
	
	input_updated.emit()
	
	if setting_note_input_keybinds:
		current_note += 1
		if current_note >= key_count:
			finish_key_count_keybinds()
	
