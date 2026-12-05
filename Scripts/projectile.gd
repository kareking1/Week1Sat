extends Area2D

var damage = 3
var speed = 300.0

func _physics_process(delta: float) -> void:
	var direction = Vector2.RIGHT.rotated(rotation)
	position += direction * speed * delta

func _on_area_entered(area: Area2D) -> void:
	print("entered")
	if area.is_in_group("Enemy"):
		area.take_damage(damage)
