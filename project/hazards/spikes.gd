extends Node2D
## Spikes. Damages the player on touch, and again every `tick_time` seconds
## while the player keeps standing in them. Pushes the player away from the spike.
## Place the spike's origin on the surface it sits on (floor or ceiling).

@export var damage: float = 10.0
@export var tick_time: float = 0.5

@onready var hitbox: HitboxComponent = $HitboxComponent

var _cooldown: float = 0.0

# HurtboxComponent reads `facingDirection` from the attacker's parent to decide
# the knockback direction, so spikes need one too: push away from the spike's centre.
var facingDirection: float:
	get:
		var player := get_tree().get_first_node_in_group("player") as Node2D
		if player == null:
			return 0.0
		return 1.0 if player.global_position.x >= global_position.x else -1.0


func _ready() -> void:
	hitbox.attack_damage = damage
	# The HitboxComponent already deals damage on first contact; start the cooldown then.
	hitbox.area_entered.connect(func(_a): _cooldown = tick_time)


func _physics_process(delta: float) -> void:
	_cooldown -= delta
	if _cooldown > 0.0:
		return
	for area in hitbox.get_overlapping_areas():
		if area is HurtboxComponent:
			area.take_hit(damage, hitbox)
			_cooldown = tick_time
			return
