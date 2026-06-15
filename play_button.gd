extends Button


func _on_PlayButton_pressed() -> void:
	Global.lives = 3
	get_tree().change_scene_to_file("res://level_1.tscn")
