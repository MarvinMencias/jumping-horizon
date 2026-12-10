extends Area2D

var sfx_coin = preload("res://musica y sonidos/sfx/coin.wav")


func _on_Area2D_body_entered(body):
	
	if VARS.disponible_coins == 0:
		if body.name == "player":
			SONGS.get_node("sfx_objets").stream = sfx_coin
			SONGS.get_node("sfx_objets").play()
			VARS.disponible_coins = 1
			print("Disponibilidad =", VARS.disponible_coins)
			$AnimatedSprite.play("coin_2")
			yield($AnimatedSprite, "animation_finished")
			VARS.disponible_coins = 0
			VARS.coins_levels += 1
			queue_free()
			print("cantidad de monedas: ", VARS.coins_levels)
