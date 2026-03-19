extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5

enum states {
	wait=0,
	fall=1,
	joined=2,
	ded=3
}

@export var raycasters : Array[RayCast3D]

var currState = 0
var offsetFromBelow : Vector3 = Vector3(0.0, 0.0, 0.0)
var theBlockBelow : Node3D


func _ready():
	currState = 0


func _physics_process(delta: float) -> void:
	if (currState == states.fall):
		# Add the gravity.
		var blockatop = on_floor()
		if blockatop != null:
			theBlockBelow = blockatop
			offsetFromBelow = global_position - blockatop.global_position
			offsetFromBelow.y = 1
			currState = states.joined
			
			theBlockBelow.go_down()
			get_parent().new_midcube()
		elif not is_on_floor():
			velocity += get_gravity() * delta
		else:
			get_parent().die()
			currState = states.ded
	elif (currState == states.joined):
		position = theBlockBelow.global_position + offsetFromBelow
		velocity = Vector3.ZERO
	move_and_slide()



func _input(event: InputEvent) -> void:
	if (currState == states.wait):
		if (event.is_action_pressed("interact")):
			currState = states.fall



func on_floor():
	for raycast in raycasters:
		if (raycast.is_colliding()):
			return raycast.get_collider()
	return null

func go_down():
	theBlockBelow.go_down()
