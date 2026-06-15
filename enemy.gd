extends CharacterBody2D

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
@export var direction = 1
@export var speed = 50
@export var detects_cliffs = true

func _ready() -> void:
	$floor_checker.position.x = ($CollisionShape2D.shape.size.x / 2) * direction
	$AnimatedSprite2D.play("crawl")
	$floor_checker.enabled = detects_cliffs
	if detects_cliffs:
		set_modulate(Color(1.2, 0.5, 1))

func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		velocity.y = 0
		
	if is_on_wall() or not $floor_checker.is_colliding() and detects_cliffs and is_on_floor():
		direction = direction * -1
		$AnimatedSprite2D.flip_h = not $AnimatedSprite2D.flip_h
		$floor_checker.position.x = ($CollisionShape2D.shape.size.x / 2) * direction
		
	velocity.x = speed * direction
	
	move_and_slide()


func _on_top_cehecker_body_entered(body: Node2D) -> void:
	$soundSquashed.play()
	$AnimatedSprite2D.play("squashed")
	speed = 0
	set_collision_layer_value(5, false)
	set_collision_mask_value(1, false)
	$top_cehecker.set_collision_layer_value(5, false)
	$top_cehecker.set_collision_mask_value(1, false)
	$sides_checker.set_collision_layer_value(5, false)
	$sides_checker.set_collision_mask_value(1, false)
	$Timer.start()
	body.bounce()
	await $soundSquashed.finished
	queue_free()


func _on_sides_checker_body_entered(body: Node2D) -> void:
	if body.get_collision_layer() == 1:
		body.ouch(position.x)
	elif body.get_collision_layer() == 32:
		body.queue_free()
		queue_free()


func _on_timer_timeout() -> void:
	queue_free()
