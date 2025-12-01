class_name Projectile
extends Node2D

const speed : int = 100
@onready var ray_cast: RayCast2D = $RayCast2D

@export var is_pink_bullet : bool

@onready var player : Player = $"/root/Game/Player"

func _physics_process(delta: float) -> void:
	position += transform.x * speed * delta
	if is_pink_bullet == true:
		if ray_cast.is_colliding():
			var body = ray_cast.get_collider()
			if body == player:
				if body.invul == false:
					body.health -= 1
					_hit()
			else:
				_hit()

func _hit():
	queue_free()
