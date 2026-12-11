extends PowerupComponent

func _ready() -> void:
	super._ready()
	player.directional_dash = self

func get_dash_direction() -> Vector2:
	return Input.get_vector(
		"left",
		"right",
		"up",
        "down"
	).normalized()