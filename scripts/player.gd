extends CharacterBody2D


var SPEED = 60.0
var last_direction := Vector2(1,0)


func _physics_process(delta):
	
	var direction := Input.get_vector("move_left","mover_right","move_up","move_down")
	velocity = direction* SPEED

	move_and_slide()
	if direction.length()> 0:
		last_direction = direction
		play_walk_animation(direction)
	else:
		play_idle_animation(last_direction)
		
func play_walk_animation(direction):
	if direction.x<0:
		$AnimatedSprite2D.play("walk_left")
	else:
		$AnimatedSprite2D.play("walk")
	
func play_idle_animation(direction):
	if direction.x<0:
		$AnimatedSprite2D.play("idle_left")
	else:
		$AnimatedSprite2D.play("idle")
	
		
	
