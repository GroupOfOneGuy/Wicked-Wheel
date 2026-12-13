extends Area2D

func _physics_process(_delta):
	position += Vector2(0,-20).rotated(rotation)

func _on_death_timer_timeout():
	queue_free()
