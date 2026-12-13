extends CharacterBody2D

var xFacing : bool = true
var direction
var ragemult : float = 1

func _physics_process(delta: float) -> void:
	Global.playerPos = position
	
	if velocity == Vector2(0,0):
		$playerSprite.play("idle")
	else:
		$playerSprite.play("run")
	
	if Global.useInputFor == "play":
		direction = Input.get_vector("left", "right", "up", "down")
		if direction:
			velocity = direction * Global.playerSpeed * ragemult
			velocity.y *= 0.8
		else:
			velocity.x = move_toward(velocity.x, 0, Global.playerSpeed * ragemult)
			velocity.y = move_toward(velocity.y, 0, Global.playerSpeed * ragemult)
		
		if Input.is_action_just_pressed("left"):
			xFacing = false
		if Input.is_action_just_pressed("right"):
			xFacing = true
		
		if xFacing:
			$playerSprite.flip_h = false
		else:
			$playerSprite.flip_h = true
		
		if Global.useMouse:
			$gun.look_at(get_global_mouse_position())
		else:
			$gun.look_at(position + direction * 10000)
	else:
		velocity = Vector2(0,0)
	
	if Global.raging:
		ragemult = 1.3
	else:
		ragemult = 1
	
	if Global.playerHealth < 1:
		get_tree().reload_current_scene()
	
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("damaging"):
		Global.playerHealth -= 1
		modulate = Color.RED
		await get_tree().create_timer(0.05).timeout
		modulate = Color.WHITE


func _on_shop_next_level() -> void:
	global_position = Vector2(0, 1000)


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("damaging"):
		Global.playerHealth -= 1
		modulate = Color.RED
		await get_tree().create_timer(0.05).timeout
		modulate = Color.WHITE
