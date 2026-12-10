extends KinematicBody2D

var VEL_DERECHA = 355
var VEL_IZQUIERDA = - 355
var sfx_jump = preload("res://musica y sonidos/sfx/jump.wav")
var velocity = Vector2(0, 0)
var jump = - 825
var gravity = 835
var masa = 3.98



func _physics_process(delta):
	velocity.y += masa * gravity * delta
	
	velocity.x = 0
	
	
	if is_on_floor():
		if Input.is_action_just_pressed("salto"):
			SONGS.get_node("sfx_player").stream = sfx_jump
			SONGS.get_node("sfx_player").play()
			velocity.y = jump
		
	if Input.is_action_pressed("izquierda"):
		velocity.x = VEL_IZQUIERDA
		
	if Input.is_action_pressed("derecha"):
		velocity.x = VEL_DERECHA
	
	botones_de_flechas()
	
	sprites()

	
	velocity = move_and_slide(velocity, Vector2.UP)

func botones_de_flechas():
	if is_on_floor():
		if Input.is_action_just_pressed("ui_up"):
			SONGS.get_node("sfx_player").stream = sfx_jump
			SONGS.get_node("sfx_player").play()
			velocity.y = jump
			
	if Input.is_action_pressed("ui_left"):
		velocity.x = VEL_IZQUIERDA
	
	if Input.is_action_pressed("ui_right"):
		velocity.x = VEL_DERECHA

func sprites():
	if velocity.x > 0:
		$AnimatedSprite.play("de")
		$AnimatedSprite.flip_h = false
	elif velocity.x < 0:
		$AnimatedSprite.flip_h = true

