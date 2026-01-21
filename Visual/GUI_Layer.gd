@tool
extends Control
class_name GUI_Layer


var container : VBoxContainer

#var State : int = States.On :
	#set(value):
		#State = value
		#if texture != null:
			#texture.texture = Spritelist[value]
#
#enum States {
	#Off,
	#On,
	#Done,
	#Error
#}

var NeuronsAmount : int = 0 :
	set(amount):
		NeuronsAmount = amount
		if !is_node_ready():
			NeuronsAmount = 1
			return
		
		_Set_Neuron_Count()

func _get_property_list() -> Array:
	var properties : Array = []
	properties.append({
		"name": "NeuronsAmount",
		"type": TYPE_FLOAT,
		"usage": PROPERTY_USAGE_DEFAULT,
		"hint": PROPERTY_HINT_RANGE,
		"hint_string": "1,128,1,or_greater"
	})
	
	
	return properties

func _set(property, value):
	if property == "NeuronsAmount":
		NeuronsAmount = value
		return true # Return true to indicate the property was handled
	return false

# Required: Tells Godot what value to show in the slider
func _get(property):
	if property == "NeuronsAmount":
		return NeuronsAmount
	return null


func _ready() -> void:
	container = find_child("VBoxContainer")
	var neuron : GUI_Neuron = container.get_child(0)
	print(neuron.scale, " ", neuron.size)
	container.add_theme_constant_override("separation", neuron.size.x / 2)
	print(container.get_theme_constant("separation"))

func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		pass

func Add_Neuron() -> void:
	var neuron : GUI_Neuron = GUI_Neuron.new()
	container.add_child(neuron)
	neuron.Set_On()

func Remove_Neuron() -> void:
	container.get_child(-1).queue_free()

func _Set_Neuron_Count() -> void:
	var old_amount : int = container.get_child_count()
	var diff : int = NeuronsAmount - old_amount
	assert(diff != 0, "GUI_Layer.Set_Neuron_Count: Число нейронов не изменилось")
	if diff > 0:
		for i in range(NeuronsAmount - old_amount):
			Add_Neuron()
	if diff < 0:
		for i in range(NeuronsAmount, old_amount):
			container.get_child(i).queue_free()

func Change_Neuron_Amount(amount : int) -> void:
	NeuronsAmount = amount
