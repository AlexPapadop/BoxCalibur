extends Control

func _ready() -> void:
	$AnimationPlayer.play("RESET")
	hide()

func win() ->void:
	show()
	$AnimationPlayer.play("blur")
	$idlePlayer.play("idle")

func _on_restart_pressed() -> void:
	hide()
	get_tree().paused = false
	Global.killCount = 0
	Global.commonPowerups = Global.commonPowerupsInit.duplicate(true)
	Global.epicPowerups = Global.epicPowerupsInit.duplicate(true)
	Global.legendaryPowerups = Global.legendaryPowerupsInit.duplicate(true)
	Global.commonWeapons = Global.commonWeaponsInit.duplicate(true)
	Global.epicWeapons = Global.epicWeaponsInit.duplicate(true)
	Global.legendaryWeapons = Global.legendaryWeaponsInit.duplicate(true)
	$AnimationPlayer.play_backwards("blur")
	get_tree().reload_current_scene()

func _playP1(type : String) -> void:
	$powerUp1D.play(type)
	$powerUp1D.show()

func _playP2(type : String) -> void:
	$powerUp2D.play(type)
	$powerUp2D.show()

func _playWep(type : String) -> void:
	$currentWeaponD.play(type)
	$currentWeaponD.show()
