extends Area2D

@onready var label = $Label
func _ready() -> void:
	if label:
		label.visible = false


func _on_body_entered(body: Node) -> void:
	if body.name == "player":
		if label:
			label.visible = true
		if Input.is_action_pressed("move_right"):
			print("clicked")

func _on_body_exited(body: Node) -> void:
	if body.name == "player":
		if label:
			label.visible = false

   
