extends Node3D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#print(Engine.get_frames_per_second())
	pass


#func _unhandled_input(event: InputEvent) -> void:

func _input(event: InputEvent) -> void:
	if Global.focused == true:
		$SubViewport.push_input(event)
		#print(event)
	else:
		$head.look_around(event)
