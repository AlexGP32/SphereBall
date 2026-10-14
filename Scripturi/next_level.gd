extends Control

func _ready():
	GameManager.load_progress()

func _on_UrmatorulNivel_pressed():
	GameManager.go_to_next_level()

func _on_iesi_pressed():
	get_tree().quit()
