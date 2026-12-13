extends Node2D

var check : bool = true

func _ready() -> void:
	$Label.hide()
	$Label2.hide()
	$Label3.hide()
	$Label4.hide()
	$Label5.hide()
	$Label6.hide()
	$Label7.hide()


func _physics_process(delta: float) -> void:
	if Global.shopOpen and Global.level == 0 and check:
		Global.playerHealth = 11
		$Label6.show()
		$Label7.show()
		await  Input.is_action_just_pressed("shoot")
		$Label6.hide()
		$Label7.hide()
		Global.useInputFor = "ui"
		check = false


func _on_opening_intro_done() -> void:
	await get_tree().create_timer(0.4).timeout
	Global.useInputFor = "stop"
	await get_tree().create_timer(1.4).timeout
	$Label.show()
	await get_tree().create_timer(1).timeout
	$Label2.show()
	await get_tree().create_timer(2).timeout
	$Label.hide()
	$Label2.hide()
	await get_tree().create_timer(4).timeout
	$Label3.show()
	Global.playerHealth = 2
	await get_tree().create_timer(1.7).timeout
	Global.useInputFor = "play"
	$Label3.hide()
	$Label4.show()
	$Label5.show()
	await get_tree().create_timer(2).timeout
	$Label4.hide()
	$Label5.hide()
