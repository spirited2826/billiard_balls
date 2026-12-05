extends CharacterBody2D
const SPEED = 200.0


func _ready() -> void:
	velocity = Vector2(SPEED,1)
	print("initial_velocity:", velocity)
	#move_and_slide()
	
func _physics_process(delta: float) -> void:
	var collision := move_and_collide(velocity * delta)
	if collision:
		print("old velocity: ", velocity)
		velocity = velocity.bounce(collision.get_normal())
		
		#velocity=(velocity-2*(velocity*normal)*normal)/100000
		print("new velocity: ", velocity)
