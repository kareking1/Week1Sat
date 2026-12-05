extends CharacterBody2D

@export var acceleration = 50
@export var top_speed = 200
@export var max_health = 10
var current_health = max_health
@export var max_armor = 5
var current_armor = 0
var friction = 1.3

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
	self.look_at(get_global_mouse_position())
