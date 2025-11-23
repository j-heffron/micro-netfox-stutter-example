extends Node

### Testing Variables

const use_netfox: bool = true
const interpolation_mode: int = 1 	# 0 = none, 1 = physics, 2 physics + TickInterpolator, 3 = TickInterpolator
const first_person: bool = false

### Standard

const HOST_PORT: int = 50000 # Will be replaced later
const HOST_ADDRESS: String = "127.0.0.1"

func host() -> void:
	var peer: ENetMultiplayerPeer = ENetMultiplayerPeer.new()
	peer.create_server(HOST_PORT)
	
	multiplayer.multiplayer_peer = peer
	multiplayer.peer_connected.connect(_add_peer)
	multiplayer.peer_disconnected.connect(_remove_peer)

func _add_peer(_id: int) -> void:
	pass

func _remove_peer(_id: int) -> void:
	pass

func join(address: String, port: int) -> void:
	var peer: ENetMultiplayerPeer = ENetMultiplayerPeer.new()
	peer.create_client(address, port)
	multiplayer.multiplayer_peer = peer

func _ready() -> void:	
	if use_netfox: 
		host()
