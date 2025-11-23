class_name Actor extends CharacterBody3D

### Elements
@onready var viewport: Node3D = $PhysicsView
@onready var collider: CollisionShape3D = $Collider

### Parameters
var _gravity: float = 9.8

func movement(delta: float, horizontal: Vector2, jump: bool, speed: float, jump_speed: float) -> Vector3:
	var store: Vector3 = (basis * Vector3(horizontal.x, 0, horizontal.y)).normalized() * speed
	if is_on_floor():
		if jump:
			store.y = jump_speed
	else:
		store.y = velocity.y - (_gravity * delta)
	return store

func viewport_position() -> Vector3:
	return viewport.global_position

func update_rotation(angle: Vector2) -> void:
	rotation.y = angle.y
	viewport.rotation.x = angle.x
