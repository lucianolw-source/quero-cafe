
extends CharacterBody2D

# Movement settings
const SPEED = 200.0
const JUMP_VELOCITY = -400.0

# Gravity
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# Sprite
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:

	# Apply gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Horizontal movement
	var direction = Input.get_axis("ui_left", "ui_right")

	if direction != 0:
		velocity.x = direction * SPEED
		sprite.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Animations
	if not is_on_floor():
		sprite.play("jump")
	elif direction != 0:
		sprite.play("run")
	else:
		sprite.play("idle")

	# Apply movement
	move_and_slide()

	print("On floor: ", is_on_floor())
	print("Collisions: ", get_slide_collision_count())
	print("Velocity: ", velocity)
	
	
@onready var interaction_area = $InteractionArea

func _input(event):
	if event.is_action_pressed("interact"):
		var areas = interaction_area.get_overlapping_areas()

		if areas.size() > 0:
			areas[0].interact()
