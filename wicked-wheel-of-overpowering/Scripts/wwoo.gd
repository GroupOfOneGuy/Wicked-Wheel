extends CharacterBody2D

var speed: int = 500
var direction: Vector2
var health: float = 2000
var level: int = 0
var leaking: bool = false
var spearing: bool = false
var spear: PackedScene = preload("res://Scenes/Attacks/spear.tscn")
var ice_shard: PackedScene = preload("res://Scenes/Attacks/ice_shard.tscn")
var water: PackedScene = preload("res://Scenes/Things/water.tscn")
var lightning: PackedScene = preload("res://Scenes/Things/lightning.tscn")
var fireball: PackedScene = preload("res://Scenes/Attacks/fireball.tscn")
var in_water: bool = false
var in_wall: bool = false
var effecting: bool = false
var slowing: bool = false
@onready var health_label: Label = $Health
@onready var death_screen: CanvasLayer = $"Death Screen"
@onready var pause_screen: CanvasLayer = $"Pause Screen"
@onready var animation_player: AnimationPlayer = $"Screen Effects/Control/AnimationPlayer"
@onready var speed_heal_timer: Timer = $"Speed Heal Timer"
@onready var spear_volley_timer: Timer = $"Spear Volley Timer"
@onready var time_stop_timer: Timer = $"Time Stop Timer"
@onready var camera: Camera2D = $Camera

func _ready():
	GLOBAL.Player = self
	GLOBAL.Test = false

func _physics_process(_delta):
	level = GLOBAL.Player_Level
	GLOBAL.Player_Location = position
	Movement()
	AbilitiesQtoM()
	Health()
	if leaking and not in_water:
		Leaking()
	if in_wall:
		position.y -= 1

func Movement():
	direction = Input.get_vector("A","P","8","B").normalized()
	velocity = speed*direction
	move_and_slide()

func AbilitiesQtoM():
	if Input.is_action_just_pressed("Q"):
		if level >= 1:
			var lightning_rotation: int = 0
			for n in 4:
				var lightning_inst = lightning.instantiate()
				lightning_inst.rotation_degrees = lightning_rotation
				lightning_rotation += 90
				lightning_inst.position = global_position
				add_child(lightning_inst)
			health -= 100
	if Input.is_action_just_pressed("W"):
		if level >= 1:
			position += direction*speed*2
			if direction != Vector2(0,0):
				health -= 50
	if Input.is_action_just_pressed("E"):
		if level >= 1:
			health += 0.001
	if Input.is_action_just_pressed("R"):
		if level >= 1:
			var spear_inst = spear.instantiate()
			spear_inst.position = position
			add_child(spear_inst)
			health -= 10
	if Input.is_action_just_pressed("T"):
			get_tree().paused = true
			pause_screen.show()
	if Input.is_action_just_pressed("Y"):
		if level >= 1:
			var ice_shard_rotation: int = 0
			for n in 4:
				var ice_shard_inst = ice_shard.instantiate()
				ice_shard_inst.rotation_degrees = ice_shard_rotation
				ice_shard_rotation += 90
				ice_shard_inst.position = global_position
				add_child(ice_shard_inst)
			health -= 30
	if Input.is_action_just_pressed("U"):
		if level >= 1:
			var fireball_inst = fireball.instantiate()
			fireball_inst.position = position
			add_child(fireball_inst)
			health -= 300
	if Input.is_action_just_pressed("I"):
		if level >= 1:
			camera.zoom = Vector2(1,1)
	if Input.is_action_just_pressed("O"):
		if level >= 1:
			camera.zoom *= Vector2(2,2)
	if Input.is_action_just_pressed("Z"):
		if level >= 1:
			if speed > 1:
				health = 1000
				speed -= 400
				speed_heal_timer.start()
	if Input.is_action_just_pressed("S"):
		if level >= 1:
			slowing = not slowing
			if slowing:
				speed -= 200
			if not slowing:
				speed += 200
	if Input.is_action_just_pressed("D"):
		if level >= 1:
			global_position = Vector2(0,0)
	if Input.is_action_just_pressed("F"):
		if level >= 1:
			var fireball_rotation: int = 0
			for n in 4:
				var fireball_inst = fireball.instantiate()
				fireball_inst.rotation_degrees = fireball_rotation
				fireball_rotation += 90
				fireball_inst.position = global_position
				add_child(fireball_inst)
			health -= 600
	if Input.is_action_just_pressed("G"):
		if level >= 1:
			var lightning_rotation: int = 0
			for n in 8:
				var lightning_inst = lightning.instantiate()
				lightning_inst.rotation_degrees = lightning_rotation
				lightning_rotation += 45
				lightning_inst.position = global_position
				add_child(lightning_inst)
			health -= 600
	if Input.is_action_just_pressed("H"):
		if level >= 1:
			var lightning_inst = lightning.instantiate()
			lightning_inst.position = global_position
			add_child(lightning_inst)
			health -= 100
	if Input.is_action_just_pressed("J"):
		if level >= 1:
			if not effecting:
				animation_player.play("Green")
				effecting = true
	if Input.is_action_just_pressed("K"):
		if level >= 1:
			if not effecting:
				animation_player.play("Red")
				effecting = true
	if Input.is_action_just_pressed("L"):
		if level >= 1:
			health -= 1
	if Input.is_action_just_pressed("X"):
		if level >= 1:
			get_tree().paused = true
			time_stop_timer.start()
	if Input.is_action_just_pressed("C"):
		if level >= 1:
			var fireball_rotation: int = 0
			for n in 8:
				var fireball_inst = fireball.instantiate()
				fireball_inst.rotation_degrees = fireball_rotation
				fireball_rotation += 45
				fireball_inst.position = global_position
				add_child(fireball_inst)
			health -= 1200
	if Input.is_action_just_pressed("V"):
		if level >= 1:
			var ice_shard_rotation: int = 0
			for n in 8:
				var ice_shard_inst = ice_shard.instantiate()
				ice_shard_inst.rotation_degrees = ice_shard_rotation
				ice_shard_rotation += 45
				ice_shard_inst.position = global_position
				add_child(ice_shard_inst)
			health -= 1200
	if Input.is_action_just_pressed("N"):
		if level >= 1:
			leaking = not leaking
	if Input.is_action_just_pressed("M"):
		if level >= 1:
			spearing = not spearing
			if spearing:
				var spear_inst = spear.instantiate()
				spear_inst.position = position
				add_child(spear_inst)
				health -= 10
				spear_volley_timer.start()

