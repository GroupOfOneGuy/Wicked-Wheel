extends Node2D

@onready var up_here: Label = $"Label/Up Here"
@onready var my_name: Label = $"Label/My Name"
@onready var i_ll_teach: Label = $"Label/I'll Teach"
@onready var great__now: Label = $"Label/Great! Now"
@onready var first_trigger: Area2D = $"First Trigger"
var time: float = 1
var timer: float = 0
var Enemy = preload("res://Scenes/sinner.tscn")
var times: int = 0
var area: int = 0
var areas: bool = false

func _on_first_trigger_body_entered(body):
	if body == GLOBAL.Player:
		if area == 1 and areas:
			GLOBAL.Test = false
			for n in 10:
				var EnemyInst = Enemy.instantiate()
				EnemyInst.position.x = randi_range(-800,325)
				EnemyInst.position.y = randi_range(-600, -1000)
				add_child(EnemyInst)
		if area == 0:
			up_here.hide()
			my_name.show()
			timer = time+5
			area = 1

func _physics_process(delta):
	time += delta
	if int(time) == int(timer) and times == 0:
		my_name.hide()
		i_ll_teach.show()
		timer = 0
		if GLOBAL.Player_Level > 1:
			GLOBAL.Player_Level += 1
		var EnemyInst = Enemy.instantiate()
		EnemyInst.position.x = randi_range(-800,325)
		EnemyInst.position.y = randi_range(-600, -1000)
		add_child(EnemyInst)
		times += 1
	if get_tree().get_node_count_in_group("Enemies") < 1 and times == 1:
		i_ll_teach.hide()
		great__now.show()
		GLOBAL.Test = true
		areas = true
	if Input.is_action_just_pressed("1"):
		var EnemyInst = Enemy.instantiate()
		EnemyInst.position.x = randi_range(-800,325)
		EnemyInst.position.y = randi_range(-600, -1000)
		add_child(EnemyInst)
