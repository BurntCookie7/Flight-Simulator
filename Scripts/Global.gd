extends Node

var save_path = "user://SaveData"
var launched: bool = false
var player
var goalAltitude: float = 20000.0
var altitude: float = 0
var shipConfig: ShipConfig = preload("res://ShipConfigs/Default.tres")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func save_game():
	var data = {}
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(data)
	

func save_value(section, key, variant):
	var config = ConfigFile.new()
	config.load(save_path)
	config.set_value(section, key, variant)
	config.save(save_path)
	
func load_game():
	if not FileAccess.file_exists(save_path):
		return
	var file = FileAccess.open(save_path, FileAccess.READ)
	var data = file.get_var()
	await get_tree().scene_changed
	var root = get_tree().current_scene
