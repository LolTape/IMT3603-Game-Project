extends Control

const CONTROLS_SCREEN = preload("res://ui/settings.tscn")

func _ready():
	
	# Lets you just click enter right away to start game
	$VBoxContainer/Buttons/StartButton.grab_focus() 

func _on_start_button_pressed():
	get_tree().change_scene_to_file("res://game.tscn")

func _on_settings_button_pressed() -> void:
	var controls := CONTROLS_SCREEN.instantiate()
	add_child(controls)
	controls.closed.connect(_on_controls_closed)

func _on_controls_closed() -> void:
	$%SettingsButton.grab_focus()

func _on_quit_button_pressed():
	get_tree().quit()
