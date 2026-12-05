extends Area2D
class_name  basic_enemy

var PlayerNode: CharacterBody2D
var angle: float = 0
var speed = 2
var damage = 2
var health = 7
var TargetsInRange = []
var damage_cooldown = 0.5
var cooldown_timer = 0

func _ready() -> void:
	PlayerNode = get_node("../PlayerChar")

func _process(delta: float) -> void:
	angle = position.angle_to_point(PlayerNode.position)
	var movement_vector = Vector2.from_angle(angle)
	look_at(movement_vector)
	movement_vector.limit_length(speed)
	translate(movement_vector)
	cooldown_timer += delta
	if cooldown_timer >= damage_cooldown:
		for target in TargetsInRange:
			target.take_damage(damage)
		cooldown_timer = 0

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage(damage)
		if not TargetsInRange.has(body): TargetsInRange.append(body)

func _on_body_exited(body: Node2D) -> void:
	if TargetsInRange.has(body):
		TargetsInRange.pop_at(TargetsInRange.find(body))

func take_damage(amount: int):
	health -= amount
	if health <= 0: queue_free()
