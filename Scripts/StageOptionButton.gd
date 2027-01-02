extends Button

@onready var choiceMenu = get_tree().current_scene.find_child("StageMenu")
@onready var title: Label = self.find_child("Label")
@onready var iconTexture: TextureRect = self.find_child("TextureRect")

var part: Stage
var index: int
@export var changing: bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_instance_valid(part):
		title.text = part.name
		iconTexture.texture = part.icon
	
func _pressed() -> void:
	if changing:
		choiceMenu.hide()
		choiceMenu.changing.part = part
		changing = false
	else:
		choiceMenu.show()
		choiceMenu.changing = self
		changing = true
