@tool
extends Node2D



func _get_property_list() -> Array:
	var properties : Array = []
	
	properties.append({
		"name": "label",
		"type": TYPE_STRING,
		"usage": PROPERTY_USAGE_DEFAULT | PROPERTY_USAGE_SCRIPT_VARIABLE,
	})
	
	return properties
