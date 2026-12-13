extends Area2D

var Ice: PackedScene = preload("res://Scenes/Things/ice.tscn")
var Busy: bool = false
var Lightning_Water: PackedScene = preload("res://Scenes/Things/lightning_water.tscn")
@onready var timer: Timer = $Timer
var although: bool = false

func _on_area_entered(area):
	if Busy:
		return
	if although:
		if area.is_in_group("Ice"):
			Busy = true
			var Ice_Inst = Ice.instantiate()
			Ice_Inst.position = position
			call_deferred("add_sibling",Ice_Inst)
			queue_free()
	if area.is_in_group("Electric") or area.is_in_group("Lightnings"):
		Busy = true
		var Lightning_Water_Inst = Lightning_Water.instantiate()
		Lightning_Water_Inst.position = position
		call_deferred("add_sibling",Lightning_Water_Inst)
		queue_free()

func _on_timer_timeout():
	although = true
