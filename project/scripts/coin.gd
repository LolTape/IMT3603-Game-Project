class_name Coin
extends Node2D

signal coin_collected

@onready var a = $Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	a.get_coin.connect(coin_collected.emit)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

