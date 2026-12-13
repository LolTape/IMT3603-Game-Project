class_name PowerupComponent
extends Node

var player: Player
var state: StateComponent
var health: HealthComponent
var hitbox1: HitboxComponent

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var node := get_parent()
	while node != null and node is not Player:
		node = node.get_parent()
	player = node as Player
	if player:
		health = player.get_node("HealthComponent")
		state = player.get_node("StateComponent")
		hitbox1 = player.get_node("HitboxComponent1")
		init_power()
	else:
		printerr("No player!!!")


func init_power() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
