extends Area2D

signal get_coin

@onready var shape = $CollisionShape2D
@export var sprite: AnimatedSprite2D

var a = 0;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_entered.connect(_on_area_entered)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_area_entered(area):
	if area is HurtboxComponent:
		get_coin.emit()
		print("a")
		shape.set_deferred("disabled", true)
		sprite.visible = false
