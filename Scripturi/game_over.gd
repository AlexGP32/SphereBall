extends Control

func _ready():
	$VBoxContainer/Button.pressed.connect(_on_restart)

func _on_restart():
	GameManager.restart_current_level()
