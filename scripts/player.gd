extends CharacterBody2D


@onready var sprite = $AnimatedSprite2D

const SPEED = 150.0
const SPRINT_SPEED = 250.0
const JUMP_VELOCITY = -250.0
const TERM_VELOCITY = 300
const MAX_JUMP = 20
var IS_JUMP = false
var JUMP = 0

func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		if velocity.y < TERM_VELOCITY:
			velocity += get_gravity() * delta
		sprite.animation = "jump"

	if is_on_floor():
		JUMP = 0
		IS_JUMP = false

	# Handle jump.
	
	if Input.is_action_just_pressed("up"):
		IS_JUMP = true
	
	if Input.is_action_pressed("up") and JUMP < MAX_JUMP and IS_JUMP == false:
		JUMP += 1
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("left", "right")
	var sprint = Input.is_action_pressed("sprint")
	if direction:
		if sprint == true:
			velocity.x = direction * SPRINT_SPEED
			if is_on_floor():
				sprite.animation = "run"
		else:
			velocity.x = direction * SPEED
			if is_on_floor():
				sprite.animation = "walk"
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if is_on_floor() and !direction:
		sprite.animation = "idle"
		
	if velocity.x < 0:
		sprite.flip_h = true
	elif velocity.x > 0:
		sprite.flip_h = false

	move_and_slide()
