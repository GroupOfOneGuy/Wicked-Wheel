extends StaticBody2D

var Busy: bool = false
var water: PackedScene = load("res://Scenes/Things/water.tscn")

func _on_area_area_entered(area):
	if Busy:
		return
	if area.is_in_group("Fireballs"):
		Busy = true
		remove_from_group("Ice")
		var water_inst = water.instantiate()
		water_inst.position = position
		call_deferred("add_sibling",water_inst)
		queue_free()
