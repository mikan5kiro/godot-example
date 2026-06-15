extends CharacterBody2D

@export var move_speed := 100.0
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var _facing := "down"

func _physics_process(_delta: float) -> void:
	var dir := Input.get_vector("left", "right", "up", "down")
	velocity = dir * move_speed
	move_and_slide()
	_update_anim(dir)

func _update_anim(dir: Vector2) -> void:
	if dir == Vector2.ZERO:
		sprite.play(_facing)
		return

	if dir.x > 0:
		_facing = "right"
	elif dir.x < 0:
		_facing = "left"
	elif dir.y < 0:
		_facing = "up"
	else:
		_facing = "down"

	sprite.play(_facing + "walk")
