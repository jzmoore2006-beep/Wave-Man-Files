class_name Enemy
extends CharacterBody2D

@export var speed = 35
@export var health = 3

@onready var player : Player = $"/root/Game/Player"
@onready var nav_agent : NavigationAgent2D = $NavigationAgent2D
@onready var ray_point: Node2D = $RayPoint
@onready var ray_cast: RayCast2D = $RayPoint/RayCast2D
@onready var shoot_timer: Timer = $Shoot_Timer
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

@export var min_distance_to_shoot = 150
@export var max_distance_to_shoot = 170

var distance_to_player : int

var can_shoot : bool = true

var moving : bool = false

const bullet : PackedScene = preload("res://Scenes/pink_bullet.tscn")

func _physics_process(delta: float) -> void:
	if is_instance_valid(player):
		var direction = to_local(nav_agent.get_next_path_position()).normalized()
		ray_point.look_at(player.global_position)
		if ray_cast.get_collider() == player:
			velocity *= 0
			if can_shoot == true:
				can_shoot = false
				shoot_timer.start()
			moving = false
		else:
			velocity = direction * speed
			moving = true
		
		move_and_slide()
		
		#Handle animation
		if moving == false:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("walking")
		
		#Flip Sprite
		if player.global_position.x > global_position.x:
			animated_sprite.flip_h = true
		elif player.global_position.x < global_position.x:
			animated_sprite.flip_h = false
		
		#handle health and death
		if health <= 0:
			_delete_self()

func _set_target_to_player():
	nav_agent.target_position = player.global_position

func _on_path_timer_timeout() -> void:
	if is_instance_valid(player):
		_set_target_to_player()

func _on_shoot_timer_timeout() -> void:
	_shoot_bullet()

func _shoot_bullet():
	can_shoot = true
	var bullet_instance = bullet.instantiate()
	get_tree().root.add_child(bullet_instance)
	bullet_instance.global_position = global_position
	bullet_instance.rotation = ray_point.rotation

func _delete_self():
	queue_free()
