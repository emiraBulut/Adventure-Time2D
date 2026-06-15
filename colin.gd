extends CharacterBody2D

const SPEED = 180.0
const RUNSPEED = 400
const JUMPFORCE = -1000.0
const GRAVITY = 32.0 
var direction = 1
const FIREBALL = preload("res://fireball.tscn")
var coins = 0
var hurt := 0

enum States { AIR = 1, FLOOR,}
var state = States.AIR

func _physics_process(_delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITY
		
	match state:
		States.AIR:
			if is_on_floor():
				state = States.FLOOR
			else:
				$Sprite2D.play("air")
			
			if Input.is_action_pressed("right"):
				velocity.x = move_toward(velocity.x, SPEED, SPEED * 0.1)
				$Sprite2D.flip_h = false
			elif Input.is_action_pressed("left"):
				velocity.x = move_toward(velocity.x, -SPEED, SPEED * 0.1)
				$Sprite2D.flip_h = true
			else:
				velocity.x = move_toward(velocity.x, 0, SPEED * 0.05)

		States.FLOOR:
			if not is_on_floor():
				state = States.AIR
			
			if Input.is_action_pressed("run") and not Input.is_action_pressed("right") and not Input.is_action_pressed("left"):
				$Sprite2D.set_speed_scale(1.8)
				$Sprite2D.play("walk")
				if $Sprite2D.flip_h == true:
					velocity.x = -RUNSPEED
				else:
					velocity.x = RUNSPEED
					

			elif Input.is_action_pressed("right"):
				velocity.x = SPEED
				$Sprite2D.set_speed_scale(1.0)
				$Sprite2D.play("walk")
				$Sprite2D.flip_h = false
				
			elif Input.is_action_pressed("left"):
				velocity.x = -SPEED
				$Sprite2D.set_speed_scale(1.0)
				$Sprite2D.play("walk")
				$Sprite2D.flip_h = true
				
			else:
				velocity.x = move_toward(velocity.x, 0, SPEED * 0.2)
				$Sprite2D.play("idle")

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMPFORCE
		if has_node("soundjump"):
			$soundjump.play()
		state = States.AIR
		




	move_and_slide()
	fire()


func fire():
	if Input.is_action_just_pressed("fire"):
		var f = FIREBALL.instantiate()
		
		if $Sprite2D.flip_h == true:
			f.direction = -1
		else:
			f.direction = 1
			
		f.global_position = $Sprite2D.global_position
		get_parent().add_child(f)

func _on_fallzone_body_entered(_body: Node2D) -> void:
	get_tree().change_scene_to_file("res://game_over.tscn")

func bounce():
	velocity.y = JUMPFORCE * 0.7

func ouch(enemyposx):
	Global.lose_life()

	velocity.y = JUMPFORCE * 0.1
	
	if position.x < enemyposx:
		velocity.x = -800
	elif position.x > enemyposx:
		velocity.x = 800
		
	Input.action_release("left")
	Input.action_release("right")
	
	$Timer.start()
	set_collision_layer_value(1, false)
	hurt = 20
	
	while hurt > 0:
		await Engine.get_main_loop().create_timer(0.05).timeout
		hurt -= 1
		if hurt % 2 == 0:
			set_modulate(Color(10, 10, 10, 0.9))
		else:
			set_modulate(Color(1, 1, 1, 1))

	set_modulate(Color(1, 1, 1, 1))
	set_collision_layer_value(1, true)
