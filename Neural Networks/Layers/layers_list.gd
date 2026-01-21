extends Resource
class_name Layers_List

func _init() -> void:
	pass



@export var Input_Layer : Dictionary[String, float] = {
	"value1": 1
}
@export var Hidden_Layers : Dictionary[int, Layer]
@export var Output_Layer : Layer_Output
