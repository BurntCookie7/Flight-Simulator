extends Node2D
@onready var flame: Sprite2D = $Flames/Sprite2D
@onready var flamesPoint: Node2D = $Flames
var fuel: float
var isReady: bool = false

@export var data: Stage

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	flame.texture = data.flameSprite
	fuel = data.fuel
	scale = Vector2(1.0, 0.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func initialize():
	fuel = data.fuel
	var scaleTween = get_tree().create_tween()
	scaleTween.tween_property(self, "scale", Vector2.ONE, 0.5)
	isReady = true
