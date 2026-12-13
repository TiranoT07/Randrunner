extends Area2D

const SPEED = 300
const MAX_RANGE = 600
var range = 0

func _physics_process(delta):
	position += transform.x * SPEED * delta
	range += SPEED * delta
	if range > MAX_RANGE:
		queue_free()

func _on_body_entered(body):
	if body.has_method("queue_bullet"):
		body.queue_bullet()
		Conexion.points.emit()
	queue_free()
