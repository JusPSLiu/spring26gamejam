extends Node3D

var cube = preload("res://Scenes/Stacking/midcube.tscn")
var dead = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func new_midcube():
	var cubey = cube.instantiate()
	add_child(cubey)

func die():
	$CanvasLayer.show()
	dead = true

func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("Jump")):
		if (dead):
			dead = false
			new_midcube()
			
