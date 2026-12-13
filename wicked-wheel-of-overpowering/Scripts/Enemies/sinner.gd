extends CharacterBody2D

var Number: int = 0
var Health: int = 100
var Dead: bool = false
var Electric: bool = false
var Attack: int
var Blood: PackedScene = preload("res://Scenes/Attacks/blood.tscn")
@onready var health: Label = $Health

func _ready():
	GLOBAL.Enemy_Count += 1
	Number = GLOBAL.Enemy_Count

func _physics_process(_delta):
	if not Dead:
		GLOBAL.Enemy_Location[Number] = position
		velocity = (GLOBAL.Player_Location-position).normalized()*250
		move_and_slide()
	if Health < 1:
		GLOBAL.Enemy_Location[Number] = null
		Dead = true
		queue_free()
	health.text = str(Health) + "/100"
	health.position = position + Vector2(0,100)
	if Electric:
		Health -= 1

func _on_area_body_entered(body):
	if body == GLOBAL.Player:
		GLOBAL.Dead = true

func _on_area_area_entered(area):
	if area.is_in_group("Spears"):
		Health -= 20
	if area.is_in_group("Lightnings"):
		Health -= 75
	if area.is_in_group("Electric"):
		Electric = true
	if area.is_in_group("Fireballs"):
		Health -= 100

func _on_attack_timer_timeout():
	Attack = randi_range(1,20)
	if Attack < 19 and Attack > 0:
		var Blood_Inst = Blood.instantiate()
		Blood_Inst.position = position
		Blood_Inst.add_to_group("Straight")
		add_child(Blood_Inst)
	if Attack == 20:
		position += Vector2(randi_range(-1000,1000),randi_range(-1000,1000))

func _on_area_area_exited(area):
	if area.is_in_group("Electric") or area.is_in_group("Lightnings"):
		Electric = false
