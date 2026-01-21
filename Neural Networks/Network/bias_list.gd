extends Resource
class_name Bias_List


## [b]List of biases[/b][br]
## [br]

# Docs helpers
## [b][/b][br]
## [br]
# "⠀" space that is seen by docs



# Initialization
#------------------------------------------------------------------------------#

## [b]Value that moves graph up and down[/b][br]
## Just added to the output of the neuron at the end[br]
## Location determined by neuron coordinates, therefore Vector2i:[br]
## 1. Layer ID[br]
## 2. Neuron ID[br]
@export var List : Dictionary[Vector2i, float]





func _Set_Bias(neuron : Vector2i, value : float) -> void:
	List[neuron] = value

func _Get_Bias(neuron : Vector2i) -> float:
	return List[neuron]

func _Update_Bias(neuron : Vector2i, value : float) -> void:
	List[neuron] += value