func Health():
	health_label.text = str(health) + "/2000"
	if health < 1 or GLOBAL.Dead == true:
		death_screen.show()
		get_tree().paused = true
		GLOBAL.Enemy_Count = 0
		GLOBAL.Enemy_Location = {}
		GLOBAL.Dead = false
	if health > 2000:
		health = 2000
	if GLOBAL.Test:
		health = 2000

func _on_main_menu_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/UI/main menu.tscn")

func _on_restart_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_resume_pressed():
	get_tree().paused = false
	pause_screen.hide()

func Leaking():
	var water_inst = water.instantiate()
	water_inst.position = position
	add_sibling(water_inst)
	health -= 3

func _on_wwoo_area_area_entered(area):
	if area.is_in_group("Ice"):
		in_water = true
		position.y -= 1
	if area.is_in_group("Water Areas"):
		in_water = true
	if area.is_in_group("Blood"):
		health -= 300
		if not effecting:
			animation_player.play("Red")
		effecting = true
	if area.is_in_group("Heal Areas") and area.is_in_group("Enemy Attack"):
		health += 100
		if not effecting:
			animation_player.play("Green")
		effecting = true
	if area.is_in_group("Fireballs") and area.is_in_group("Enemy Attack"):
		health -= 600
		if not effecting:
			animation_player.play("Red")
		effecting = true
	if area.is_in_group("Ice") and area.is_in_group("Enemy Attack"):
		health -= 200
		if not effecting:
			animation_player.play("Red")
		effecting = true

func _on_wwoo_area_area_exited(area):
	if area.is_in_group("Water Areas") or area.is_in_group("Ice"):
		in_water = false

func _on_wwoo_area_body_entered(body):
	if body.is_in_group("Wall"):
		in_wall = true

func _on_wwoo_area_body_exited(body):
	if body.is_in_group("Wall"):
		in_wall = false
		position.y -= 5

func _on_speed_heal_timer_timeout():
	speed += 300

func _on_spear_volley_timer_timeout():
	if spearing:
		var spear_inst = spear.instantiate()
		spear_inst.position = position
		add_child(spear_inst)
		health -= 50
		spear_volley_timer.start()

func _on_time_stop_timer_timeout():
	get_tree().paused = false

func _on_animation_player_animation_finished(_anim_name):
	effecting = false
