
extends Button

@export var button_name: String = "A"

@onready var network_manager = get_node("/root/Main/NetworkManager")


func _ready() -> void:
	button_down.connect(_on_button_down)
	button_up.connect(_on_button_up)


func _on_button_down() -> void:
	print("Button ", button_name, " pressed!")

	network_manager.send_controller_data({
		"type": "button",
		"button": button_name,
		"pressed": true
	})


func _on_button_up() -> void:
	print("Button ", button_name, " released!")

	network_manager.send_controller_data({
		"type": "button",
		"button": button_name,
		"pressed": false
	})
