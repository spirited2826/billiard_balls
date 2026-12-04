extends StaticBody2D

# No physics code needed for a truly static body.
# It handles collisions automatically.
func _ready() -> void:
	var mat := PhysicsMaterial.new()
	mat.bounce = 1.0
	mat.friction = 0.0
	physics_material_override = mat


func _on_body_entered(body):
	#Example: Detect when a KinematicBody2D or RigidBody2D hits this static body
	print("Collided with: " + body.name)
	body.hit()
