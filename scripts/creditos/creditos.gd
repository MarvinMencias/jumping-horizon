extends Control



func _on_Godot_Engine_pressed():

	OS.shell_open("https://godotengine.org")


func _on_Piskel_pressed():

	OS.shell_open("https://www.piskelapp.com")


func _on_LMMS_pressed():

	OS.shell_open("https://lmms.io")


func _on_LinkButton_pressed():

	OS.shell_open("https://twitter.com/TheMailux")


func _on_TextureButton_pressed():
	TRANSITION.cambio_escena("res://escenas/menu/menu.tscn")
