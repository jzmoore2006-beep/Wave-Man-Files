class_name Hurtzone
extends Area2D

@export var scan_for_hit : bool

func _on_body_entered(body: Node2D) -> void:
	if scan_for_hit == true:
		if body is Player:
			if body.invul == false:
				get_parent()._hit()
		else:
			get_parent()._hit()
	
	if body is Player:
		if body.invul == false:
			body.health -= 1 
			print(body.health)
	
	if body is Enemy:
		body.health -= 1 
		print(body.health)
