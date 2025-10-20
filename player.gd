
extends CharacterBody2D

class_name Player

var SPEED = 300.0
const JUMP_VELOCITY = -600.0
var alive = true
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D
@onready var bird: AnimatedSprite2D = $Bird
@onready var animations: AnimationPlayer = $animations
@onready var stick_w: Area2D = $weapon/stick_w
@onready var weapon: Node2D = $weapon
@onready var hitbox: Area2D = $hitbox
@onready var cur_power_up_1: AnimatedSprite2D = $Camera2D/weaponSlot/curPowerUp1
@onready var cur_power_up_2: AnimatedSprite2D = $Camera2D/weaponSlot/curPowerUp2
@onready var floor_level: Label = $Camera2D/floorLevel
@onready var current_weapon: AnimatedSprite2D = $Camera2D/weaponSlot/currentWeapon
@onready var weaponSprite: AnimatedSprite2D = $weapon/stick_w/Sprite2D
@onready var damage_text: Label = $Camera2D/damageNum/damageText

@onready var hearts: AnimatedSprite2D = $Camera2D/Hearts
@onready var hearts_2: AnimatedSprite2D = $Camera2D/Hearts2
@onready var hearts_3: AnimatedSprite2D = $Camera2D/Hearts3
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var death_screen: Control = $"../CanvasLayer2/DeathScreen"
@onready var win_screen: Control = $"../CanvasLayer3/WinScreen"

var knockback_velocity := Vector2.ZERO
var maxHealth : int = 60
var health : int = 0
var canBeDamaged: bool = true
var floorLvl : int = 1

var currentWeapon = "stick"
var weaponDamage = 10
@export var attacking = false
var powerupCount = 0
var powerOne
var powerTwo
var dropCounter = 0
var hasDoubleJump : bool = false
var canDoubleJump : bool
var hasRevive : bool = false
var reviveBroken: bool = false
var hasSpeedShoes : bool = false
var hasStrengthPotion : bool = false
var hasShield : bool = false
var hasMiniPotion : bool = false


func _ready() -> void:
	health = maxHealth

func regain() -> void:
	health = 60
	hearts.play("default")
	hearts_2.play("default")
	hearts_3.play("default")

func _process(delta: float) -> void:
	floor_level.text = "Floor " + str(floorLvl)
	damage_text.text = str(weaponDamage)

func _handleInput() -> void:

	if Input.is_action_just_pressed("attack"):
		attack()
			

func isAlive() -> bool:
	return alive

func _recieve_damage(amount: int) -> void:
	if(hasShield):
		amount = amount / 2
	if(canBeDamaged):
		iframes()
		health -= amount
		velocity.y = -400
	print("Health = ", health)
	
	if(health == 55):
		hearts_3.play("threeFourths")
	if(health == 50):
		hearts_3.play("half")
	if(health == 45):
		hearts_3.play("oneFourth")
	if(health == 40):
		hearts_3.play("empty")
	if(health == 35):
		hearts_3.play("empty")
		hearts_2.play("threeFourths")
	if(health == 30):
		hearts_2.play("half")
	if(health == 25):
		hearts_2.play("oneFourth")
	if(health == 20):
		hearts_2.play("empty")
	if(health == 15):
		hearts_2.play("empty")
		hearts.play("threeFourths")
	if(health == 10):
		hearts.play("half")
	if(health == 5):
		hearts.play("oneFourth")
	
	if(health <= 0):
		if hasRevive:
			reviveBroken = true
			if powerOne == "revivePendant":
				cur_power_up_1.play("brokenPendant")
				powerOne = "brokenPendant"
			elif powerTwo == "revivePendant":
				powerTwo = "brokenPendant"
				cur_power_up_2.play("brokenPendant")
			alive = false
			health = 30
			hearts_2.play("half")
			hearts.play("default")
			hasRevive = false
			sprite_2d.play("death")
			await get_tree().create_timer(1.5).timeout
			alive = true
			iframes()
		else:
			hearts.play("empty")
			alive = false
			sprite_2d.stop()
			sprite_2d.play("death")
			await get_tree().create_timer(1.5).timeout
			get_tree().paused = true
			death_screen.dead()
		

func iframes() -> void:
	canBeDamaged = false
	await get_tree().create_timer(1).timeout
	canBeDamaged = true

func attack() -> void:
	
	var overlapping_objects = stick_w.get_overlapping_areas()
	for area in overlapping_objects:
		if (area != hitbox):
			var parent = area.get_parent()
			if parent is CharacterBody2D:
				parent.take_damage(weaponDamage)
		
	attacking = true
	if sprite_2d.flip_h == false:
		animations.play("attackRight")
	elif sprite_2d.flip_h == true:
		animations.play("attackLeft")


