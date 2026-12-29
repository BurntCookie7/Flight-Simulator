extends CanvasLayer
@onready var altitude: Label = $Control/Altitude
@onready var stage_fuel: ProgressBar = $Control/StageFuel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	altitude.text ="Altitude: " + str(roundi(Global.altitude))
	if Global.player.currentStage < Global.player.stageInstances.size():
		if is_instance_valid(Global.player.stageInstances[Global.player.currentStage]):
			stage_fuel.max_value = Global.player.stageInstances[Global.player.currentStage].data.fuel
			stage_fuel.value = Global.player.stageInstances[Global.player.currentStage].fuel
