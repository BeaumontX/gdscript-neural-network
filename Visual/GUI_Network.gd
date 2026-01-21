@tool
extends Control
class_name GUI_Network

var Layers : Dictionary[int,GUI_Layer] :
	set(amount):
		Layers = amount
		if !is_node_ready():
			Layers
			return


func _get_property_list() -> Array:
	var properties : Array = []
	properties.append({
		"name": "Layers",
		"type": TYPE_DICTIONARY,
		"usage": PROPERTY_USAGE_DEFAULT,
		"hint": PROPERTY_HINT_DICTIONARY_TYPE,
		"hint_string": "int;GUI_Layer"
	})
	
	
	return properties
