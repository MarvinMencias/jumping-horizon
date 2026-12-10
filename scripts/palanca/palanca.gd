extends Area2D



func _on_Area2D_body_entered(body):
	
	if body.name == "player":
		
		if VARS.puerta == 1:
			$AnimatedSprite.play("palanca_2")
			yield($AnimatedSprite, "animation_finished")
			
			VARS.puerta = 2
			print("=================================================")
			print("DETALLES DE LA PUERTA")
			print("Puerta activada, numero de puerta = ", VARS.puerta)
			print("=================================================")
			
		elif VARS.puerta == 3:
			$AnimatedSprite.play("palanca_2")
			yield($AnimatedSprite, "animation_finished")
			VARS.puerta = 4
			print("=================================================")
			print("DETALLES DE LA PUERTA")
			print("Puerta activada, numero de puerta = ", VARS.puerta)
			print("=================================================")
			
		elif VARS.puerta == 5:
			$AnimatedSprite.play("palanca_2")
			yield($AnimatedSprite, "animation_finished")
			VARS.puerta = 6
			print("=================================================")
			print("DETALLES DE LA PUERTA")
			print("Puerta activada, numero de puerta = ", VARS.puerta)
			print("=================================================")
		elif VARS.puerta == 7:
			$AnimatedSprite.play("palanca_2")
			yield($AnimatedSprite, "animation_finished")
			VARS.puerta = 8
			print("=================================================")
			print("DETALLES DE LA PUERTA")
			print("Puerta activada, numero de puerta = ", VARS.puerta)
			print("=================================================")
		elif VARS.puerta == 8:
			$AnimatedSprite.play("palanca_2")
			yield($AnimatedSprite, "animation_finished")
			VARS.puerta = 9
			print("=================================================")
			print("DETALLES DE LA PUERTA")
			print("Puerta activada, numero de puerta = ", VARS.puerta)
			print("=================================================")
		elif VARS.puerta == 10:
			$AnimatedSprite.play("palanca_2")
			yield($AnimatedSprite, "animation_finished")
			VARS.puerta = 11
			print("=================================================")
			print("DETALLES DE LA PUERTA")
			print("Puerta activada, numero de puerta = ", VARS.puerta)
			print("=================================================")
		elif VARS.puerta == 11:
			$AnimatedSprite.play("palanca_2")
			yield($AnimatedSprite, "animation_finished")
			VARS.puerta = 12
			print("=================================================")
			print("DETALLES DE LA PUERTA")
			print("Puerta activada, numero de puerta = ", VARS.puerta)
			print("=================================================")
		elif VARS.puerta == 13:
			$AnimatedSprite.play("palanca_2")
			yield($AnimatedSprite, "animation_finished")
			VARS.puerta = 14
			print("=================================================")
			print("DETALLES DE LA PUERTA")
			print("Puerta activada, numero de puerta = ", VARS.puerta)
			print("=================================================")
		elif VARS.puerta == 14:
			$AnimatedSprite.play("palanca_2")
			yield($AnimatedSprite, "animation_finished")
			VARS.puerta = 15
			print("=================================================")
			print("DETALLES DE LA PUERTA")
			print("Puerta activada, numero de puerta = ", VARS.puerta)
			print("=================================================")
		
		
			
