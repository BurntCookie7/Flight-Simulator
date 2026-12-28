extends CharacterBody2D

@export var stagePositions: Array[Node2D]
@export var boostPositions: Array[Node2D]


var currentStage: int = 0
var stages: Array = [null, null, null, null]
var boosts: Array = [null, null, null, null]
var stageInstances: Array[Node2D] = [null, null, null, null]
var boostInstances: Array[Node2D] = [null, null, null, null]
var turnSpeed: float = 0.1
var grip: float = 3.0 
var thrustLine: Line2D
# Called when the node enters the scene tree for the first time.


func _ready() -> void:
	Global.player = self
	stages[0] = preload("res://Stages/TestRocket/Rocket.tscn")
	for stage in stages:
		if is_instance_valid(stage):
			var index = stages.find(stage)
			var stage_instance: Node2D = stage.instantiate()
			stage_instance.name = stage_instance.data.name
			stageInstances[index] = stage_instance
			stagePositions[index].add_child(stage_instance)
			stage_instance.global_position = stagePositions[index].global_position
			stage_instance.global_rotation = global_rotation
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	rotate(Input.get_axis("A", "D") * turnSpeed)
	if not Global.launched:
		return
	var nose = Vector2.UP.rotated(global_rotation)
	if velocity.dot(nose) > 0:
		velocity = velocity.rotated(velocity.angle_to(nose) * min(grip * delta, 1.0))
	var stage = stageInstances[currentStage]
	if is_instance_valid(stage):
		velocity += nose * stage.data.thrust * delta
	velocity += get_gravity() * delta
	move_and_slide()
