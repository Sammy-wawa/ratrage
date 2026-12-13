extends Button

var spawnPos : Vector2
var cost : int = 3


func _ready() -> void:
	position = spawnPos


func _process(delta: float) -> void:
	if global_position.distance_to(Global.cursorPos) < 35 and global_position.distance_to(Global.cursorPos) > -35:
		$description.show()
	else:
		$description.hide()
	
	if Global.useInputFor == "play":
		queue_free()

func _on_pressed() -> void:
	if Global.playerHealth >= cost + 2 and !Global.shopLocked:
		Global.playerHealth -= cost
		Global.bulletCooldown *= 0.7
		queue_free()
