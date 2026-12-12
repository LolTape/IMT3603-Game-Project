extends Label

var coins_collected = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = str(coins_collected)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _coin_collected():
	coins_collected += 1
	text = str(coins_collected)
