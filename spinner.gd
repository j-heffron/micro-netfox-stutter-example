extends CharacterBody3D

func _physics_process(delta: float) -> void:
	rotate_z(4 * PI * delta)
