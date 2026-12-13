extends CharacterBody2D
const BULLET = preload("res://bullet.tscn")
const GRAVITY: int = 960
var speed: int = -20
var jump: int = 300
var max_speed: int = 20
var sliding: bool = false

func _physics_process(delta):
	updateAnimations()
	if not sliding and is_on_floor():
		pass
	else:
		pass
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	velocity.x = speed
	move_and_slide()
	
	if Input.is_action_pressed("slide"):
		if is_on_floor():
			sliding = true
			%Hitbox.position = Vector2(1, 12)
			%Hitbox.global_rotation_degrees = 90
		
	if Input.is_action_just_released("slide"):
		sliding = false
		%Hitbox.position = Vector2(1, 3)
		%Hitbox.rotation = 0
		 
	if Input.is_action_just_pressed("mash"):
		if speed <= max_speed:
			%RunParticles.restart()
			speed += 15
		if speed > max_speed:
			speed = max_speed
			
	if Input.is_action_just_pressed("jump"):
		if not sliding:
			if is_on_floor():
				velocity.y = -jump
				
	if Input.is_action_just_pressed("fire"):
		if not sliding:
			%Gunshot.play()
			var bullet = BULLET.instantiate()
			bullet.global_position = %Gun.global_position
			get_tree().root.add_child(bullet)

func _on_slowdown_timeout():
	speed -= 7.5

func updateAnimations():
	if not is_on_floor():
		if velocity.y < 0:
			%AnimationPlayer.play("jump")
		else:
			%AnimationPlayer.play("fall")
			
	if is_on_floor() and not sliding:
		%AnimationPlayer.play("walk")
	elif is_on_floor() and sliding:
		%AnimationPlayer.play("slide")
