extends AnimatableBody2D

const SPEED = -200

func _physics_process(delta):
	position.x += SPEED * delta

func queue():
	queue_free()
