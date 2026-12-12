extends Area2D
# Hint zone for tutorial guide to show up
@export_multiline var hint_text: String 
@export var actions: Array[String] = []
@export var hide_used: bool = true

@export var min_show_time: float = 2.5
@onready var label: Label = $Label

var player_inside: bool = false
var time_shown: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# List of keys for every action
	var keys := {}
	for action in actions:
		keys[action] = keys_for(action)
	
	label.text = hint_text.format(keys)
	label.visible = false
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_inside or not hide_used:
		return
	
	time_shown += delta
	if time_shown < min_show_time:
		return
	
	for action in actions:
		if Input.is_action_just_pressed(action):
			queue_free()
			return
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_inside = true
		label.visible = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_inside = false
		label.visible = false

# Look up keys that are bound
func keys_for(action: String) -> String:
	var names: Array[String] = []
	for event in InputMap.action_get_events(action):
		var key_event := event as InputEventKey
		if key_event == null:
			continue
		var code: Key = key_event.physical_keycode
		if code == KEY_NONE:
			code = key_event.keycode
		names.append(OS.get_keycode_string(code))
	return " / ".join(names)
