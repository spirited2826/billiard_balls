extends CharacterBody2D
const SPEED = 300.0


func _ready() -> void:
	velocity = Vector2(SPEED,1)
	print("initial_velocity:", velocity)
	#move_and_slide()
	
func _physics_process(delta: float) -> void:
	var collision := move_and_collide(velocity * delta)
	if collision:
		print("old velocity: ", velocity)
		var normal = velocity.bounce(collision.get_normal())
		print("NORMAL2: ",normal)
		velocity=velocity-2*(velocity*normal)*normal
		print("new velocity: ", velocity)
