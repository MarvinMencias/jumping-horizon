extends Node2D

var pausescene = load("res://escenas/pausa/Pausa.tscn")

func _ready():
	VARS.puerta = 10
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)


func _input(event: InputEvent):
	var pauseinstance = pausescene.instance()
	if event.is_action_pressed("pausa"):
		add_child(pauseinstance)
