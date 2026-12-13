extends Control


func _on_tutorial_pressed():
	get_tree().change_scene_to_file("res://Scenes/Levels/tutorial.tscn")

func _on_gabriel_fight_pressed():
	get_tree().change_scene_to_file("res://Scenes/Levels/gabriel_fight.tscn")
