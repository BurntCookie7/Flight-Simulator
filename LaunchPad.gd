extends Node2D
@export var player_scene: PackedScene
@onready var player_spawn: Node2D = $PlayerSpawn

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var playerInstance = player_scene.instantiate()
	get_tree().current_scene.add_child(playerInstance)
	playerInstance.global_position = player_spawn.global_position
	Global.launched = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
