extends Node2D

var meteor_scene: PackedScene = load("res://Scenes/meteor.tscn")
#we want to create a new scene of meteor everytime the timer resets to generate em
#that is a class. we will create objects

var laser_scene :PackedScene= load("res://Scenes/lasers.tscn")
var health : int = 5
func _on_meteor_timer_timeout():
	
	var meteor=meteor_scene.instantiate()
#now to attach this to the main scene 
	$Meteors.add_child(meteor)	#$meteors cuz level mai child node name is meteors not meteor
	meteor.connect('collision', on_meteor_collision)
	
func on_meteor_collision():
	health-=1
	get_tree().call_group('ui','set_health', health)
	#this function takes the group name, function name that we want to call
	#also health is the parameter to the set health function
	if(health<=0):
		get_tree().change_scene_to_file.call_deferred("res://game_over.tscn")
		
		
	#now we want to have a change in UI, but UI is another scene only
	#then what to do?
	#so, now we use groups. but why couldnt we just make script in UI
	#and make some signal to reduce health?

#actually Whatever you pass into .emit() gets forwarded directly 
#into the connected function's parameters in the exact same order
#so i passed position attribute, it shall be passed into this func,
#hence created a parameter here
func _on_player_laser(pos):
	var laser=laser_scene.instantiate()
	$Lasers.add_child(laser)
	laser.global_position = pos
	
func _ready():
	get_tree().set_meta("score", 0)
	
