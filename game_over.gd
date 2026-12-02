extends Control
var level_scene :PackedScene= load("res://scenes/level.tscn")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if( Input.is_action_just_pressed("Restart")):
		get_tree().change_scene_to_packed(level_scene)
		
func _ready() -> void:
	var final_score=get_tree().get_meta("score",0)
	$CenterContainer/VBoxContainer/Label2.text= "SCORE: " + str(final_score)
	


func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://credits.tscn")
