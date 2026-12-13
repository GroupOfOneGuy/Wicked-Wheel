extends Node2D

var a: int = 1

func _physics_process(_delta):
	a = get_tree().get_node_count_in_group("Enemies")
	if a < 1:
		$Label.show()
