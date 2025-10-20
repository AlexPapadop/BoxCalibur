extends CharacterBody2D

class_name redEnemy

var speed = 30
var chase_speed = 150
var is_red_chase: bool = false

var health_max = 30
var health_min = 0

var dead: bool = false
var taking_damage: bool = false
var damage_to_deal = 10
var is_dealing_damage: bool = false

var dir: Vector2
const gravity = 900
var knockback_force = -200
var is_roaming: bool = true

var player_in_area = false

@export var health: int = 30;
@onready var enemy_1: AnimatedSprite2D = $Sprite2D
@onready var boxy: CharacterBody2D = $"../Boxy"
@onready var area_2d: Area2D = $Area2D

func _ready():
	# Connecting the animation_finished signal to custom function
	enemy_1.animation_finished.connect(_on_animation_finished)

func take_damage(amount: int) -> void:
	
	enemy_1.play("hit")
	#if(boxy.position.x < position.x):
		#velocity.x = 200
		#velocity.y = -300
	#else:
		#velocity.xw = -200
		#velocity.y = -300
	health -= amount;
	taking_damage = true
	if(health <= 0):
		health = health_min
		dead = true
		area_2d.queue_free()
		enemy_1.stop()
		enemy_1.play("death")
	print("Damage: ", amount)

func _on_animation_finished():
	if enemy_1.animation == "death":
		queue_free()
	if enemy_1.animation == "hit":
		enemy_1.play("default")
		velocity.x = 0


#func _physics_process(delta: float) -> void:
	#if not is_on_floor():
		#velocity += get_gravity() * delta
	#move_and_slide()
	#


#func _on_area_2d_area_entered(area: Area2D) -> void:
	#if area.get_parent() is Player:
		#enemy_1.play("attack")
		#await get_tree().create_timer(0.3).timeout
		#is_dealing_damage = true
		##1167
		#await get_tree().create_timer(0.1).timeout
		#is_dealing_damage = false
		#area.get_parent()._recieve_damage(10)


func _process(delta: float) -> void:
	handle_animation()
	if !dead:
		var overlapping_objects = area_2d.get_overlapping_areas()
		if overlapping_objects.is_empty():
			is_dealing_damage = false
		for area in overlapping_objects:
			var parent = area.get_parent()
			if (parent is Player):
				if parent.isAlive():
					is_dealing_damage = true
					area.get_parent()._recieve_damage(10)
			

	if !is_on_floor():
		velocity.y += gravity * delta
		velocity.x = 0
		
	move(delta)
	
	move_and_slide()
	
func handle_animation():
	if !dead and !taking_damage and !is_dealing_damage:
		if is_red_chase:
			enemy_1.play("chase")
		else:
			enemy_1.play("walk")
		if dir.x == -1:
			enemy_1.flip_h = true
		elif dir.x == 1:
			enemy_1.flip_h = false
	elif !dead and taking_damage and !is_dealing_damage:
		enemy_1.play("hit")
		await get_tree().create_timer(0.266).timeout
		taking_damage = false
	elif dead and is_roaming:
		is_roaming = false
		enemy_1.play("death")
		await get_tree().create_timer(0.73).timeout
		handle_death()
	elif !dead and is_dealing_damage:
		enemy_1.play("attack")
func handle_death():
	Global.killCount += 1
	self.queue_free()
	
func move(delta):
	if !dead:
		
		if !is_red_chase:
			velocity += dir * speed * delta
			if (position.x < boxy.position.x + 200 and position.x > boxy.position.x - 200):
				is_red_chase = true
		elif is_red_chase and !taking_damage:
			if !(position.x < boxy.position.x + 200 and position.x > boxy.position.x - 200):
				is_red_chase = false
				velocity = dir * speed * delta * 0
			if(is_red_chase):
				var dir_to_player = position.direction_to(boxy.position) * chase_speed
				velocity.x = dir_to_player.x
				dir.x = abs(velocity.x) / velocity.x
		elif taking_damage:
			var knockback_dir = position.direction_to(boxy.position) * knockback_force
			velocity.x = knockback_dir.x
		is_roaming = true
		
	elif dead:
		velocity.x = 0
		

func _on_direction_timer_timeout() -> void:
	$DirectionTimer.wait_time = choose([1.5,2.0,2.5])
	if !is_red_chase:
		dir = choose([Vector2.RIGHT, Vector2.LEFT])
		velocity.x = 0

func choose(array):
	array.shuffle()
	return array.front()


#func _on_chase_zone_area_entered(area: Area2D) -> void:
	#if area.get_parent() is Player:
		#is_red_chase = true
#
#
#
#func _on_chase_zone_area_exited(area: Area2D) -> void:
	#if area.get_parent() is Player:
		#is_red_chase = false
