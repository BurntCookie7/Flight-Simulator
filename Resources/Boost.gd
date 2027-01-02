class_name Boost extends Resource

@export var name: StringName
@export var icon: Texture
@export var thrust: float
@export var fuel: float
@export var fuelConsumptionSpeed: float
@export var flameSprite: Texture
@export var scene: PackedScene

func spawn() -> Node:
	var instance = scene.instantiate()
	if "data" in instance:
		instance.data = self
	return instance
