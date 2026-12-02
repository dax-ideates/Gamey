extends Node2D
var level_scene :PackedScene= load("res://scenes/level.tscn")


func _process(delta: float) -> void:
	if( Input.is_action_just_pressed("Restart")):
		get_tree().change_scene_to_packed(level_scene)
	
