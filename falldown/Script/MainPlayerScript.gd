extends CharacterBody3D

class_name MainPlayerScript

@onready var camera: Camera3D = get_node_or_null("CameraPivot/SpringArm3D/Camera3D")
@export var moveSpeed:float = 5
@export var sprintSpeed: float = 8.0
@export var numPlayer:int = 1
@export var jumpPrecision:float = 1
@export var jump_velocity: float = 4.5

var externalImpulse:Vector3

func _GetNumPlayer() -> int:
	return numPlayer

func addImpulse(impulse:Vector3):
	externalImpulse += impulse

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _physics_process(delta):
	
	if camera == null:
		return
	var horizontalAxe = Input.get_axis(
		"J" + str(_GetNumPlayer()) + "_Right",
		"J" + str(_GetNumPlayer()) + "_Left"
	)

	var verticalAxe = Input.get_axis(
		"J" + str(_GetNumPlayer()) + "_Up",
		"J" + str(_GetNumPlayer()) + "_Down"
	)

	# Direction de la caméra
	var camera_forward = -camera.global_basis.z

	camera_forward.y = 0
	camera_forward = camera_forward.normalized()

	var camera_right = Vector3(
		-camera_forward.z,
		0,
		camera_forward.x
	).normalized()

	# Direction du déplacement
	var direction = (
		camera_right * horizontalAxe +
		camera_forward * verticalAxe
	).normalized()

	# Faire tourner le personnage vers son déplacement
	if direction.length_squared() > 0.001:

		var target_angle = atan2(
			-direction.x,
			-direction.z
		) + PI

		rotation.y = lerp_angle(
			rotation.y,
 			target_angle,
 			minf(8.0 * delta, 1.0)
 		)

	# Déplacement
	var current_speed = moveSpeed

	if Input.is_action_pressed("Sprint"):
		current_speed = sprintSpeed

	velocity.x = direction.x * current_speed
	velocity.z = direction.z * current_speed

# Saut et gravité
	if is_on_floor():

		if Input.is_action_just_pressed("Jump"):
			velocity.y = jump_velocity
		else:
			velocity.y = 0

	else:
		velocity.y -= ProjectSettings.get_setting(
			"physics/3d/default_gravity"
	) * delta

	move_and_slide()


func _on_attack_area_3d_body_entered(body):
	pass # Replace with function body.

