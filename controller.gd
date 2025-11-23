class_name Player extends Node

var speed: float = 5.0
var jump_speed: float = 4.8

@onready var camera: Camera3D = $Camera
@onready var actor: Actor = $Actor
@onready var input: PlayerInput = $Input
@onready var rollback: RollbackSynchronizer = $RollbackSynchronizer
@onready var interp: TickInterpolator = $TickInterpolator

func _ready() -> void:
	match Session.interpolation_mode:
		0:
			actor.physics_interpolation_mode = Node.PHYSICS_INTERPOLATION_MODE_OFF
			interp.enabled = false
		1:
			actor.physics_interpolation_mode = Node.PHYSICS_INTERPOLATION_MODE_ON
			interp.enabled = false
		2:
			actor.physics_interpolation_mode = Node.PHYSICS_INTERPOLATION_MODE_ON
			interp.enabled = true
		3:
			actor.physics_interpolation_mode = Node.PHYSICS_INTERPOLATION_MODE_OFF
			interp.enabled = true
	
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	set_multiplayer_authority(1) # Actual peer ID would be utilized for input, camera nodes if properly multiplayer
	input.set_multiplayer_authority(1)
	actor.set_multiplayer_authority(1)
	camera.set_multiplayer_authority(1)
	await get_tree().process_frame
	rollback.process_settings()

func _rollback_tick(delta: float, _tick: int, _is_fresh: bool) -> void:
	actor.update_rotation(input.look)
	actor.velocity = actor.movement(delta, input.movement, input.jump, speed, jump_speed)
	
	actor.velocity *= NetworkTime.physics_factor
	actor.move_and_slide()
	actor.velocity /= NetworkTime.physics_factor

func _physics_process(delta: float) -> void:
	if ! Session.use_netfox:
		actor.update_rotation(input.look)
		actor.velocity = actor.movement(delta, input.movement, input.jump, speed, jump_speed)
		
		actor.velocity *= NetworkTime.physics_factor
		actor.move_and_slide()
		actor.velocity /= NetworkTime.physics_factor

func _process(_delta: float) -> void:
	if Session.first_person:
		input.look = camera.update_rotation(input.pull_mouse())
		camera.transform.origin = actor.viewport.get_global_transform_interpolated().origin
