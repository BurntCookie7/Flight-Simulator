extends Node2D
@onready var flame: Sprite2D = $Flames/Sprite2D
@onready var flamesPoint: Node2D = $Flames
var fuel: float
var isReady: bool = false

var data: Boost

func _input(event: InputEvent) -> void:
	if event.is_action("W"):
		if event.is_pressed():
			isReady = true
			flame.show()
		if event.is_released():
			isReady = false
			flame.hide()

func _ready() -> void:
	flame.texture = data.flameSprite
	scale = Vector2(0.0, 1.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if isReady and fuel <= 0:
		var scaleTween = get_tree().create_tween()
		scaleTween.tween_property(self, "scale", Vector2(0.0, 1.0), 0.2)
		Global.player.advanceBoost()
		isReady = false

func _physics_process(delta: float) -> void:
	if isReady:
		var nose = Vector2.UP.rotated(Global.player.global_rotation)
		if Global.player.velocity.dot(nose) > 0:
			Global.player.velocity = Global.player.velocity.rotated(Global.player.velocity.angle_to(nose) * min(Global.player.grip * delta, 1.0))
		Global.player.velocity += nose * data.thrust * delta
		fuel -= delta * data.fuelConsumptionSpeed

func initialize():
	fuel = data.fuel
	var scaleTween = get_tree().create_tween()
	scaleTween.tween_property(self, "scale", Vector2.ONE, 0.5)
	flame.hide()
	#isReady = true
