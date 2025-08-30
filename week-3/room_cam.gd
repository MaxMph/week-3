extends Node3D

var head = self
@onready var cam = $Camera3D
var sense = 0.002

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("esc"):
		Global.focused = false
	
	$"../int_marker".hide()
	if $Camera3D/RayCast3D.is_colliding():
		
		if $Camera3D/RayCast3D.get_collider().is_in_group("power_button"):
			$"../int_marker".show()
			if Input.is_action_just_pressed("attack"):
				get_tree().quit()
		
		if $Camera3D/RayCast3D.get_collider().is_in_group("keyboard"):
			$"../int_marker".show()
			if Input.is_action_just_pressed("attack"):
				#$"..".focused = true
				Global.focused = true
				rotation = Vector3.ZERO
				$Camera3D.rotation = Vector3.ZERO

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("attack"):
		pass

func look_around(event):
	if event is InputEventMouseMotion:
		head.rotate_y(-event.relative.x * sense)
		cam.rotate_x(-event.relative.y * sense)
		cam.rotation.x = clamp(cam.rotation.x, deg_to_rad(-75), deg_to_rad(75))
