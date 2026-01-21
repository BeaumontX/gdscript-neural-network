@tool
extends Control
class_name GUI_Neuron


var texture : TextureRect = TextureRect.new()

var State : int = States.Off :
	set(value):
		State = value
		if texture != null:
			texture.texture = Spritelist[value]

enum States {
	Off,
	On,
	Done,
	Error
}

func _get_property_list() -> Array:
	var properties : Array = []
	properties.append({
		"name": "State",
		"type": TYPE_INT,
		"usage": PROPERTY_USAGE_DEFAULT,
		"hint": PROPERTY_HINT_ENUM,
		"hint_string": ",".join(States.keys())
	})
	
	
	return properties


func _ready() -> void:
	_Setup_Self()
	_Setup_Texture()


func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		rotation += deg_to_rad(90) * delta
		if rotation_degrees > 360:
			rotation -= deg_to_rad(360)


var Spritelist : Dictionary[States, Texture2D] = {
	States.Off: preload("res://Visual/Neuron_Off.png"),
	States.On: preload("res://Visual/Neuron_On.png"),
	States.Done: preload("res://Visual/Neuron_Done.png"),
	States.Error: preload("res://Visual/Neuron_Error.png"),
}




func Set_On() -> void:
	State = States.On

func Set_Off() -> void:
	State = States.Off


func _Setup_Self() -> void:
	custom_minimum_size = Vector2(8,8)
	set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	texture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	texture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	texture.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

func _Setup_Texture() -> void:
	add_child(texture)
	texture.texture = Spritelist[State]
	pivot_offset = size / 2
