extends Resource
class_name Neuron


func _init() -> void:
	print("neuron created ", self)


var Inputs : Array[float]
var Value : float



func Activation(weight : Array[float], bias : float, function : activation_functions) -> float:
	if function == activation_functions.sigmoid:
		return Sigmoid(weight, bias)
	
	print("Error! Neuron.Activation: function not found")
	return 0

func Propagation() -> void:
	pass


enum activation_functions {
	sigmoid
}

func Sigmoid(weight : Array[float], bias : float) -> float:
	var dotprod : float = _SimpleDotProduct(Inputs, weight)
	return dotprod + bias

func _SimpleDotProduct(x : Array, y : Array) -> float:
	var result : float = 0
	for i in Inputs:
		result += x[i] * y[i]
	return result
