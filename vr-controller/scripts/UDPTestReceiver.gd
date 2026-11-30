
extends Node

var udp := PacketPeerUDP.new()


func _ready() -> void:
	var result = udp.bind(4242, "127.0.0.1")

	if result == OK:
		print("UDP receiver listening on port 4242!")
	else:
		print("UDP receiver failed: ", result)


func _process(_delta: float) -> void:
	while udp.get_available_packet_count() > 0:
		var packet = udp.get_packet()
		var message = packet.get_string_from_utf8()

		print("Received: ", message)
