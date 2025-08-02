extends CharacterBody2D

@export var speed := 200.0
@export var rotation_speed := 3.0

func _physics_process(delta):
	var input_vector = Vector2.ZERO

	if Input.is_action_pressed("up"):
		input_vector.y -= 2
	if Input.is_action_pressed("down"):
		input_vector.y += 1
	if Input.is_action_pressed("left"):
		rotation -= rotation_speed * delta
	if Input.is_action_pressed("right"):
		rotation += rotation_speed * delta

	velocity = Vector2(0, input_vector.y * speed).rotated(rotation)
	move_and_slide()
