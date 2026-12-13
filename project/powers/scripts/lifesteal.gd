extends PowerupComponent

var has_healed: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
	Signals.on_hit.connect(_on_attack_1_hit)
	Signals.hit_exit.connect(_on_attack_1_exit)
	

func _exit_tree() -> void:
	if Signals.on_hit.is_connected(_on_attack_1_hit):
		Signals.on_hit.disconnect(_on_attack_1_hit)
	if Signals.hit_exit.is_connected(_on_attack_1_exit):
		Signals.hit_exit.disconnect(_on_attack_1_exit)

func _on_attack_1_hit() -> void:
	if not has_healed:
		print("Healing player for 2.5 health!")
		health.current_health += 2.5
		health.health_changed.emit(health.current_health)
		has_healed = true

func _on_attack_1_exit() -> void:
	has_healed = false