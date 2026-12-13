extends Node2D

@onready var main = get_tree().get_root().get_node("main")
@onready var braun = load("res://braun_braun.tscn")
@onready var camp = load("res://steve_campbell.tscn")
@onready var boss = load("res://kingsnaker.tscn")


func _on_opening_intro_done() -> void:
	
	if Global.playerHealth > 11:
		Global.playerHealth  = 11
	
	if Global.level == 0:
		Global.playerHealth = 11
		Global.enemiesLeft = 1
		await get_tree().create_timer(1).timeout
		var instance = braun.instantiate()
		instance.spawnPos = position + Vector2(300, 0)
		main.add_child.call_deferred(instance)

func _physics_process(delta: float) -> void:
	if Global.enemiesLeft == 0:
		Global.shopOpen = true
		Global.useInputFor = "ui"
		Global.enemiesLeft = -1

func _on_shop_next_level() -> void:
	Global.playerHealth += 1
	Global.shopLocked = false
	if Global.level == 1:
		Global.enemiesLeft = 3
		await get_tree().create_timer(1).timeout
		var instance = braun.instantiate()
		instance.spawnPos = position + Vector2(300, 0)
		main.add_child.call_deferred(instance)
		var instance2 = braun.instantiate()
		instance2.spawnPos = position + Vector2(-300, 0)
		main.add_child.call_deferred(instance2)
		var instance3 = braun.instantiate()
		instance3.spawnPos = position + Vector2(0, -200)
		main.add_child.call_deferred(instance3)
	if Global.level == 2:
		Global.enemiesLeft = 2
		var instance = camp.instantiate()
		instance.spawnPos = position + Vector2(300, 0)
		main.add_child.call_deferred(instance)
		var instance2 = braun.instantiate()
		instance2.spawnPos = position + Vector2(-300, 0)
		main.add_child.call_deferred(instance2)
	if Global.level == 3:
		Global.enemiesLeft = 3
		var instance = camp.instantiate()
		instance.spawnPos = position + Vector2(300, 0)
		main.add_child.call_deferred(instance)
		var instance2 = camp.instantiate()
		instance2.spawnPos = position + Vector2(-300, 0)
		main.add_child.call_deferred(instance2)
		var instance3 = braun.instantiate()
		instance3.spawnPos = position + Vector2(0, -200)
		main.add_child.call_deferred(instance3)
	if Global.level == 4:
		Global.enemiesLeft = 1
		var instance = boss.instantiate()
		instance.spawnPos = position + Vector2(300, 0)
		main.add_child.call_deferred(instance)
