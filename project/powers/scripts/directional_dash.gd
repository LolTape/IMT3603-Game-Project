extends PowerupComponent


# Called when the node enters the scene tree for the first time.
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