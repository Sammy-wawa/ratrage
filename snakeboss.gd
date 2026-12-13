extends CharacterBody2D
@onready var dashcharge: Timer = %dashcharge
@onready var dashpath: Sprite2D = %Candycane
@onready var spincharge: Timer = %spincharge
@onready var bullet = load("res://bullet.tscn")
@onready var main = get_tree().get_root().get_node("main")
var SPEED = 40.0
var random_int = 0
var waiting = false
var searching = false
var spin = false
var spawnPos
var canShoot = true
var ragemult
var health : int = 100

func  _ready() -> void:
	position = spawnPos


func _physics_process(delta: float) -> void:
	
	if health < 1:
		Global.won = true
		queue_free()
	
	if Global.raging:
		ragemult = 2
	else:
		ragemult = 1
	
	if spin:
		if $reload.is_stopped():
			shoot()
			canShoot = false
			$reload.start()
	
	if dashcharge.is_stopped():
		searching = false
		waiting = false
		spin = false
		SPEED = 40 #movement speed thi one resets the speed var after the dash
	if spin == false and waiting == false:
			random_int = randi_range(1, 2)



	var braunspos = global_position

	var dir = global_position.direction_to(Global.playerPos)

	if Global.playerPos.distance_to(global_position) <= 600.0: #how close braun braun needs to be to dash
		if dashcharge.is_stopped() and random_int == 2:
			if waiting == false:
				velocity = dir * 0
				var dashtarget = global_position.direction_to(Global.playerPos)
				dashpath.global_position = braunspos.lerp(Global.playerPos, 1)
				dashpath.visible = true
				var angleofdah = dashtarget.angle()
				dashpath.rotation = angleofdah
				waiting = true
				if waiting == true:
					dashcharge.start()
					if searching == false:
						searching = true
						dashtarget = global_position.direction_to(Global.playerPos)
						await get_tree().create_timer(1.0).timeout
						dashpath.visible = false
						SPEED = 500 #how fast the dash is
						velocity = dashtarget * SPEED
						move_and_slide()
						await get_tree().create_timer(.8).timeout #how long the dash is
						waiting = false
						SPEED = 0
						
		if random_int == 1 and spin == false:
			dashcharge.start()
			var tween = create_tween().set_loops(2)
			tween.tween_property(self, "rotation_degrees", 180.0, 2.0).as_relative()
			tween.tween_interval(1.0)
			spin = true
	if waiting == false and spin == false:
		SPEED = 40
		velocity = dir * SPEED
	move_and_slide()

func shoot():
	$CollisionShape2D.disabled = true
	var instance = bullet.instantiate()
	instance.dir = rotation_degrees
	instance.spawnPos = global_position
	instance.add_to_group("damaging")
	instance.spawnRot = rotation_degrees
	$reload.start()
	main.add_child.call_deferred(instance)
	await get_tree().create_timer(0.1).timeout
	$CollisionShape2D.disabled = false


func _on_reload_timeout() -> void:
	canShoot = true



func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name == "bullet":
		modulate = Color.RED
		health -= Global.playerDamage * ragemult
		await get_tree().create_timer(0.05).timeout
		modulate = Color.WHITE
