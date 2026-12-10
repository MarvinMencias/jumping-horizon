extends Control
var click_Sfx = preload("res://musica y sonidos/sfx/click.wav")
var melodia = 1

func _ready():
	$AnimationPlayer.play("color")
	yield($AnimationPlayer, "animation_finished")
	titulo()
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


func titulo():
	
	$AnimationPlayer.play("Titulo")
	yield($AnimationPlayer, "animation_finished")
	$AnimationPlayer.play("destello")
	yield($AnimationPlayer, "animation_finished")


func _on_new_game_pressed():
	SONGS.get_node("sfx_click").stream = click_Sfx
	SONGS.get_node("sfx_click").play()
	TRANSITION.cambio_escena("res://escenas/niveles/level 1.tscn")





func _on_exit_pressed():
	SONGS.get_node("sfx_click").stream = click_Sfx
	SONGS.get_node("sfx_click").play()
	$AnimationPlayer.play_backwards("Titulo")
	yield($AnimationPlayer, "animation_finished")
	get_tree().quit()

func _on_credits_pressed():
	SONGS.get_node("sfx_click").stream = click_Sfx
	SONGS.get_node("sfx_click").play()
	TRANSITION.cambio_escena("res://escenas/creditos/creditos.tscn")
	
