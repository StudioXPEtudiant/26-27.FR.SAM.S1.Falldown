extends Node3D


@export var target: Node3D
@export var cameraSpeed: float = 2.0
@export var followHeight: float = 1.5
@export var mouseSensitivity: float = 0.005
@export var zoom_speed: float = 0.5
@export var min_zoom: float = 2.0
@export var max_zoom: float = 10.0

var spring_arm: SpringArm3D
var yaw: float = 0.0
var pitch: float = deg_to_rad(-20.0)
var dragging_mouse: bool = false


func _ready():
	var spring_arm = get_node_or_null("SpringArm3D")

	var player_collision = target as CollisionObject3D

	if spring_arm != null and player_collision != null:
		spring_arm.add_excluded_object(player_collision.get_rid())
	top_level = true

	if target != null:
		global_position = target.global_position + Vector3.UP * followHeight

	yaw = global_rotation.y
	global_rotation = Vector3(pitch, yaw, 0)
	spring_arm = get_node_or_null("SpringArm3D") as SpringArm3D


# Gestion de la souris
func _input(event):

	if event is InputEventMouseButton:

		# Clic droit
		if event.button_index == MOUSE_BUTTON_RIGHT:

			dragging_mouse = event.pressed

			if dragging_mouse:
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			else:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

		# Zoom avant
		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_UP:

			if spring_arm != null:
				spring_arm.spring_length = clampf(
					spring_arm.spring_length - zoom_speed,
					min_zoom,
					max_zoom
				)

			get_viewport().set_input_as_handled()

		# Zoom arrière
		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:

			if spring_arm != null:
				spring_arm.spring_length = clampf(
					spring_arm.spring_length + zoom_speed,
					min_zoom,
					max_zoom
				)

			get_viewport().set_input_as_handled()

	# Rotation avec la souris
	elif event is InputEventMouseMotion and dragging_mouse:

		yaw -= event.relative.x * mouseSensitivity
		pitch += event.relative.y * mouseSensitivity

		pitch = clampf(
			pitch,
			deg_to_rad(-60),
			deg_to_rad(20)
		)


# Suivi et rotation de la caméra
func _process(delta):

	if target == null:
		return

	# Suivre le personnage
	var desired_position = target.global_position + Vector3.UP * followHeight

	global_position = global_position.lerp(
		desired_position,
		1.0 - exp(-10.0 * delta)
	)

	# Suivre le personnage
	global_position = target.global_position + Vector3.UP * followHeight

	# Garder les commandes clavier existantes
	if Input.is_action_pressed("CamRight"):
		yaw -= cameraSpeed * delta

	if Input.is_action_pressed("CamLeft"):
		yaw += cameraSpeed * delta

	if Input.is_action_pressed("CamUp"):
		pitch += cameraSpeed * delta

	if Input.is_action_pressed("CamDown"):
		pitch -= cameraSpeed * delta

	pitch = clampf(
		pitch,
		deg_to_rad(-60),
		deg_to_rad(20)
	)

	global_rotation = Vector3(pitch, yaw, 0)


func _exit_tree():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
