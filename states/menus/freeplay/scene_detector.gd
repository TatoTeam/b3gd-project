extends ItemList

@export var root_folder = "res://songs/"

func _ready() -> void:
	ResourceLoader.list_directory(root_folder)
	var scene_paths = all_scenes_in_directory(root_folder)
	print(scene_paths)
	add_item(scene_paths[0])

func all_scenes_in_directory(directory: String) -> Array[String]:
	var items: Array[String] = []
	for list_item in ResourceLoader.list_directory(directory):
		if list_item.ends_with("/"):
			items.append_array(all_scenes_in_directory(directory + list_item))
		if list_item.ends_with(".tscn") or list_item.ends_with(".scn"):
			items.append(directory + list_item)
	return items

func option_pressed(index: int) -> void:
	get_tree().change_scene_to_file(get_item_text(index))
