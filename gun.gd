extends Node2D

@onready var main = get_tree().get_root().get_node("main")
@onready var bullet = load("res://bullet.tscn")

signal disable

var canShoot : bool = true
var ragemult : float = 1

var pitch

func _physics_process(delta: float) -> void:
	if Global.useInputFor == "play":
		if Input.is_action_just_pressed("shoot") and canShoot:
			shoot()
			canShoot = false
			reload()
	
	if Global.raging:
		ragemult = 0.8
	else:
		ragemult = 1

func shoot():
	disable.emit()
	pitch = randf_range(0.8,1.2)
	$shoot.pitch_scale = pitch
	$shoot.play()
	var instance = bullet.instantiate()
	instance.dir = rotation
	instance.spawnPos = global_position
	instance.spawnRot = rotation
	main.add_child.call_deferred(instance)
	

func reload():
	await get_tree().create_timer(Global.bulletCooldown * ragemult).timeout
	canShoot = true
