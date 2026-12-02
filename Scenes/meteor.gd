extends Area2D

var velocity: int
var rotation_speed : int
var direction_x :float
signal collision
signal gamewin

#actually every function here is a repeating function except that first one which initializes stuff when project is first run
func _ready():
	var rng := RandomNumberGenerator.new() 
	
	var width = get_viewport().get_visible_rect().size[0]
	var random_x=rng.randi_range(0, width)
	var random_y=rng.randi_range(-200,-50)
	position = Vector2(random_x,random_y)
	
	velocity = rng.randi_range(200, 500)
	direction_x=rng.randi_range(-1,1)
	
	var path= "res://Graphic/Meteors/"+str(rng.randi_range(1,10))+".png"
	$M1.texture=load(path)
	
func _process(delta):
	
	var rng := RandomNumberGenerator.new() 
	
	position+= velocity * delta* Vector2(direction_x,1)
	rotation+=rng.randi_range(0,360)*0.0001
	
	
func _on_body_entered(_body: Node2D):		#this is also a kind of repeating function like void loop()
	
	collision.emit()

func _on_area_entered(area):
	var score = get_tree().get_meta("score", 0) + 1
	get_tree().set_meta("score", score)

	area.queue_free()
	queue_free()
	
	get_tree().set_meta("score", score)
	get_tree().call_group("ui", "display_score")
	
	if(score>=10):
		gamewin.emit()
		get_tree().change_scene_to_file("res://game_win.tscn")
