extends Node
var lives: int = 3
var max_lives: int = 3
var hud 


func lose_life():
	lives -= 1
	hud.load_hearts()
	if lives <= 0:
		get_tree().change_scene_to_file("res://game_over.tscn")
