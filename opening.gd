extends Node2D

signal introDone

var direction : bool = true
var useMouse : bool = false
var prevMousePos : Vector2
var canInput : bool = false

func _ready() -> void:
	$fade.modulate.a = 0.0
	$fade.hide()
	canInput = true
	
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("debug"): #SKIP CUTSCENE
		Global.useMouse = true
		queue_free()
	
	if canInput:
		if get_global_mouse_position().distance_to(prevMousePos) > 1 :
			useMouse = true
		if Input.is_action_just_pressed("left") or Input.is_action_just_pressed("right"):
			useMouse = false
		
		prevMousePos = get_global_mouse_position()
		
		if useMouse:
			if get_global_mouse_position().x < 0 :
				direction = false
			else:
				direction = true
		else:
			if Input.is_action_just_pressed("left"):
				direction = false
			if Input.is_action_just_pressed("right"):
				direction = true
		
		if Input.is_action_just_pressed("shoot"):
			$fade.show()
			for x in range(0,10):
				await get_tree().create_timer(0.15).timeout
				$fade.modulate.a += 0.1
			await get_tree().create_timer(0.3).timeout
			introDone.emit()
			Global.useMouse = true
			queue_free()
