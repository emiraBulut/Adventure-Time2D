extends CharacterBody2D
const SPEED = 800
var direction = 1
const GRAVITY = 22
const BOUNCE = -300

func _ready() -> void:
	velocity.x = SPEED * direction
	
	
func _physics_process(delta: float) -> void:
	$Sprite2D.rotation_degrees += 25 * direction
	velocity.y += GRAVITY 
	
	if is_on_wall():
		queue_free()
		
	if is_on_floor():
		velocity.y = BOUNCE
	move_and_slide()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func _on_timer_timeout() -> void:
	$AudioStreamPlayer.play()
