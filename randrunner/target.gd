extends AnimatableBody2D

const SPEED = -210

func _physics_process(delta):
	position.x += SPEED * delta

func queue():
	queue_free()

func queue_bullet():
	queue_free()
