extends CharacterBody2D

const SPEED = 50
var state : String = "searching"
var distToPlayer : float
var dashAngle : Vector2
var spawnPos

var ragemult : float
var health : int = 5

func _ready() -> void:
	position = spawnPos

func _physics_process(delta: float) -> void:
	
	if Input.is_action_just_pressed("debug"):
		health = 0
	
	if get_angle_to(Global.playerPos) > 0 and get_angle_to(Global.playerPos) < 180:
		$braunSprite.flip_h = false
	else:
		$braunSprite.flip_h = true
	
	distToPlayer = position.distance_to(Global.playerPos)
	if distToPlayer < 250 and $cooldown.is_stopped():
		state = "charge"
	else:
		state = "searching"
	
	if velocity == Vector2(0,0):
		$braunSprite.play("idle")
	
	if state == "searching":
		velocity = SPEED * Vector2.from_angle(get_angle_to(Global.playerPos))
	if state == "charge":
		velocity = Vector2(0,0)
		dashAngle = Vector2.from_angle(get_angle_to(Global.playerPos))
		await get_tree().create_timer(1).timeout
		dash()
		$braunSprite.play("dash")
		velocity = Vector2(0,0)
		$cooldown.start()
	
	if health < 1:
		Global.enemiesLeft -= 1
		if Global.playerHealth > 1 and Global.playerHealth < 11:
			Global.playerHealth += Global.regen
		queue_free()
	
	if Global.raging:
		ragemult = 2
	else:
		ragemult = 1
	
	move_and_slide()

func dash():
	for x in range(0,5):
			velocity = SPEED * 3 * dashAngle
			move_and_slide()
	velocity = Vector2(0,0)


func _on_hurt_area_entered(area: Area2D) -> void:
	if area.name == "bullet":
		modulate = Color.RED
		health -= Global.playerDamage * ragemult
		await get_tree().create_timer(0.05).timeout
		modulate = Color.WHITE
		
