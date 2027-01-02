extends CanvasLayer
@onready var altitude: Label = $Control/Altitude
@onready var stage_fuel: ProgressBar = $Control/StageFuel
@onready var v_box_container: VBoxContainer = $Control/VBoxContainer

var fuelDisplayScene: PackedScene = preload("res://UI/FuelDisplay.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var cBoost = 0
	for boost in Global.shipConfig.boosts:
		if is_instance_valid(boost):
			var fuelDisplayInstance = fuelDisplayScene.instantiate()
			fuelDisplayInstance.stage = cBoost
			fuelDisplayInstance.data = boost
			v_box_container.add_child(fuelDisplayInstance)
		cBoost += 1
	var cStage = 0
	for stage in Global.shipConfig.stages:
		if is_instance_valid(stage):
			var fuelDisplayInstance = fuelDisplayScene.instantiate()
			fuelDisplayInstance.stage = cStage
			fuelDisplayInstance.data = stage
			v_box_container.add_child(fuelDisplayInstance)
		cStage += 1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	altitude.text ="Altitude: " + str(roundi(Global.altitude))
	if Global.player.currentStage < Global.player.stageInstances.size():
		if is_instance_valid(Global.player.stageInstances[Global.player.currentStage]):
			stage_fuel.max_value = Global.player.stageInstances[Global.player.currentStage].data.fuel
			stage_fuel.value = Global.player.stageInstances[Global.player.currentStage].fuel
