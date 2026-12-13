extends Camera2D


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if Global.playerHealth == 1:
		Global.raging = true
	else:
		Global.raging = false
	
	if Global.raging:
		$raging.show()
	else:
		$raging.hide()
	
	if Global.playerHealth != 1:
		$Label.text = "HEALTH : " + str(Global.playerHealth - 1)
	else:
		$Label.text = "HEALTH : " + str(Global.playerHealth)

func _on_opening_intro_done() -> void:
	make_current()
	Global.useInputFor = "play"
