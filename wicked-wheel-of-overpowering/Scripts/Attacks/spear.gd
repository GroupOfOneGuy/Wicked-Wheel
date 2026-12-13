extends Area2D

var Direction: Vector2 = Vector2(0,1)
var Test_Count = 0
var Test_Array: Array = []
@onready var timer: Timer = $Timer

func _physics_process(_delta):
	position += Direction*-30

func _ready():
	Test_Count = GLOBAL.Enemy_Count
	if get_tree().get_node_count_in_group("Enemies") > 0:
		while Test_Count > 0:
			if GLOBAL.Enemy_Location.has(Test_Count) and GLOBAL.Enemy_Location[Test_Count] != null:
				Test_Array.append(position-GLOBAL.Enemy_Location[Test_Count])
			Test_Count -= 1
		Test_Array.sort_custom(sort)
		if not Test_Array.is_empty():
			Direction = (Test_Array[0]).normalized()
		look_at(position+Direction)
		rotation_degrees += 270
		Test_Array = []
		Test_Count = 0

func _on_timer_timeout():
	queue_free()

func sort(a, b):
	if a[1] > b[1]:
		return true
	return false

func _on_area_entered(area):
	if area.is_in_group("Enemies"):
		timer.timeout.emit()
