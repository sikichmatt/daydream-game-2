extends CharacterBody2D


const SPEED = 500.0
const JUMP_VELOCITY = -1200.0

func _ready() -> void:
	$".".position = Vector2(0,0)

func _on_body_entered(body) -> void:
	if body.is_in_group("player"):
		body.set_process_input(false)
		body.set_physics_process(false)
		Engine.time_scale = 5
		body.get_node("CollisionShape2D").queue_free()
		##timer.start()
		$Timer.start()

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func _on_timer_timeout() -> void:
	pass # Replace with function body.


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		print("Player!")
		##reset player position to 0,0
		body.position = Vector2(0,0)
