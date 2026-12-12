extends Area2D
# Hint zone for tutorial guide to show up
@export_multiline var hint_text: String 
@export var actions: Array[String] = []

@onready var label: Label = $Label
@onready var shape: CollisionShape2D = $CollisionShape2D

var player_inside: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# List of keys for every action
	var keys := {}
	for action in actions:
		keys[action] = keys_for(action)
	
	label.text = hint_text.format(keys)
	fit_label_to_box()
	label.visible = false
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		label.visible = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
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

func fit_label_to_box() -> void:
	var rect := shape.shape as RectangleShape2D
	if rect == null:
		return
	
	var box_size: Vector2 = rect.size
	var top_left: Vector2 = shape.position - box_size / 2
	
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.position = top_left
	label.size = box_size
