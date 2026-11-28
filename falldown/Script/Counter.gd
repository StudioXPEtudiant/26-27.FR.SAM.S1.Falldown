extends Node

class_name HP_Counter

@export var value : int = 5

@export var minValue : int = 0

func Decrement() :
	value = value -1
	on_value_change.emit(value)
	pass 
	if value <= minValue:
		value = minValue
		on_min.emit()
	pass

signal on_min()

signal on_value_change(valueEmitted)

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
