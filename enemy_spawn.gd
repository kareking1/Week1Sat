extends CollisionShape2D

var spawn_timer = 0.0
var enemy = preload("res://basic_enemy.tscn")
var player
@onready var radius = $"."

func _ready() -> void:
	player = $"../../PlayerChar"

func _process(delta: float) -> void:
	global_position  = player.global_position
	spawn_timer += delta
	if spawn_timer >= 5:
		spawn_timer = 0.0
		var instance = enemy.instantiate()
		get_parent().add_child(instance)
		instance.position = get_random_point()
		

func get_random_point():
	var x = randi_range(radius.position.x, radius.position.x + radius.shape.size.x)
	var y = randi_range(radius.position.y, radius.position.y + radius.shape.size.y)
	var rand_point = $"..".global_position + Vector2(x,y)
	return rand_point
