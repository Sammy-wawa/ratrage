extends Sprite2D

var direction : Vector2 = Vector2(0,0)
var cursorSpeed : float = 5

func _process(delta: float) -> void:
	
	
	if Global.useInputFor == "ui":
		Global.cursorPos = position
		show()
		if Global.useMouse:
			position = get_global_mouse_position()
		else:
			direction = Input.get_vector("left", "right", "up", "down")
			if direction:
				position += direction * cursorSpeed
	else:
		hide()
