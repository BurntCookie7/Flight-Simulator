extends Node2D
@onready var title: Label = $CanvasLayer/Control/Panel/Title
@onready var title_position = title.global_position
@onready var play: Button = $CanvasLayer/Control/Panel/Play

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play.pivot_offset = play.size / 2.0
	var tween = get_tree().create_tween().set_loops()
	tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(title, "global_position", Vector2(title_position.x, title_position.y + 10.0), 1.0)
	tween.tween_property(title, "global_position", Vector2(title_position.x, title_position.y), 1.0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	pass


func _on_play_mouse_entered() -> void:
	var tween = get_tree().create_tween()
	tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	tween.tween_property(play, "scale", Vector2(1.1, 1.1), 0.1)
	tween.tween_property(play, "scale", Vector2(1.12, 1.12), 0.05)
	tween.tween_property(play, "scale", Vector2(1.1, 1.1), 0.05)


func _on_play_mouse_exited() -> void:
	var tween = get_tree().create_tween()
	tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	tween.tween_property(play, "scale", Vector2(1.0, 1.0), 0.15)
	


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Menus/Ship Creation/ShipCreation.tscn")
