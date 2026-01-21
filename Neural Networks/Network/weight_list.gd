extends Resource
class_name Weight_List


## [b]List of weights[/b][br]
## [br]

# Docs helpers
## [b][/b][br]
## [br]
# "⠀" space that is seen by docs



# Initialization
#------------------------------------------------------------------------------#
func _init() -> void:
	pass



## [b]Multiplies input by itself[/b][br]
## Location determined by connection of 2 neurons, therefore Vector4i:[br]
## 1. input Layer ID[br]
## 2. input Neuron ID[br]
## 3. output Layer ID[br]
## 4. output Neuron ID[br]
@export var List : Dictionary[Vector4i, float]

func _Get_Connection(V1 : Vector2i, V2 : Vector2i) -> Vector4i:
	return Vector4i(V1.x, V1.y, V2.x, V2.y)


func Set_Weight(neuron_input : Vector2i, neuron_output : Vector2i, value : float) -> void:
	var cord : Vector4i = _Get_Connection(neuron_input, neuron_output)
	List[cord] = value

func Get_Weight(neuron_input : Vector2i, neuron_output : Vector2i) -> float:
	var cord : Vector4i = _Get_Connection(neuron_input, neuron_output)
	return List[cord]

func Update_Weight(neuron_input : Vector2i, neuron_output : Vector2i, value : float) -> void:
	var cord : Vector4i = _Get_Connection(neuron_input, neuron_output)
	List[cord] += value
