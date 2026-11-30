
extends Node

var udp := PacketPeerUDP.new()

var receiver_ip: String = "127.0.0.1"
var receiver_port: int = 4242


func _ready() -> void:
	var result = udp.set_dest_address(receiver_ip, receiver_port)

	if result == OK:
		print("UDP sender ready!")
		send_controller_data({"test": "Hello from controller!"})
	else:
		print("UDP setup failed: ", result)


func send_controller_data(data: Dictionary) -> void:
	var json_text = JSON.stringify(data)
	var packet = json_text.to_utf8_buffer()

	var result = udp.put_packet(packet)

	if result == OK:
		print("Sent: ", json_text)
	else:
		print("UDP send failed: ", result)
