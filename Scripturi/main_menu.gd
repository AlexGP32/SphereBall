extends Control

func _ready():
	GameManager.load_progress()

func _on_joaca_pressed():
	GameManager.start_new_game()

func _on_iesi_pressed():
	get_tree().quit()
