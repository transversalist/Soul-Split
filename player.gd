extends CharacterBody2D


const SPEED = 600.0
const JUMP_VELOCITY = -1000.0
const FALL_MULTIPLIER = 0.5
const WALL_SLIDE_SPEED = 200
const WALL_JUMP_X_VEL = 1500
const ACCELERATION = SPEED * 15


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("split"):
		print("i split")

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("left", "right")
	# Add the gravity.
	if is_on_wall_only() and direction != 0 and velocity.y > 0:
		velocity.y = WALL_SLIDE_SPEED
	elif not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump
	if Input.is_action_just_pressed("jump"):
		if is_on_floor():
			velocity.y = JUMP_VELOCITY
		elif is_on_wall_only():
			velocity.y = JUMP_VELOCITY
			velocity.x = get_wall_normal().x * WALL_JUMP_X_VEL
	
	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity.y *= FALL_MULTIPLIER
	
			
		
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.

	
	if direction:
		velocity.x = move_toward(velocity.x,direction * SPEED,ACCELERATION*delta)
	else:
		velocity.x = move_toward(velocity.x, 0, ACCELERATION*delta)
		

		
		

	move_and_slide()
