extends Node2D

var useMouse : bool
var useInputFor : String = "intro"

var playerPos : Vector2
var playerHealth : int = 11
var playerDamage : float = 1
var playerSpeed : float = 250.0
var bulletCooldown : float = 0.5
var raging : bool = false
var regen : int = 0

var won : bool = false

var cursorPos : Vector2

var shopOpen : bool = false
var shopLocked : bool = false

var level : int = 0
var enemiesLeft : int = -1
