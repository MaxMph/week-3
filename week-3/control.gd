extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$crystals.text = str(Global.crystals) + "C"
	
	$VBoxContainer/Label3.text = "1 - Upgrade Manifestation Time (" + str(Global.manifestation_time) +"/s) (" + str(100 * Global.orb_quality) + ")"
	$VBoxContainer/Label4.text = "2 - Upgrade Manifestation Level (lvl" + str(Global.manifestation_level) +") (" + str(100 * Global.manifestation_level) + ")"
	$VBoxContainer/Label.text = "3 - Upgrade Spell (lvl" + str(Global.spell_strength) + ") (" + str(Global.spell_strength * Global.spell_strength * 10) + "C)"
	$VBoxContainer/Label2.text = "Orb iterations: " + str(Global.orb_quality)
	
	if Global.focused == true:
		
		if Input.is_action_just_pressed("Q"):
			$VBoxContainer.visible = !$VBoxContainer.visible
		
		if Input.is_action_just_pressed("1"):
			if 100 * Global.orb_quality <= Global.crystals:
				Global.crystals -= 100 * Global.orb_quality
				Global.manifestation_time /= 1.5
		
		if Input.is_action_just_pressed("2"):
			if Global.manifestation_level * 100 <= Global.crystals:
				Global.crystals -= Global.manifestation_level * 100
				Global.manifestation_level += 1
		
		if Input.is_action_just_pressed("3"):
			if Global.spell_strength * Global.spell_strength * 10 <= Global.crystals:
				Global.crystals -= Global.spell_strength * Global.spell_strength * 10
				Global.spell_strength += 1
