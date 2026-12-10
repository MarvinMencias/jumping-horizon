extends Area2D

var sfx_puerta = preload("res://musica y sonidos/sfx/puerta.wav")

signal puerta_activa


func _on_Area2D_body_entered(body):
	
	if body.name == "player":
		if VARS.puerta == 2:
			TRANSITION.cambio_escena("res://escenas/niveles/nivel 2.tscn")
			print("=================================================")
			print("Puerta desactivada, valor = ", VARS.puerta)
			print("=================================================")
			SONGS.get_node("sfx_puerta").stream = sfx_puerta
			SONGS.get_node("sfx_puerta").play()
			VARS.puerta = 0
			
		elif VARS.puerta == 4:
			TRANSITION.cambio_escena("res://escenas/niveles/nivel 3.tscn")
			print("=================================================")
			print("Puerta desactivada, valor = ", VARS.puerta)
			print("=================================================")
			SONGS.get_node("sfx_puerta").stream = sfx_puerta
			SONGS.get_node("sfx_puerta").play()
			VARS.puerta = 0
			
		elif VARS.puerta == 6:
			TRANSITION.cambio_escena("res://escenas/niveles/nivel 4.tscn")
			print("=================================================")
			print("Puerta desactivada, valor = ", VARS.puerta)
			print("=================================================")
			SONGS.get_node("sfx_puerta").stream = sfx_puerta
			SONGS.get_node("sfx_puerta").play()
			VARS.puerta = 0
		
		elif VARS.puerta == 9:
			TRANSITION.cambio_escena("res://escenas/niveles/nivel 5.tscn")
			print("=================================================")
			print("Puerta desactivada, valor = ", VARS.puerta)
			print("=================================================")
			SONGS.get_node("sfx_puerta").stream = sfx_puerta
			SONGS.get_node("sfx_puerta").play()
			VARS.puerta = 0
		
		elif VARS.puerta == 12:
			TRANSITION.cambio_escena("res://escenas/niveles/nivel 6.tscn")
			print("=================================================")
			print("Puerta desactivada, valor = ", VARS.puerta)
			print("=================================================")
			SONGS.get_node("sfx_puerta").stream = sfx_puerta
			SONGS.get_node("sfx_puerta").play()
			VARS.puerta = 0
		elif VARS.puerta == 15:
			TRANSITION.cambio_escena("res://escenas/fin/fin.tscn")
			print("=================================================")
			print("Puerta desactivada, valor = ", VARS.puerta)
			print("=================================================")
			SONGS.get_node("sfx_puerta").stream = sfx_puerta
			SONGS.get_node("sfx_puerta").play()
			VARS.puerta = 0

func _on_Area2D_puerta_activa():
	$CollisionShape2D.disabled = false
	$AnimatedSprite.play("puerta_2")
	print("La puerta esta activa")


func _on_Timer_timeout():
	if VARS.puerta == 2:
		$Timer.queue_free()
		emit_signal("puerta_activa")
		print("Puerta Abierta")
		
	elif VARS.puerta == 4:
		$Timer.queue_free()
		emit_signal("puerta_activa")
		print("Puerta Abierta")
		
	elif VARS.puerta == 6:
		$Timer.queue_free()
		emit_signal("puerta_activa")
		print("Puerta Abierta")
		
	elif VARS.puerta == 9:
		$Timer.queue_free()
		emit_signal("puerta_activa")
		print("Puerta Abierta")
	
	elif VARS.puerta == 12:
		$Timer.queue_free()
		emit_signal("puerta_activa")
		print("Puerta Abierta")
	
	elif VARS.puerta == 15:
		$Timer.queue_free()
		emit_signal("puerta_activa")
		print("Puerta Abierta")
	
	else:
		$Timer.start()
