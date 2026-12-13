extends Control

signal closed

@onready var key_list: VBoxContainer = %KeyList
@onready var back_button: Button = $VBoxContainer/Buttons/BackButton

const HIDDEN_ACTIONS := ["debug_pause"]

func _ready():
	build_key_list()
	back_button.grab_focus()

func _on_back_button_pressed() -> void:
	close()

func close() -> void:
	closed.emit()
	queue_free()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause") or event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		close()

func build_key_list() -> void:
	for action in InputMap.get_actions():
		# Skip godot built in stuff
		if String(action).begins_with("ui_") or action in HIDDEN_ACTIONS:
			continue
		
		var row := HBoxContainer.new()
		
		var name_label := Label.new()
		name_label.text = String(action).capitalize()
		name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		
		var keys_label := Label.new()
		keys_label.text = keys_for(action)
		
		for lab in [name_label, keys_label]:
			lab.add_theme_font_size_override("font_size", 10)
		
		row.add_child(name_label)
		row.add_child(keys_label)
		key_list.add_child(row)

func keys_for(action: StringName) -> String:
	var names: Array[String] = []
	for event in InputMap.action_get_events(action):
		var key_event := event as InputEventKey
		if key_event != null:
			var code: Key = key_event.physical_keycode
			if code == KEY_NONE:
				code = key_event.keycode
			names.append(OS.get_keycode_string(code))
			continue
		
		# Mouse buttons
		var mouse_event := event as InputEventMouseButton
		if mouse_event != null:
			match mouse_event.button_index:
				MOUSE_BUTTON_LEFT:
					names.append("Left Click")
				MOUSE_BUTTON_RIGHT:
					names.append("Right Click")
				MOUSE_BUTTON_MIDDLE:
					names.append("Middle Click")
	return " / ".join(names)
