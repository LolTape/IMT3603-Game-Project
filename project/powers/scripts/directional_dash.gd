extends PowerupComponent


func init_power() -> void:
		player.dash_direction = self.get_dash_direction

func get_dash_direction() -> Vector2:
	return Input.get_vector(
		"left",
		"right",
		"up",
        "down"
	).normalized()
