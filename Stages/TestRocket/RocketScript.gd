extends Node2D
@onready var flame: Sprite2D = $Flames/Sprite2D
@onready var flamesPoint: Node2D = $Flames

@export var data: Stage

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	flame.texture = data.flameSprite


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
