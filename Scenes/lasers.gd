extends Area2D

@export var speed=400

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float):
	position+=speed*delta*Vector2(0,-1)
