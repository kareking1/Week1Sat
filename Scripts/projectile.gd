extends Area2D

var damage = 3
var speed = 300.0
var pierce_cap = 3
var current_pierce = 0
var is_enemy_proj = false

func _physics_process(delta: float) -> void:
	var direction = Vector2.RIGHT.rotated(rotation)
	position += direction * speed * delta

func _on_area_entered(area: Area2D) -> void:
	if !is_enemy_proj:
		if area.is_in_group("Enemy"):
			area.take_damage(damage)
			current_pierce += 1
			if current_pierce >= pierce_cap: queue_free()
	else:
		if area.is_in_group("Player"):
			area.take_damage(1)
		
