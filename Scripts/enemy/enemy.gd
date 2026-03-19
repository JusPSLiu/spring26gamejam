extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5


@export var playery : CharacterBody3D



func _physics_process(delta: float) -> void:
	look_at(Vector3(playery.position.x, 0, playery.position.z))
	var vector : Vector3 = playery.global_position - global_position
	vector.y = global_position.y
	if (global_position.distance_to(playery.global_position) > 3):
		velocity = expDecay(velocity, vector, 12, delta)
	elif (global_position.distance_to(playery.global_position) < 2):
		velocity = expDecay(velocity, vector*-1, 12, delta)
	else:
		velocity.x = expDecay(velocity.x, 0, 12, delta)
		velocity.z = expDecay(velocity.z, 0, 12, delta)
	move_and_slide()

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta * 9

func expDecay(a, b, decay, dt):
	return b+(a-b)*exp(-decay*dt)
