extends Node2D

@export var attack_damage: float = 10.0

var facingDirection = Vector2.UP

@onready var hitbox: HitboxComponent = $HitboxComponent

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hitbox.attack_damage = attack_damage

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
