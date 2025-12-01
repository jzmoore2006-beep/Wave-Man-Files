class_name Player
extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var strum_cooldown: Timer = $Strum_Cooldown
@onready var dash_cooldown: Timer = $Dash_Cooldown

@export var speed = 400
@export var dash_speed_mult = 2
@export var strum_speed_mult = 0.35

@export var health = 5

var input_direction

@export var dashing : bool = false
@export var strumming : bool = false
@export var reflecting : bool = false
@export var invul : bool = false

@export var can_dash : bool = true
@export var can_strum : bool = true

const wave_bullet : PackedScene = preload("res://Scenes/wave_bullet.tscn")

func get_input():
	input_direction = Input.get_vector("left", "right", "up", "down")
	if dashing == true:
		velocity = input_direction * speed * dash_speed_mult
	elif strumming == true:
		velocity = input_direction * speed * strum_speed_mult
	else:
		velocity = input_direction * speed

func _physics_process(delta):
	get_input()
	move_and_slide()
	_handle_movement_animations()
	_handle_actions()
	
	if health <= 0:
		Global.player_dead = true
		Global._restart_all()

func _handle_movement_animations():
	if dashing == false and strumming == false and reflecting == false:
		if input_direction == Vector2(0, 0):
			animated_sprite.play("Idle")
		else:
			animated_sprite.play("Moving")
	
	#Flip Sprite
	if global_position.x > get_global_mouse_position().x:
		animated_sprite.flip_h = true
	elif global_position.x < get_global_mouse_position().x:
		animated_sprite.flip_h = false

func _shoot_wave_bullet():
	var wave_bullet_instance = wave_bullet.instantiate()
	get_tree().root.add_child(wave_bullet_instance)
	wave_bullet_instance.global_position = self.global_position
	wave_bullet_instance.look_at(get_global_mouse_position())

func _handle_actions():
	if Input.is_action_just_pressed("dash") and can_dash == true and strumming == false:
		animation_player.play("dash")
		can_dash = false
		dash_cooldown.start()
	
	if Input.is_action_just_pressed("strum") and can_strum == true and dashing == false:
		animation_player.play("strum")
		can_strum = false
		strum_cooldown.start()


func _on_strum_cooldown_timeout() -> void:
	can_strum = true


func _on_dash_cooldown_timeout() -> void:
	can_dash = true
