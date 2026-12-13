extends CharacterBody2D
@onready var bullet = load("res://bullet.tscn")
@onready var main = get_tree().get_root().get_node("main") 
@onready var cooldown: Timer = %cooldown
var SPEED = 120.0
var health = 10
var ragemult
var spawnPos
var closedistance = 100

var pause = false
var cambelstevepos
var player
var playerpos
var dir

func _ready() -> void:
	cooldown.start()
	position = spawnPos


func _physics_process(delta: float) -> void:
	
	if Input.is_action_just_pressed("debug"):
		health = 0
	
	pause = false
	cambelstevepos = global_position
	player = get_tree().get_first_node_in_group("player")
	playerpos = Global.playerPos
	dir = global_position.direction_to(playerpos)
	rotation_degrees = global_position.angle_to_point(playerpos)
	if playerpos.distance_to(cambelstevepos) >= 250.0:
		velocity = dir * SPEED
	elif playerpos.distance_to(cambelstevepos) <= 100: 
		velocity = -dir * SPEED
	elif cooldown.is_stopped():
		shoot()
		
	move_and_slide()
	
	if health < 1:
		Global.enemiesLeft -= 1
		if Global.playerHealth > 1 and Global.playerHealth < 11:
			Global.playerHealth += Global.regen
		queue_free()
	
	if Global.raging:
		ragemult = 2
	else:
		ragemult = 1
		
	$gun.look_at(position - dir * 100)
	$gun.flip_h = true
	var degrees = rad_to_deg(dir.angle())
	if degrees > 180 and degrees < 360:
		$gun.flip_h = false
	else:
		$gun.flip_v = true
		
	
func shoot():
	$CollisionShape2D.disabled = true
	var instance = bullet.instantiate()
	instance.dir = rotation_degrees
	instance.spawnPos = global_position
	instance.add_to_group("damaging")
	instance.spawnRot = rotation_degrees
	cooldown.start()
	main.add_child.call_deferred(instance)
	await get_tree().create_timer(0.1).timeout
	$CollisionShape2D.disabled = false


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name == "bullet":
		modulate = Color.RED
		health -= Global.playerDamage * ragemult
		await get_tree().create_timer(0.05).timeout
		modulate = Color.WHITE
