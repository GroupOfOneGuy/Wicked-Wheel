extends AnimatedSprite2D

var Number: int
var Health: int = 10000
var Attack: int = 1
var Blood: PackedScene = preload("res://Scenes/Attacks/blood.tscn")
var Fireball: PackedScene = preload("res://Scenes/Attacks/fireball.tscn")
var Fireball_Rotation: int = 0
var Ice_Shard: PackedScene = preload("res://Scenes/Attacks/ice_shard.tscn")
var Electricy: bool = false
@onready var attack_timer: Timer = $"Attack Timer"
@onready var circle_attack_timer: Timer = $"Circle Attack Timer"
@onready var direct_attack_timer: Timer = $"Direct Attack Timer"
@onready var section_attack_timer: Timer = $"Section Attack Timer"
@onready var fireball_attack_timer: Timer = $"Fireball Attack Timer"
@onready var fireball_fury_timer: Timer = $"Fireball Fury Timer"
@onready var ice_shard_attack_timer: Timer = $"Ice Shard Attack Timer"
@onready var grace_timer: Timer = $"Grace Timer"

func _ready():
	GLOBAL.Enemy_Count += 1
	Number = GLOBAL.Enemy_Count

func _on_attack_timer_timeout():
	Attack = randi_range(1,7)
	if Attack == 1:
		section_attack_timer.start(0.05)
		ice_shard_attack_timer.start(0.05)
		grace_timer.start(10)
	if Attack == 2:
		fireball_attack_timer.start(1)
		circle_attack_timer.start(0.1)
		grace_timer.start(10)
	if Attack == 3:
		direct_attack_timer.start(0.05)
		circle_attack_timer.start(0.1)
		grace_timer.start(10)
	if Attack == 4:
		Fireball_Rotation = 0
		fireball_fury_timer.start(0.1)
		circle_attack_timer.start(0.1)
		attack_timer.start(10)
	if Attack == 5:
		ice_shard_attack_timer.start(0.05)
		circle_attack_timer.start(0.1)
		grace_timer.start(10)
	if Attack == 6:
		ice_shard_attack_timer.start(0.05)
		direct_attack_timer.start(0.05)
		grace_timer.start(10)
	if Attack == 5:
		ice_shard_attack_timer.start(0.05)
		Fireball_Rotation = 0
		fireball_fury_timer.start(0.1)
		grace_timer.start(10)
	#direct_attack_timer.start(0.05)
	#circle_attack_timer.start(0.1)
	#section_attack_timer.start(0.05)
	#fireball_attack_timer.start(1)
	#Fireball_Rotation = 0
	#fireball_fury_timer.start(0.1)
	#ice_shard_attack_timer.start(0.05)

func _on_circle_attack_timer_timeout():
	var Blood_Inst = Blood.instantiate()
	Blood_Inst.position = position
	Blood_Inst.add_to_group("Rotating")
	add_child(Blood_Inst)
	circle_attack_timer.start(0.1)

func _on_direct_attack_timer_timeout():
	var Blood_Inst = Blood.instantiate()
	Blood_Inst.position = position
	Blood_Inst.look_at(GLOBAL.Player_Location)
	Blood_Inst.rotation_degrees -= 90
	Blood_Inst.add_to_group("Direct")
	add_child(Blood_Inst)
	direct_attack_timer.start(0.05)

func _on_section_attack_timer_timeout():
	var rot: int = 0
	for n in 8:
		var Blood_Inst = Blood.instantiate()
		Blood_Inst.position = position
		Blood_Inst.rotation_degrees = rot
		Blood_Inst.add_to_group("Direct")
		add_child(Blood_Inst)
		rot += 45
	section_attack_timer.start(0.05)

func _on_fireball_attack_timer_timeout():
	var Fireball_Inst = Fireball.instantiate()
	Fireball_Inst.position = position
	Fireball_Inst.look_at(GLOBAL.Player_Location)
	Fireball_Inst.rotation_degrees -= 270
	Fireball_Inst.add_to_group("Direct")
	Fireball_Inst.add_to_group("Enemy Attack")
	add_child(Fireball_Inst)
	fireball_attack_timer.start(1)

func _on_fireball_fury_timer_timeout():
	var Fireball_Inst = Fireball.instantiate()
	Fireball_Inst.position = position
	Fireball_Inst.rotation_degrees = Fireball_Rotation
	Fireball_Inst.add_to_group("Direct")
	Fireball_Inst.add_to_group("Enemy Attack")
	add_child(Fireball_Inst)
	Fireball_Rotation += 10
	fireball_fury_timer.start(0.1)

func _on_ice_shard_attack_timer_timeout():
	var Ice_Shard_Inst = Ice_Shard.instantiate()
	Ice_Shard_Inst.position = position
	Ice_Shard_Inst.position.y -= 1000
	Ice_Shard_Inst.position.x += randi_range(-1000,1000)
	Ice_Shard_Inst.rotation_degrees = 180
	Ice_Shard_Inst.add_to_group("Enemy Attack")
	add_child(Ice_Shard_Inst)
	ice_shard_attack_timer.start(0.05)

func _physics_process(_delta):
	GLOBAL.Enemy_Location[Number] = position
	$Health.text = str(Health) + "/10000"
	if Electricy:
		Health -= 2
	if Health < 1:
		queue_free()

func _on_area_area_entered(area):
	if area.is_in_group("Spears"):
		Health -= 20
	if area.is_in_group("Fireballs") and not area.is_in_group("Enemy Attack"):
		Health -= 100
	if area.is_in_group("Lightnings") or area.is_in_group("Electric"):
		Electricy = true

func _on_area_area_exited(area):
	if area.is_in_group("Lightnings") or area.is_in_group("Electric"):
		Electricy = false

func _on_grace_timer_timeout():
	circle_attack_timer.stop()
	direct_attack_timer.stop()
	section_attack_timer.stop()
	fireball_attack_timer.stop()
	fireball_fury_timer.stop()
	ice_shard_attack_timer.stop()
	attack_timer.start(2)
