extends basic_enemy

var shoot_cd = 0.2
var shoot_timer = 0.0
var projectile = preload("res://projectile.tscn")

func _ready():
	super()
	acceleration = 80
	speed = 100

func _process(delta: float) -> void:
	super(delta)
	shoot_timer += delta
	if shoot_timer >= shoot_cd:
		shoot_timer = 0.0
		var instance = projectile.instantiate()
		get_parent().add_child(instance)
		instance.position = $Marker2D.global_position
		instance.rotation = $Marker2D.global_rotation
		instance.is_enemy_proj = true
		instance.damage = 1
