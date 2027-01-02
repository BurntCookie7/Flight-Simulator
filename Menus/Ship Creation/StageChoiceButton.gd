extends Button

@onready var stageMenu: Panel = get_tree().current_scene.find_child("StageMenu")
@onready var title: Label = self.find_child("Label")
@onready var iconTexture: TextureRect = self.find_child("TextureRect")
@export var data: Stage

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	title.text = data.name
	iconTexture.texture = data.icon
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _pressed() -> void:
	stageMenu.changing.part = data
	Global.shipConfig.stages[stageMenu.changing.index] = data
	var err := ResourceSaver.save(Global.shipConfig)
	if err != OK:
		push_error("Save failed: %s" % error_string(err))
	stageMenu.changing.changing = false
	stageMenu.hide()
