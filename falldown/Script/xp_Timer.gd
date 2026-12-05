extends Timer
class_name xp_Timer

@export_range(0,30) var random_start :int
var is_running :bool = false

signal on_start

func start_with_delay(delay : float = 0.5, random : int = 0, new_wait_time : float = wait_time):
	if !one_shot: one_shot = true
	await get_tree().create_timer(delay + randf_range(0,abs(random))).timeout
	start(new_wait_time)

func _ready():
	is_running = !is_stopped()
	if random_start > 0 :
		autostart = false
		start_with_delay(randf_range(0,random_start))

func _process(_delta):
	if is_stopped() == is_running:
		is_running = !is_stopped()
		if is_running: on_start.emit()


func timeout ():
	pass # Replace with function body.


func set_visible(extra_arg_0):
	pass # Replace with function body.
