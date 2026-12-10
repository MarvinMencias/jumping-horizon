extends Control

var click_Sfx = preload("res://musica y sonidos/sfx/click.wav")

func _enter_tree():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


func _on_Button_pressed():
	TRANSITION.cambio_escena("res://escenas/niveles/nivel 2.tscn")
	SONGS.get_node("sfx_click").stream = click_Sfx
	SONGS.get_node("sfx_click").play()

func _on_Button3_pressed():
	TRANSITION.cambio_escena("res://escenas/menu/menu.tscn")
	SONGS.get_node("sfx_click").stream = click_Sfx
	SONGS.get_node("sfx_click").play()

func _on_Button2_pressed():
	SONGS.get_node("sfx_click").stream = click_Sfx
	SONGS.get_node("sfx_click").play()
	$AnimationPlayer.play("escena")
	yield($AnimationPlayer, "animation_finished")
	get_tree().quit()
	
