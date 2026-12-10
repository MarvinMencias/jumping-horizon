extends Control
var click_sfx = preload("res://musica y sonidos/sfx/click.wav")
func _enter_tree():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	get_tree().paused = true
	SONGS.get_node("melodia").stream_paused = true
	SONGS.get_node("sfx_puerta").stream_paused = true
	SONGS.get_node("sfx_objets").stream_paused = true


func _exit_tree():
	SONGS.get_node("melodia").stream_paused = false

func _on_resume_pressed():
	get_tree().paused = false
	SONGS.get_node("sfx_click").stream = click_sfx
	SONGS.get_node("sfx_click").play()
	queue_free()




func _on_exit_pressed():
	SONGS.get_node("sfx_click").stream = click_sfx
	SONGS.get_node("sfx_click").play()
	queue_free()
	get_tree().paused = false
	TRANSITION.cambio_escena("res://escenas/menu/menu.tscn")
	
