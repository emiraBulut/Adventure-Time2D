extends Area2D
func _ready() -> void:
	$AnimatedSprite2D.play("spin")
signal coin_collected

func _on_body_entered(body: Node2D) -> void:
	
	$AnimationPlayer.play("bounce")
	emit_signal("coin_collected")
	set_collision_mask_value(0,false)
	$SoundCoinCollect.play()
	


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
	
