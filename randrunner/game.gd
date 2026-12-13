extends Node2D

const BLOCKONE = preload("res://block_one.tscn")
const BLOCKTWO = preload("res://block_two.tscn")
const TARGET = preload("res://target.tscn")
var score: int = 0
var game_over: bool = false

func _ready():
	Conexion.points.connect(targetKill)

func _physics_process(delta):
	if Input.is_action_just_pressed("restart"):
		if game_over:
			get_tree().reload_current_scene()
				
	if Input.is_action_just_pressed("menu"):
		if game_over:
			get_tree().change_scene_to_file("res://main_menu.tscn")

func _on_spawner_timeout():
	if score > 0 and score % 5 == 0:
		%Spawner.wait_time -= 0.005
		%TargetSpawner.wait_time -= 0.005
		print(%Spawner.wait_time)
	var selectB = randi_range(0, 2)
	var selectP = randf()
	%SpawnPath.progress_ratio = selectP
	if selectB == 0:
		var block = BLOCKONE.instantiate()
		block.position = %SpawnPath.global_position
		$Blocks.add_child(block)
	elif selectB == 1:
		var block = BLOCKTWO.instantiate()
		block.position = %SpawnPath.global_position
		$Blocks.add_child(block)
		
func _on_score_2_timeout():
	score += 1
	%Text.text = "Score: " + str(score)

func _on_game_over_body_entered(body):
	if body is AnimatableBody2D:
		body.queue_free()
	elif body is CharacterBody2D:
		game_over = true
		body.queue_free()
		%Music.stop()
		%Score2.stop()
		%Text.text = ""
		%FinalScore.text = "Score: " + str(score)
		%ColorRect.visible = true

func _on_target_spawner_timeout():
	var selectPT = randf()
	%TargetPath.progress_ratio = selectPT
	var block = TARGET.instantiate()
	block.position = %TargetPath.global_position
	$Blocks.add_child(block)

func targetKill():
	score += 1
	%Text.text = "Score: " + str(score)
