extends Area2D

var target: Node2D
const speed = 300

func _ready() -> void:
	target = get_tree().get_first_node_in_group("player")
	deactivate()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("split"):
		activate()

func _physics_process(delta: float) -> void:
	if target:
		global_position = global_position.move_toward(target.global_position, speed * delta)
	
func activate() -> void:
	show()
	set_physics_process(true)
	set_deferred("monitorable",true)
	set_deferred("monitoring",true)
	
func deactivate() -> void:
	hide()
	set_physics_process(false)
	set_deferred("monitorable",false)
	set_deferred("monitoring",false)