func addWeapon(type, chest) -> void:
	if type == "sword_1":
		weaponSprite.play("sword_1")
		if hasStrengthPotion and hasMiniPotion:
			weaponDamage = 30
		elif hasStrengthPotion and !hasMiniPotion:
			weaponDamage = 25
		elif !hasStrengthPotion and hasMiniPotion:
			weaponDamage = 20
		else:
			weaponDamage = 15
	elif type == "stick":
		weaponSprite.play("stick")
		if hasStrengthPotion and hasMiniPotion:
			weaponDamage = 25
		elif hasStrengthPotion and !hasMiniPotion:
			weaponDamage = 20
		elif !hasStrengthPotion and hasMiniPotion:
			weaponDamage = 15
		else:
			weaponDamage = 10
	elif type == "saber":
		weaponSprite.play("saber")
		if hasStrengthPotion and hasMiniPotion:
			weaponDamage = 65
		elif hasStrengthPotion and !hasMiniPotion:
			weaponDamage = 60
		elif !hasStrengthPotion and hasMiniPotion:
			weaponDamage = 55
		else:
			weaponDamage = 50
	elif type == "flame_sword":
		weaponSprite.play("flame_sword")
		if hasStrengthPotion and hasMiniPotion:
			weaponDamage = 75
		elif hasStrengthPotion and !hasMiniPotion:
			weaponDamage = 70
		elif !hasStrengthPotion and hasMiniPotion:
			weaponDamage = 65
		else:
			weaponDamage = 60
	elif type == "axe":
		weaponSprite.play("axe")
		if hasStrengthPotion and hasMiniPotion:
			weaponDamage = 40
		elif hasStrengthPotion and !hasMiniPotion:
			weaponDamage = 35
		elif !hasStrengthPotion and hasMiniPotion:
			weaponDamage = 30
		else:
			weaponDamage = 25
	elif type == "mace":
		weaponSprite.play("mace")
		if hasStrengthPotion and hasMiniPotion:
			weaponDamage = 50
		elif hasStrengthPotion and !hasMiniPotion:
			weaponDamage = 45
		elif !hasStrengthPotion and hasMiniPotion:
			weaponDamage = 40
		else:
			weaponDamage = 35
	chest.handleWeapon(currentWeapon)
	current_weapon.play(type)
	death_screen._playWep(type)
	win_screen._playWep(type)
	currentWeapon = type
	

func typeSwap(drop: String) ->void:
	if drop == "cloud":
		hasDoubleJump = false
	elif drop == "revivePendant":
		hasRevive = false
	elif drop == "speedShoes":
		hasSpeedShoes = false
		SPEED = 300
	elif drop == "strengthPotion":
		hasStrengthPotion = false
		weaponDamage -= 10
	elif drop == "shield":
		hasShield = false
	elif drop == "miniPotion":
		hasMiniPotion = false
		weaponDamage -= 5
func addPowerUp(type, chest) -> void:
	
	if type == "cloud":
		hasDoubleJump = true
	elif type == "revivePendant":
		hasRevive = true
	elif type == "speedShoes":
		hasSpeedShoes = true
	elif type == "brokenPendant":
		reviveBroken = true
	elif type == "strengthPotion":
		hasStrengthPotion = true
		weaponDamage += 10
	elif type == "shield":
		hasShield = true
	elif type == "miniPotion":
		hasMiniPotion = true
		weaponDamage += 5
	if powerupCount == 0:
		cur_power_up_1.play(type)
		death_screen._playP1(type)
		win_screen._playP1(type)
		powerOne = type
		cur_power_up_1.show()
		powerupCount += 1
		chest.handlePowerUp("none")
	elif powerupCount == 1:
		cur_power_up_2.play(type)
		death_screen._playP2(type)
		win_screen._playP2(type)
		powerTwo = type
		cur_power_up_2.show()
		powerupCount += 1
		chest.handlePowerUp("none")
	elif powerupCount == 2:
		dropCounter += 1
		if (dropCounter % 2 == 1):
			chest.handlePowerUp(powerTwo)
			typeSwap(powerTwo)
			powerTwo = type
			cur_power_up_2.play(type)
			death_screen._playP2(type)
			win_screen._playP2(type)
		else:
			chest.handlePowerUp(powerOne)
			typeSwap(powerOne)
			powerOne = type
			cur_power_up_1.play(type)
			death_screen._playP1(type)
			win_screen._playP1(type)
			
	
func upFloorLvl() -> void:
	floorLvl += 1

func _physics_process(delta: float) -> void:
		
	
	if knockback_velocity.length() > 0:
		velocity = knockback_velocity
		knockback_velocity = knockback_velocity.move_toward(Vector2.ZERO, 1000.0 * delta)
		move_and_slide()
		return
	if hasSpeedShoes:
		SPEED = 400.0
	if alive:
		_handleInput()
		if (velocity.x > 1 || velocity.x < -1):
			sprite_2d.play("running")
		else:
			sprite_2d.play("default")
	
		if not is_on_floor():
			velocity += get_gravity() * delta
			if (hasDoubleJump and canDoubleJump and Input.is_action_just_pressed("ui_accept")):
				velocity.y = JUMP_VELOCITY
				canDoubleJump = false
			if(canBeDamaged):
				sprite_2d.animation = "jumping"
			else:
				sprite_2d.animation = "hit"

		if is_on_floor():
			canDoubleJump = true
		# Handle jump.
		if Input.is_action_just_pressed("ui_accept") and is_on_floor():
			velocity.y = JUMP_VELOCITY

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var direction := Input.get_axis("ui_left", "ui_right")
		# Flip the sprite
		if direction > 0:
			sprite_2d.flip_h = false
			bird.flip_h = false
		elif direction < 0:
			sprite_2d.flip_h = true
			bird.flip_h = true

		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		
		move_and_slide()
	
func apply_knockback(force: Vector2):
	knockback_velocity = force
	
func winGame() -> void:
	alive = false
	sprite_2d.stop()
	get_tree().paused = true
	win_screen.win()
