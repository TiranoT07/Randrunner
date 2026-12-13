extends Control

func _physics_process(delta):
	if %Play.button_pressed:
		get_tree().change_scene_to_file("res://game.tscn")
	
	if %Controls.button_pressed:
		%ControlsMenu.visible = true
		%Close.visible = true
		
	if %Close.button_pressed:
		$%ControlsMenu.visible = false
		%Close.visible = false
