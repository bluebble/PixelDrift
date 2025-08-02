extends CharacterBody2D

# Parâmetros configuráveis
@export var acceleration := 500.0
@export var max_speed := 300.0
@export var friction := 400.0
@export var turn_speed := 3.0


@export var left = "left"
@export var right = "right"
@export var down = "down"
@export var up = "up"



var direction: float = 0.0

func _physics_process(delta: float) -> void:
	var input_vector := Vector2.ZERO

	# Aceleração e frenagem
	if Input.is_action_pressed(up):
		velocity += Vector2.RIGHT.rotated(rotation) * acceleration * delta
	elif Input.is_action_pressed(down):
		velocity -= Vector2.RIGHT.rotated(rotation) * acceleration * delta
	else:
		# Aplica atrito
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)

	# Limita a velocidade máxima
	if velocity.length() > max_speed:
		velocity = velocity.normalized() * max_speed

	# Rotação (somente se estiver se movendo)
	if velocity.length() > 10:
		if Input.is_action_pressed(left):
			rotation -= turn_speed * delta
		elif Input.is_action_pressed(right):
			rotation += turn_speed * delta

	# Move o carro
	move_and_slide()
