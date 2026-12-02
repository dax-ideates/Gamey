extends CharacterBody2D

@export var speed=500
var can_shoot:bool = true
signal laser(pos)

func _ready() -> void:
	position=Vector2(100,200)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float):
	
	#to work on a single child node, write $node_name.function
	var direction = Input.get_vector("Left", "Right","Up","Down")
	velocity = direction*speed
	move_and_slide()
	
	#this will emit the custom signal to the whole world
	if(Input.is_action_just_pressed("Shoot") and can_shoot==true):
		laser.emit($Marker.global_position)
		can_shoot=false
		$LaserCooldown.start()


func _on_laser_cooldown_timeout():
	can_shoot=true

	
