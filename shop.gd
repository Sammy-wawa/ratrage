extends Node2D
@onready var speed = load("res://speed_upgrade.tscn")
@onready var firerate = load("res://firerate_upgrade.tscn")
@onready var regen = load("res://regen_upgrade.tscn")
@onready var strong = load("res://button.tscn")

signal nextLevel
var update : bool = false
var random : int

var instance
var instance2
var instance3


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	if Global.shopOpen:
		show()
		if update:
			random = randi_range(1, 4)
			update = false
			if random == 1:
				instance = speed.instantiate()
				instance.spawnPos = $Node2D.position
				add_child(instance)
			elif random == 2:
				instance = firerate.instantiate()
				instance.spawnPos = $Node2D.position
				add_child(instance)
			elif random == 3:
				instance = regen.instantiate()
				instance.spawnPos = $Node2D.position
				add_child(instance)
			elif random == 4:
				instance = strong.instantiate()
				instance.spawnPos = $Node2D.position
				add_child(instance)
			
			random = randi_range(1, 4)
			update = false
			if random == 1:
				instance2 = speed.instantiate()
				instance2.spawnPos = $Node2D2.position
				add_child(instance2)
			elif random == 2:
				instance2 = firerate.instantiate()
				instance2.spawnPos = $Node2D2.position
				add_child(instance2)
			elif random == 3:
				instance2 = regen.instantiate()
				instance2.spawnPos = $Node2D2.position
				add_child(instance2)
			elif random == 4:
				instance2 = strong.instantiate()
				instance2.spawnPos = $Node2D2.position
				add_child(instance2)
			
			random = randi_range(1, 4)
			update = false
			if random == 1:
				instance3 = speed.instantiate()
				instance3.spawnPos = $Node2D3.position
				add_child(instance3)
			elif random == 2:
				instance3 = firerate.instantiate()
				instance3.spawnPos = $Node2D3.position
				add_child(instance3)
			elif random == 3:
				instance3 = regen.instantiate()
				instance3.spawnPos = $Node2D3.position
				add_child(instance3)
			elif random == 4:
				instance3 = strong.instantiate()
				instance3.spawnPos = $Node2D3.position
				add_child(instance3)
			
			
			
			
	else:
		update = true
		hide()


func _on_done_pressed() -> void:
	$AudioStreamPlayer2D.play()
	if Global.playerHealth == 1:
		Global.playerHealth = 2
	Global.shopOpen = false
	Global.useInputFor = "play"
	Global.level += 1
	nextLevel.emit()
