extends Area2D
var armor_bonus = 1

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("gain_armor"):
		body.gain_armor(armor_bonus)
		queue_free()
