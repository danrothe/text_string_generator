extends Node

#var highest_unlocked_level:int = 0

#enum difficulty_levels{FIRE_AND_FORGET, EXTRA_EASY, EASY, DEFAULT, HARD, EXTRA_HARD}
#enum replay_modes{VIEW, REPLAY}
enum SCENES{MAIN_MENU}
#var replay_mode = replay_modes.VIEW
var permutations = []
var text_strings

var levels:Array
const MAIN_MENU_PATH: String = "res://scenes/main_menu.tscn"
#const text_string_generator = preload("res://scenes/text_string_generator.gd")

#func _ready() -> void:
	
#func generate_text_strings():
	#var tsg = text_string_generator.new()
	#return tsg.generate_text_string()
	
