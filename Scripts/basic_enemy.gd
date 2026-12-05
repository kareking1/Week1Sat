extends Area2D

var PlayerNode: CharacterBody2D
var angle: float = 0
var speed = 4
var damage = 2

func _ready() -> void:
	PlayerNode = get_node("../PlayerChar")

func _process(delta: float) -> void:
	angle = position.angle_to_point(PlayerNode.position)
	var movement_vector = Vector2.from_angle(angle)
	movement_vector.limit_length(speed)
	translate(movement_vector)

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage(damage)
		
