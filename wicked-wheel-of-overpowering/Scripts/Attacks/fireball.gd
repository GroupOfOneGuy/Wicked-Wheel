extends Area2D

func _physics_process(_delta):
	position += Vector2(0,-10).rotated(rotation)
	if is_in_group("Enemy Attack"):
		$"Heal Area".add_to_group("Enemy Attack")

func _on_death_timer_timeout():
	queue_free()
