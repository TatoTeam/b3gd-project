extends ItemList

@export_dir var root_folder = "res://songs/"

func _ready() -> void:
	for scene_path in all_scenes_in_directory(root_folder):
		add_item(scene_path)
	
	SceneQueue.scene_on_queue_over = "res://states/menus/freeplay/freeplay.tscn"

func all_scenes_in_directory(directory: String) -> Array[String]:
	var items: Array[String] = []
	for list_item in ResourceLoader.list_directory(directory):
		if list_item.ends_with("/"):
			items.append_array(all_scenes_in_directory(directory + list_item))
		if list_item.ends_with(".tscn") or list_item.ends_with(".scn"):
			items.append(directory + list_item)
	
	return items

func option_pressed(index: int) -> void:
	SceneQueue.start_scene_queue([get_item_text(index)])
