extends CharacterBody2D

const SPEED = 10.0

#const JUMP_VELOCITY = -400.0

#var direction := 1  #
var initial_velocity = Vector2(10,0)



func _physics_process(delta: float) -> void:
	
	#move_and_slide()
	var collision=move_and_collide(Vector2(SPEED,0))
	if collision:
		var normal=velocity.bounce(collision.get_normal())
		print("NORMAL1: ",normal)
		velocity=velocity.length()*normal
		print("new velocity: ", velocity)









#func _physics_process(delta: float) -> void:
	### Add the gravity.
	##if not is_on_floor():
	#velocity += get_gravity() * delta
	#### Handle jump.
	###if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		###velocity.y = JUMP_VELOCITY
###
	#### Get the input direction and handle the movement/deceleration.
	#### As good practice, you should replace UI actions with custom gameplay actions.
	#var direction := Input.get_axis("ui_left", "ui_right")
	#if direction:
		#velocity.x = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
	#move_and_slide()
	
