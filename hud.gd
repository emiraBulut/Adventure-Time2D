extends CanvasLayer

var coins  = 0 


func _ready():
	tabelayi_guncelle()
	load_hearts()
	Global.hud = self
	

func _on_coin_collected() -> void:
	coins = coins + 1
	tabelayi_guncelle()
	if coins == 21:
		get_tree().change_scene_to_file("res://you_win.tscn")
	
func tabelayi_guncelle(): 
	
	$coins.text = str(coins)
	
func load_hearts():

	$heartsFull.size.x = 0
	$heartsEmpty.size.x = 0
	

	$heartsFull.size.x = Global.lives * 53
	$heartsEmpty.size.x = (Global.max_lives - Global.lives) * 53
	$heartsEmpty.position.x = $heartsFull.position.x + $heartsFull.size.x
