extends CanvasLayer

onready var anim: AnimationPlayer = $AnimationPlayer

func cambio_escena(Path):
	
	layer = 1
	
	anim.play("fade")
	
	
	yield(anim, "animation_finished")
	
	

	get_tree().change_scene(Path)
	
	anim.play_backwards("fade")
	
	
	yield(anim, "animation_finished")
	
	layer = - 1
	
func _ready():
	
	layer = - 1
