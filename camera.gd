class_name PlayerCamera extends Camera3D

var _sens_x: float = 1.0
var _sens_y: float = 1.0

func update_rotation(input: Vector2) -> Vector2: # 0.00174533 = 0.1 deg, 1.483 = 85 degrees
	var x: float = clampf((-input.y * _sens_y * 0.00174533) + rotation.x, -1.483, 1.483)
	var y: float = -input.x * _sens_x * 0.00174533 + rotation.y
	rotation = Vector3(x, y, 0)
	
	return Vector2(x, y)
