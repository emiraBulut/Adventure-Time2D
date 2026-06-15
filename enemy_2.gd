extends CharacterBody2D

var speed = 50
var direction = -1

func _ready() -> void:
	$AnimatedSprite2D.play("war")

func _physics_process(delta: float) -> void:

	move_and_slide()
	

	if is_on_wall():
		direction = direction * -1
		$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h


# Hem gövdeleri algılayan body fonksiyonunu hem de area fonksiyonunu güncelliyoruz:

func _on_hitbox_body_entered(body: Node2D) -> void:
	# to_lower() ekleyerek harf büyük de olsa küçük de olsa eşleşmesini sağlıyoruz
	if "colin" in body.name.to_lower():
		body.ouch(position.x)
	elif "fireball" in body.name.to_lower():
		body.queue_free()
		queue_free()

func _on_hitbox_area_entered(area: Area2D) -> void:
	if "fireball" in area.name.to_lower():
		area.queue_free()
		queue_free()
