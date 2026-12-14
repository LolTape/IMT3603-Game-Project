extends CharacterBody2D

@export var speed: float = 40.0
@export var max_health: float = 100.0

# Vision settings
@export var fovDegrees: float = 90.0
@export var visionLength: float = 250.0
@export var AttackRange: float = 50.0
@export var AttackTimer: float = 10.0
@export var JumpHeigth: float = 15.0
@export var aggroMultiplier: float = 1.5
@export var recoverFlightDuration: float = 2.5
@export var turnSpeed: float = 2.0
@export var wobbleStrength: float = 0.15
@export var wobbleSpeed: float = 4.0



@onready var aggro_range: Area2D = $Aggro_Range



# Gets health and is needed for death behaviour.
@onready var health: HealthComponent = $HealthComponent
@onready var state: StateComponent = $StateComponent
@onready var hitBox: HitboxComponent = $HitboxComponent

# Gets vision 
@onready var vision: Node2D = $VisionComponent


# Gets the deathsound that will be called later
@onready var death_sound: AudioStreamPlayer2D = $DeathSound

@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var patrolTimer: Timer = $PatrolTimer


# movement directions
var left = -1
var right = 1

var player: CharacterBody2D
var facingDirection = right
var aggroed = false
var attacking = false
var flightRecovery = false
var recoveryTimer: float = 0.0
var flight_direction: Vector2 = Vector2(facingDirection, 0)
var wobbleTime: float = 0.0



# Returns the direction of where the player is from the entity
func _enemyDirection() -> int:
	if (global_position.x - player.global_position.x > 0):
		return left
	else:
		return right




func _swapDirection() -> void:
	if facingDirection == left:
		facingDirection = right
		animation.flip_h = false

		
		
	else:
		facingDirection = left
		animation.flip_h = true

func _on_patrol_timer_timeout() -> void:
	if not aggroed and not flightRecovery:
		_swapDirection()

func _update_animation() -> void:
	if attacking:
		return
	
	if aggroed and global_position.distance_to(player.global_position) <= AttackRange:
		attacking = true
		animation.play("BirdAttack")
	else:
		animation.play("BirdFlying")

func _on_animation_finished() -> void:
	if animation.animation == "BirdAttack":
		attacking = false

func _ready() -> void:
	health.died.connect(_on_died)
	$PatrolTimer.start()
	player = get_tree().get_first_node_in_group("player")
	health.max_health = max_health
	health.current_health = max_health
	vision.fov_degrees = fovDegrees
	vision.vision_length = visionLength
	velocity.x = speed
	animation.animation_finished.connect(_on_animation_finished)
	animation.play("BirdFlying")

func _physics_process(delta: float) -> void:
	if player == null:
		return
	wobbleTime += delta # the math and code for the wobble effect is from ai
	var wobble = sin(wobbleTime * wobbleSpeed) * wobbleStrength # the math and code for the wobble effect is from ai

	if (vision.in_vision(player, facingDirection) and not aggroed):
		aggroed = true
		flight_direction = Vector2(facingDirection, 0)

	if is_on_floor() and not flightRecovery:
		flightRecovery = true
		recoveryTimer = recoverFlightDuration

	if flightRecovery == true:
		recoveryTimer -= delta
		velocity.y = -speed
		velocity.x = 0
		if (recoveryTimer <= 0):
			flightRecovery = false


	elif aggroed and not flightRecovery:
		if  not aggro_range.get_overlapping_bodies().has(player):
			aggroed = false
			patrolTimer.start()
		else:

			var eD = _enemyDirection()
			var targetDirection = global_position.direction_to(player.global_position)


			targetDirection = targetDirection.rotated(wobble)

			flight_direction = flight_direction.slerp(targetDirection, turnSpeed * delta).normalized()
			velocity = flight_direction * speed * aggroMultiplier

			if facingDirection != eD:
				_swapDirection()



	else:
		var patrolDirection = Vector2(facingDirection, 0)

		patrolDirection = patrolDirection.rotated(wobble)
		velocity = patrolDirection * speed


		if is_on_wall():
			_swapDirection()
			patrolDirection = Vector2(facingDirection, 0)
			patrolDirection = patrolDirection.rotated(wobble)
			velocity = patrolDirection * speed

	_update_animation()
	move_and_slide()
	

## Stops the entity physics processing and removes the player
## from the scene when their health reaches zero.
func _on_died() -> void:
	state.set_state(StateComponent.State.DEAD, INT64_MAX)
	set_physics_process(false)
	hitBox.monitoring = false
	hide()
	animation.stop()
	death_sound.play()
	await death_sound.finished
	queue_free()
