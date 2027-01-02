extends Button

@onready var choiceMenu = get_tree().current_scene.find_child("BoostMenu")

var part: Boost
@export var changing: bool
var index: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _pressed() -> void:
	if changing:
		choiceMenu.hide()
		choiceMenu.changing.part = part
	else:
		choiceMenu.show()
		choiceMenu.changing = self
