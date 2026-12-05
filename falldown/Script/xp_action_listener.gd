extends Node

@export var action_name :String

signal action_pressed()
signal action_released()
signal action_just_pressed()
signal action_just_released()

func _ready():
	if action_name=="":
		push_error("Action listener - action_name not assigned !")

func _process(_delta):
	if Input.is_action_pressed(action_name):
		action_pressed.emit()
	else:
		action_released.emit()
	if Input.is_action_just_pressed(action_name):
		action_just_pressed.emit()
	if Input.is_action_just_released(action_name):
		action_just_released.emit()
	
