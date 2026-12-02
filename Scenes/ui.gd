extends CanvasLayer
var image=load("res://Graphic/playerShip1_red.png")
func set_health(health):
	print(str(health) + "health")
	
	for child in $MarginContainer2/HBoxContainer.get_children():
		child.queue_free()		#this deletes all the children
	
 
	for i in health:
		var text_rect= TextureRect.new()			#we just made a new node
		text_rect.texture = image
		$MarginContainer2/HBoxContainer.add_child(text_rect)
	
func display_score():
	$MarginContainer/Label.text=str(get_tree().get_meta("score",0))




	
