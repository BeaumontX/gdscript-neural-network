extends Resource
class_name Layer

func _init() -> void:
	print("Layer created ", self, " ", get_script().get_global_name())


const Default_Neurons_Amount : Dictionary[Lists.layer_types, int] = {
	Lists.layer_types.output: 2,
	Lists.layer_types.hidden: 2,
}

var Neurons : Dictionary[int, Neuron]
var Values : Dictionary[int, float]

@export_range(1, 524288) var Neurons_Amount : int = 1 :
	set(value):
		Neurons_Amount = value
		for i in range(Neurons_Amount):
			Neurons[i] = Neuron.new()
