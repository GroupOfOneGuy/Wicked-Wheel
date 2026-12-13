extends Area2D

var rot: int
var pos: int

func _physics_process(_delta):
	if is_in_group("Straight") or is_in_group("Rotating"):
		position += Vector2(0,10).rotated(rotation)
	if is_in_group("Direct"):
		position += Vector2(0,40).rotated(rotation)
	if is_in_group("Rotating"):
		if rot == 1:
			rotation_degrees += 1
		if rot == 2:
			rotation_degrees -= 1

func _ready():
	if is_in_group("Straight"):
		look_at(GLOBAL.Player_Location)
		rotation_degrees -= (90+randi_range(-35,35))
	if is_in_group("Rotating"):
		rot = randi_range(1,2)
		pos = randi_range(1,8)
		if pos == 1:
			position.x -= 300
			rotation_degrees = 90
		if pos == 2:
			position.x -= 150
			rotation_degrees = 90
		if pos == 3:
			position.x += 300
			rotation_degrees = 270
		if pos == 4:
			position.x += 150
			rotation_degrees = 270
		if pos == 5:
			position.y -= 300
			rotation_degrees = 180
		if pos == 6:
			position.y -= 150
			rotation_degrees = 180
		if pos == 7:
			position.y += 300
			rotation_degrees = 0
		if pos == 8:
			position.y += 150
			rotation_degrees = 0

func _on_area_entered(area):
	if area.is_in_group("Ice") and not area.is_in_group("Enemy Attack"):
		queue_free()

func _on_death_timer_timeout():
	queue_free()
