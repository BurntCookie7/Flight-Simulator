extends CharacterBody2D

@onready var stagePosition: Node2D = $Stages/Point1
@export var boostPositions: Array[Node2D]

var shipConfig = Global.shipConfig
var currentStage: int = 0
var stageInstances: Array[Node2D] = [null, null, null, null]
var boostInstances: Array[Node2D] = [null, null, null, null]
var turnSpeed: float = 0.1
var topSpeed: float = 500
var grip: float = 3.0 
var thrustLine: Line2D
# Called when the node enters the scene tree for the first time.


func _ready() -> void:
	Global.player = self
	shipConfig.stages[0] = preload("res://Stages/TestRocket/Rocket.tscn")
	for index in shipConfig.stages.size():
		var scene = shipConfig.stages[index]
		if scene:
			var stage_instance: Node2D = scene.instantiate()
			stage_instance.name = stage_instance.data.name + str(index)
			stageInstances[index] = stage_instance
			stagePosition.add_child(stage_instance)
			stage_instance.global_rotation = global_rotation
			if index == 0 and stage_instance.has_method("initialize"):
				stage_instance.initialize()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	rotate(Input.get_axis("A", "D") * turnSpeed)
	if is_on_floor():
		velocity.x = 100 * Input.get_axis("A", "D")
	if not Global.launched:
		return
	if currentStage < stageInstances.size():
		var stage = stageInstances[currentStage]
		if not is_instance_valid(stage):
			advanceStage()
		elif stage.fuel <= 0:
			var scaleTween = get_tree().create_tween()
			scaleTween.tween_property(stage, "scale", Vector2(1.0, 0.0), 0.5)
			advanceStage()
			currentStage = clamp(currentStage, 0, stageInstances.size() - 1)
		elif stage.isReady:
			var nose = Vector2.UP.rotated(global_rotation)
			if velocity.dot(nose) > 0:
				velocity = velocity.rotated(velocity.angle_to(nose) * min(grip * delta, 1.0))
			velocity += nose * stage.data.thrust * delta
			stage.fuel -= delta * stage.data.fuelConsumptionSpeed
	velocity += get_gravity() * delta
	velocity = velocity.limit_length(topSpeed)
	move_and_slide()
	print(velocity.length())
	
func advanceStage():
	currentStage += 1
	if currentStage >= stageInstances.size():
		return
	var next = stageInstances[currentStage]
	if is_instance_valid(next) and next.has_method("initialize"):
		next.initialize()
