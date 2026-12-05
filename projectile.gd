extends Area2D

var speed = 100.0
var is_enemy_proj = false

func _physics_process(delta: float) -> void:
	var direction = Vector2.RIGHT.rotated(rotation)
	position += direction * speed * delta






func _on_area_entered(area: Area2D) -> void:
	print("entered")
	if !is_enemy_proj:
		if area.is_in_group("Enemy"):
			area.queue_free()
	else:
		if area.is_in_group("Player"):
			area.take_damage(1)
