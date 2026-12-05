extends Area2D
class_name basic_enemy

var PlayerNode: CharacterBody2D
var angle: float = 0
var speed = 325
var acceleration = 450
var damage = 2
var health = 7
var TargetsInRange = []
var damage_cooldown = 0.5
var cooldown_timer = 0
var velocity = Vector2(0,0)

func _ready() -> void:
	PlayerNode = get_node("/root/Node2D/PlayerChar")

func _process(delta: float) -> void:
	PlayerNode = get_node(str(get_tree().root.get_path())+"/Node2D/PlayerChar")
	if PlayerNode:
		angle = position.angle_to_point(PlayerNode.position)
		rotation = angle
		var target_velocity = Vector2.RIGHT.rotated(angle) * speed
		velocity = velocity.move_toward(target_velocity, acceleration * delta)
		translate(velocity * delta)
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

func take_damage(amount:int):
	health -= amount
	if health <= 0: queue_free()
