extends Area2D

var sfx_puas = preload("res://musica y sonidos/sfx/puas.wav")

func _on_Area2D_body_entered(body):
	if body.name == "player":
		
		SONGS.get_node("sfx_objets").stream = sfx_puas
		SONGS.get_node("sfx_objets").play()
		VARS.disponible_coins = 0
		get_tree().reload_current_scene()
	
