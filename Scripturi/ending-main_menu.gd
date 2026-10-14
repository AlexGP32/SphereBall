extends Control

func _ready():
	$VBoxContainer/HBoxContainer/Button.pressed.connect(_on_meniu_principal)

func _on_meniu_principal():
	GameManager.go_to_main_menu()
