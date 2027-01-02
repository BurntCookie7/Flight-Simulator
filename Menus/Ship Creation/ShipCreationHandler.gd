extends Node2D

@export var stageTextures: Array[TextureRect]
@export var stageLabels: Array[Label]
@export var boostTextures: Array[TextureRect]
@export var boostLabels: Array[Label]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var index = 0
	for icon in stageTextures:
		if is_instance_valid(Global.shipConfig.stages[index]):
			icon.texture = Global.shipConfig.stages[index].icon
		index += 1
	index = 0
	for label in stageLabels:
		if is_instance_valid(Global.shipConfig.stages[index]):
			label.text = Global.shipConfig.stages[index].name
		label.get_parent().index = index
		index += 1
	index = 0
	for icon in boostTextures:
		if is_instance_valid(Global.shipConfig.boosts[index]):
			icon.texture = Global.shipConfig.boosts[index].icon
		index += 1
	index = 0
	for label in boostLabels:
		if is_instance_valid(Global.shipConfig.boosts[index]):
			label.text = Global.shipConfig.boosts[index].name
		label.get_parent().index = index
		index += 1


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://LaunchPad.tscn")
