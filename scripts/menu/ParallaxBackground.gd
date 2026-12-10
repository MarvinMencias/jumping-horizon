extends ParallaxBackground
var vec = Vector2(0, 1)
var speed = 85

func _physics_process(delta):
	scroll_base_offset += vec * speed * delta
