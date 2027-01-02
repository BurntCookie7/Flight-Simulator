extends Control
@onready var icon: TextureRect = $Panel2/Panel/TextureRect
@onready var progress_bar: ProgressBar = $Panel2/ProgressBar

@onready var data: Variant

var stage: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	icon.texture = data.icon
	progress_bar.value = progress_bar.max_value


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if data is Stage:
		var currentStage = Global.player.currentStage
		var stages = Global.player.stageInstances
		if stage == currentStage:
			if currentStage < stages.size() and is_instance_valid(stages[currentStage]):
				progress_bar.max_value = stages[currentStage].data.fuel
				progress_bar.value = stages[currentStage].fuel
	elif data is Boost:
		var i = Global.player.currentBoost
		var boosts = Global.player.boostInstances
		if i < boosts.size():
			for boost in boosts[i]:
				if is_instance_valid(boost):
					progress_bar.max_value = boost.data.fuel
					progress_bar.value = boost.fuel
					break
