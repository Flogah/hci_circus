extends RigidBody3D

@export var max_speed:float = 5.0

func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	if linear_velocity.length() > max_speed:
		linear_velocity = linear_velocity.normalized() * max_speed
