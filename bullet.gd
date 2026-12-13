extends CharacterBody2D

@export var SPEED = 400

var dir : float
var spawnPos : Vector2
var spawnRot : float

func _ready() -> void:
	global_position = spawnPos
	global_rotation = spawnRot
	$bullet.monitorable = false
	await get_tree().create_timer(0.1).timeout
	$bullet.monitorable = true
	

func _physics_process(delta: float) -> void:
	disable()
	velocity = Vector2(0, -SPEED).rotated(dir + 1.5)
	move_and_slide()


func _on_bullet_body_entered(body: Node2D) -> void:
	await get_tree().create_timer(0.05).timeout
	queue_free()

func disable():
	$CollisionShape2D.disabled = true
	await get_tree().create_timer(0.15).timeout
	$CollisionShape2D.disabled = false
