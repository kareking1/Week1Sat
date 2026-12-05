extends basic_enemy

var shoot_cd = 0.8
var shoot_timer = 0.0

func _process(delta: float) -> void:
	super(delta)
	shoot_timer += delta
	if shoot_timer >= shoot_cd:
		shoot_timer = 0.0
		
