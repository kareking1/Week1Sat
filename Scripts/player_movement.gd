extends CharacterBody2D

@export var acceleration = 50
@export var top_speed = 200
@export var max_health = 10
var current_health = max_health
@export var max_armor = 5
var current_armor = 0
var friction = 1.3
var projectile = preload("res://projectile.tscn")

func _ready() -> void:
	pass
	
func _physics_process(delta: float) -> void:
	var finalMovement: Vector2
	finalMovement = Vector2(Input.get_axis("move_left", "move_right") ,Input.get_axis("move_up", "move_down"))
	var no_input = finalMovement.length() == 0
	finalMovement = finalMovement.normalized()
	finalMovement *= acceleration
	velocity += finalMovement
	if velocity.length() > top_speed: velocity = velocity.limit_length(top_speed)
	if no_input: velocity /= Vector2(friction, friction)
	move_and_slide()
	look_at(get_global_mouse_position())

func take_damage(amount: int):
	if current_armor:
		var diff = current_armor - amount
		var amount_left = 0
		if diff < 0:
			amount_left = -diff
			current_armor = 0
		else: current_armor -= amount
		if amount_left: current_health -= amount_left
	else:
		current_health -= amount
	print(current_armor)
	print(current_health)
	if current_health <= 0: get_tree().reload_current_scene()

func gain_armor(amount: int):
	current_armor += amount
	print(current_armor)
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("shoot"):
		var instance = projectile.instantiate()
		get_parent().add_child(instance)
		instance.position = $Marker2D.global_position
		instance.rotation = $Marker2D.global_rotation
