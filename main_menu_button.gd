extends Button

func _ready() -> void:
	pass


func _on_mainMenuButton_pressed() -> void:
	Global.lives = 3
	get_tree().change_scene_to_file("res://titlemenu.tscn")
