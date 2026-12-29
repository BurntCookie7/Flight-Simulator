extends TextureRect


@export var topColors: Gradient
@export var bottomColors: Gradient
var maxAltitude: float = 20000.0

var startY: float = INF

func _ready() -> void:
	maxAltitude = Global.goalAltitude

func _process(delta: float) -> void:
	if not is_instance_valid(Global.player):
		return
	if startY == INF:
		startY = Global.player.global_position.y
	var altitude = startY - Global.player.global_position.y
	Global.altitude = altitude
	var t = clampf(altitude / maxAltitude, 0.0, 1.0)
	
	texture.gradient.set_color(0, topColors.sample(t))
	texture.gradient.set_color(1, bottomColors.sample(t))
