extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

var level_scene :PackedScene= load("res://scenes/level.tscn")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Label.position += 50*Vector2(0,-1)*delta
	$Label2.position += 50* Vector2(0,-1)*delta
	if( Input.is_action_just_pressed("ExitCreditScreen")):
		get_tree().change_scene_to_packed(level_scene)
