class_name PlayerInput extends Node

var movement: Vector2 = Vector2.ZERO
var look: Vector2 = Vector2.ZERO
var jump: bool = false

var _framewise_mouse: Vector2 = Vector2.ZERO

func _ready() -> void:
	NetworkTime.before_tick_loop.connect(_gather)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		_framewise_mouse += event.relative

func _gather() -> void:
	if not is_multiplayer_authority():
		return
	
	movement = Vector2(
		Input.get_axis("left", "right"),
		Input.get_axis("forward", "backward")
	)	
	jump = Input.is_action_pressed("jump")

func pull_mouse() -> Vector2:
	var store: Vector2 = _framewise_mouse
	_framewise_mouse = Vector2.ZERO
	return store

func _physics_process(_delta: float) -> void:
	if ! Session.use_netfox:
		_gather()
