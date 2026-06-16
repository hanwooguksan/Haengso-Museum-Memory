extends CharacterBody2D

@export var speed: float = 250.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var last_direction := "down"
var can_move: bool = true


func _physics_process(delta):
	if not can_move:
		velocity = Vector2.ZERO
		update_animation(Vector2.ZERO)
		return

	var direction = Vector2.ZERO

	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1

	direction = direction.normalized()
	velocity = direction * speed
	move_and_slide()

	update_animation(direction)


func update_animation(direction: Vector2):
	if direction == Vector2.ZERO:
		if last_direction == "down":
			anim.play("idle_down")
		elif last_direction == "up":
			anim.play("walk_up")
			anim.stop()
		elif last_direction == "left":
			anim.play("walk_left")
			anim.stop()
		elif last_direction == "right":
			anim.play("walk_right")
			anim.stop()
		return

	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			last_direction = "right"
			anim.play("walk_right")
		else:
			last_direction = "left"
			anim.play("walk_left")
	else:
		if direction.y > 0:
			last_direction = "down"
			anim.play("walk_down")
		else:
			last_direction = "up"
			anim.play("walk_up")
