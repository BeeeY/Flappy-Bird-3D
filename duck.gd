extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4


func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY
		$CPUParticles3D.emitting = true

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.z = direction * SPEED
	else:
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
	
	var turn = Input.get_axis("left", "right")
	var target_yaw = -turn * deg_to_rad(70)
	$DuckPivot.rotation.y = lerp_angle($DuckPivot.rotation.y, target_yaw, 8.0 * delta)
	$CollisionShape3D.rotation.y = lerp_angle($CollisionShape3D.rotation.y, target_yaw, 8.0 * delta)

	
func spawn(pos):
	position = pos
