extends Node2D

enum SCENES{MAIN_MENU}

var orchestration_node
var text_strings

func _ready() -> void:
	orchestration_node = self
	change_scene(game.SCENES.MAIN_MENU)

func change_scene(scene_type):
	match scene_type:
		SCENES.MAIN_MENU:
			load_scene(game.MAIN_MENU_PATH, false, false)
		_: 
			print("uh oh in change_scene")
			print("scene_type ", scene_type)

func load_scene(path, show_home, show_gallery):
	if %scene_container.get_child_count() > 0:
		for child in %scene_container.get_children():
			child.queue_free()
	var scene_obj = load(path)
	var new_scene = scene_obj.instantiate()
	new_scene.global_position = self.global_position
	%scene_container.add_child(new_scene)
