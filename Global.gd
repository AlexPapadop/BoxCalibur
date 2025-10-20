extends Node

var killCount: int = 0
var commonPowerupsInit = ["cloud", "miniPotion"]
var commonPowerups = ["cloud", "miniPotion"]
var epicPowerupsInit = ["speedShoes", "strengthPotion"]
var epicPowerups = ["speedShoes", "strengthPotion"]
var legendaryPowerupsInit = ["revivePendant", "shield"]
var legendaryPowerups = ["revivePendant", "shield"]

var commonWeaponsInit = ["sword_1"]
var commonWeapons = ["sword_1"]
var epicWeaponsInit = ["axe", "mace"]
var epicWeapons = ["axe", "mace"]
var legendaryWeaponsInit = ["saber", "flame_sword"]
var legendaryWeapons = ["saber", "flame_sword"]

func _ready() -> void:
	killCount = 0
	commonPowerupsInit = ["cloud", "miniPotion"]
	commonPowerups = ["cloud", "miniPotion"]
	epicPowerupsInit = ["speedShoes", "strengthPotion"]
	epicPowerups = ["speedShoes", "strengthPotion"]
	legendaryPowerupsInit = ["revivePendant", "shield"]
	legendaryPowerups = ["revivePendant", "shield"]
	commonWeaponsInit = ["sword_1"]
	commonWeapons = ["sword_1"]
	epicWeaponsInit = ["axe", "mace"]
	epicWeapons = ["axe", "mace"]
	legendaryWeaponsInit = ["saber", "flame_sword"]
	legendaryWeapons = ["saber", "flame_sword"]
