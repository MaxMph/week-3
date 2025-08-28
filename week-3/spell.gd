extends Node3D

var speed = 10
var direction: Vector3 = Vector3.ZERO
#var damage = 0

var particle = preload("res://hit_particle.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#global_position += direction * speed * delta Im fr goin to start tweekin if this time wasnt logged
	#global_position += Vector3.FORWARD * -global_transform.basis.z * delta * speed aint no way bro
	global_position += transform.basis * Vector3(0,0,-speed) * delta


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.has_method("hit"):
		body.hit()
	
	var new_particle = particle.instantiate()
	new_particle.global_position = global_position
	new_particle.emitting = true
	get_parent().add_child(new_particle)
	
	queue_free()
	#if body.is_in_group("wall"):
		#queue_free()
	
	#queue_free()
	#if body.is_in_group("mana_orb"):
		#pass
	#if body.is_in_group("enemy"):
		#body.hit


func _on_timer_timeout() -> void:
	queue_free()
