extends Node3D


@export var shaderList : Array[Material]
var children : Array[Node]
var currIndx = 0



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	children = $MeshInstances.find_children("", "MeshInstance3D")



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for i in range(children.size()):
		if (currIndx+i >= shaderList.size()):
			#get_tree().change_scene_to_file(GlobalVariables.nextLevel)
			return
		children[i].set_surface_override_material(0, shaderList[currIndx+i])
	currIndx += children.size()
