extends Area2D

var Water: PackedScene = load("res://Scenes/Things/water.tscn")

func _on_timer_timeout():
	var Water_Inst = Water.instantiate()
	Water_Inst.position = position
	add_sibling(Water_Inst)
	queue_free()
