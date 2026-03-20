@tool
extends Node



@export_tool_button("GrabNewShaders") var shadergrab = get_new_shaders


func get_new_shaders():
	var material_addrs = dir_contents("res://Art/Models/materials/")
	print(material_addrs)
	
	var materials = []
	for addr in material_addrs:
		materials.append(load(addr))
	
	print(materials)
	get_parent().shaderList = materials



# function taken from godot docs DirAccess page
func dir_contents(path):
	var filesfound = []
	var dir = DirAccess.open(path)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if dir.current_is_dir():
				print("Found directory: " + file_name)
			else:
				print("Found file: " + file_name)
				filesfound.append(path+file_name)
			file_name = dir.get_next()
	else:
		print("An error occurred when trying to access the path.")
	return filesfound
