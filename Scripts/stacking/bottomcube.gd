extends CharacterBody3D

var updatePos : bool = false
var new_position_y : float = 1.867


func _physics_process(delta: float) -> void:
	if (updatePos):
		position.y = expDecay(position.y, new_position_y, 12, delta)
		if (position.y == new_position_y):
			updatePos = false

func go_down():
	new_position_y -= 1
	updatePos = true




func expDecay(a, b, decay, dt):
	return b+(a-b)*exp(-decay*dt)
