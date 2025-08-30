extends StaticBody3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ProgressBar.max_value = Global.manifestation_time

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$ProgressBar.value = $Timer.time_left

func hit():
	#Global.crystals += Global.spell_strength * Global.orb_quality
	if $MeshInstance3D.get_surface_override_material(0).albedo_color.a < 2.0:
		$MeshInstance3D.get_surface_override_material(0).albedo_color.a += (Global.spell_strength * 0.01) / Global.orb_quality
		Global.crystals += Global.spell_strength * Global.orb_quality
	else:
		$MeshInstance3D.get_surface_override_material(0).albedo_color.a = 0.1
		Global.orb_quality += 1
		print("ertyuiuytr")
	print(str(Global.crystals))


func _on_timer_timeout() -> void:
	for i in Global.manifestation_level:
		hit()
	#Global.crystals += Global.manifestation_level
	$Timer.wait_time = Global.manifestation_time
	$Timer.start()
	$ProgressBar.max_value = Global.manifestation_time
