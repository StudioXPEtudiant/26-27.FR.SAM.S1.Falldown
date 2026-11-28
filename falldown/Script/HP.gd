extends Node

@export var value :int
@export var minValue :int
signal on_min() 

func Decrement():
	on_min.emit()
	value-=1
	if value <= minValue :
		value=minValue
		pass


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
