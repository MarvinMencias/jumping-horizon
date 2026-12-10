extends Node2D

func _ready():
	$AnimationPlayer.play("texto 1")
	yield($AnimationPlayer, "animation_finished")
	$AnimationPlayer.play("texto 2")
	yield($AnimationPlayer, "animation_finished")
	TRANSITION.cambio_escena("res://escenas/fin/fin_escena.tscn")
