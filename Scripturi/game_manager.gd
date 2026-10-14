extends Node

var current_level: int = 1

func save_progress():
	var config = ConfigFile.new()
	config.set_value("progress", "current_level", current_level)
	config.save("user://save.cfg")

func load_progress():
	var config = ConfigFile.new()
	if config.load("user://save.cfg") == OK:
		current_level = config.get_value("progress", "current_level", 1)

func continue_game():
	var scene_path = "res://Scene/Lvl" + str(current_level) + ".tscn"
	get_tree().change_scene_to_file(scene_path)

func go_to_next_level():
	current_level += 1
	save_progress()
	var next_scene = "res://Scene/Lvl" + str(current_level) + ".tscn"
	get_tree().change_scene_to_file(next_scene)

func restart_current_level():
	var current_scene = "res://Scene/Lvl" + str(current_level) + ".tscn"
	get_tree().change_scene_to_file(current_scene)

func show_next_level_screen():
	get_tree().change_scene_to_file("res://Scene/Next_level.tscn")
	
func show_ending_screen():
	get_tree().change_scene_to_file("res://Scene/Ending.tscn")

func go_to_main_menu():
	get_tree().change_scene_to_file("res://Scene/main_menu.tscn")
	
func show_game_over_screen():
	get_tree().change_scene_to_file("res://Scene/game_over.tscn")

func start_new_game():
	current_level = 1
	save_progress() 
	get_tree().change_scene_to_file("res://Scene/Lvl1.tscn")
	
func _input(event):
	#Quit the game completely if the Backspace key is pressed
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_BACKSPACE:
			get_tree().quit()
