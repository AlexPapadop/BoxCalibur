extends Control

func _ready() -> void:
	$AnimationPlayer.play("RESET")
	hide()

func resume():
	hide()
	get_tree().paused = false
	$AnimationPlayer.play_backwards("blur")

func pause():
	show()
	get_tree().paused = true
	$AnimationPlayer.play("blur")

func testEsc():
	if Input.is_action_just_pressed("esc") and !get_tree().paused:
		pause()
	elif Input.is_action_just_pressed("esc") and get_tree().paused:
		resume()



func _on_resume_pressed() -> void:
	resume()

func _on_restart_pressed() -> void:
	resume()
	Global.killCount = 0
	Global.commonPowerups = Global.commonPowerupsInit.duplicate(true)
	Global.epicPowerups = Global.epicPowerupsInit.duplicate(true)
	Global.legendaryPowerups = Global.legendaryPowerupsInit.duplicate(true)
	Global.commonWeapons = Global.commonWeaponsInit.duplicate(true)
	Global.epicWeapons = Global.epicWeaponsInit.duplicate(true)
	Global.legendaryWeapons = Global.legendaryWeaponsInit.duplicate(true)
	get_tree().reload_current_scene()

func _process(delta: float) -> void:
	testEsc()
