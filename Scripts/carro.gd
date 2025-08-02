extends Area2D

# Velocidade do carro
var speed = 200  # Velocidade vertical (para cima)
var horizontal_speed = 300  # Velocidade lateral
var velocity = Vector2.ZERO

func _process(delta):
	# Movimento vertical constante (para cima)
	velocity.y = -speed  # Negativo para subir na tela
	
	# Movimento horizontal com base na entrada do jogador
	velocity.x = 0
	if Input.is_action_pressed("ui_left"):
		velocity.x -= horizontal_speed
	if Input.is_action_pressed("ui_right"):
		velocity.x += horizontal_speed
	
	# Atualiza a posição do carro
	position += velocity * delta
	
	# Limitar a posição horizontal para não sair da tela
	var viewport_size = get_viewport_rect().size
	position.x = clamp(position.x, 0, viewport_size.x)
