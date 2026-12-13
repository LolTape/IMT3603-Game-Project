class_name Player
extends CharacterBody2D

@export var max_health: float = 100.0


# Gets health and is needed for death behaviour.
@onready var health: HealthComponent = $HealthComponent

# Gets state 
@onready var state: StateComponent = $StateComponent

# Gets the deathsound that will be called later
@onready var death_sound: AudioStreamPlayer2D = $DeathSound

# Movement variables
@export var speed : float
@export var time_to_top_speed : float

@export var dash_speed : float
@export var dash_cooldown : float
@export var dash_i_time : float

@export var jump_height : float
@export var jump_time_to_peak : float
@export var jump_time_to_descent : float

@export var knockback_strength : float

@onready var jump_velocity : float = ((2.0 * jump_height) / jump_time_to_peak) * -1.0
@onready var jump_gravity : float = ((2.0 * jump_height) / pow(jump_time_to_peak, 2.0)) * 1.0
@onready var fall_gravity : float = ((-2.0 * jump_height) / (jump_time_to_descent * jump_time_to_descent)) * -1.0

@onready var hitbox1: HitboxComponent = $HitboxComponent1
@onready var hitbox2: HitboxComponent = $HitboxComponent2
@onready var attack_sound1: AudioStreamPlayer2D = $AttackSound1
@onready var attack_sound2: AudioStreamPlayer2D = $AttackSound2

@export var lunge_speed: float = 800.0
@export var lunge_duration: float = 0.25
var facingDirection: int = 1


@export var sprite : AnimatedSprite2D

@export var coyote_time = 0.1
var coyote_timer = 0.0


@onready var powers: Node = $PowerupComponent/Powers
@export var test_powerup: PowerUp

func equip(powerup: PowerUp) -> void:
	var instance := powerup.powerupScene.instantiate()
	powers.add_child(instance)

func _test_powerup() -> void:
	print("Equipping test powerup: ", test_powerup.name)
	equip(test_powerup)

var dash_cd = 0
## input horizontal direction
var input_h_dir : float 

## Called when the node enters the scene tree for the first time.
## Connects the health component's death signal to the player's death behaviour.
func _ready() -> void:
	health.max_health = max_health
	health.current_health = max_health
	health.state = state
	health.died.connect(_on_died)
	hitbox1.monitoring = false
	hitbox1.emit_on_hit = true #tracks if attack1 actually hits a hurtbox, if so, emit_on_hit signal is emitted
	hitbox2.monitoring = false
	$HurtboxComponent.apply_knockback.connect(_knockback)




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Attack 1"):
		attack1()
	if Input.is_action_just_pressed("Attack 2"):
		attack2()
	dash_cd = max(dash_cd - delta, 0.0)
	if input_h_dir != 0:
		var new_direction = int(sign(input_h_dir))

		if new_direction != facingDirection:
			facingDirection = new_direction
			sprite.flip_h = facingDirection == -1
			update_hitbox_direction()
	if test_powerup:
		_test_powerup()


func update_hitbox_direction() -> void:
	var direction = facingDirection

	hitbox1.scale.x = abs(hitbox1.scale.x) * direction
	hitbox2.scale.x = abs(hitbox2.scale.x) * direction

func jump():
	if coyote_timer > 0.0:
		velocity.y += jump_velocity

var dash_direction: Callable = func(): return Vector2(input_h_dir, 0)

func dash(dash_dir: Vector2) -> void: 
	if !state.can_dash() || dash_cd: # if still on cooldown, don't dash
		return

	dash_cd = dash_cooldown
	velocity += dash_dir * dash_speed
	Signals.on_dash.emit()
	
	
func gravity() -> float:
	var base_gravity = jump_gravity if velocity.y < 0.0 else fall_gravity

	if !Input.is_action_pressed("jump"):
		return 2 * base_gravity

	return base_gravity

var is_attacking: bool = false

func attack1() -> void:
	if is_attacking:
		return

	is_attacking = true
	attack_sound1.play()
	hitbox1.monitoring = true

	await get_tree().create_timer(0.2).timeout

	hitbox1.monitoring = false
	is_attacking = false


func attack2() -> void:
	if is_attacking:
		return

	is_attacking = true
	attack_sound2.play()
	hitbox2.monitoring = true

	var direction = 1.0

	if sprite.flip_h:
		direction = -1.0

	velocity.x = direction * lunge_speed

	await get_tree().create_timer(lunge_duration).timeout

	hitbox2.monitoring = false
	is_attacking = false


func get_coyote_time(delta: float) -> void:
	if is_on_floor():
		coyote_timer = coyote_time
	else:
		coyote_timer -= delta

func _physics_process(delta: float):
	input_h_dir = Input.get_axis("left", "right")

	get_coyote_time(delta)

	if Input.is_action_just_pressed("jump"):
		jump()

	if Input.is_action_just_pressed("dash"):
		dash(dash_direction.call())

	var target_velocity = input_h_dir * speed
	var acceleration = (speed * delta) / time_to_top_speed 
	velocity.x = move_toward(velocity.x, target_velocity, acceleration)

	velocity.y += gravity() * delta
	move_and_slide()
	
	update_animation()
	
# Animation for the player
func update_animation():
	if not is_on_floor():
		if sprite.animation != "jumpWithBasicSword":
			sprite.animation = "jumpWithBasicSword"
		sprite.pause()
		
		# pause sprite so jump animation is correct by time in air
		if velocity.y < -150:
			sprite.frame = 2
		elif velocity.y < -40:
			sprite.frame = 3
		elif velocity.y < 40:
			sprite.frame = 4
		else:
			sprite.frame = 5
	elif is_attacking:
		sprite.play("basicAttack")
	elif velocity.x != 0:
		sprite.play("walkingWithBasicSword")
	else:
		sprite.play("idleWithBasicSword")
	
## Stops the player's physics processing and removes the player
## from the scene when their health reaches zero.
func _on_died() -> void:
	state.set_state(StateComponent.State.DEAD, INT64_MAX) # dead for a LOOONNNGG time (about 500 million years)
	set_physics_process(false)
	hide()
	# Adding a timer so health bar has time to reach 0 before game over screen is shown
	await get_tree().create_timer(0.3).timeout
	get_tree().call_group("game_over", "show_game_over" )

func _knockback(strength: float, direction: Vector2) -> void:
	velocity += strength * knockback_strength * direction.normalized()
