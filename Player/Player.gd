extends CharacterBody2D

@onready var stagePosition: Node2D = $Stages/Point1
@export var boostPositions: Array[Node2D]

var shipConfig = Global.shipConfig
var currentStage: int = 0
var currentBoost: int = 0
var stageInstances: Array[Node2D] = [null, null, null, null]
var boostInstances: Array = [[], [], [], []]
var turnSpeed: float = 0.1
var topSpeed: float = 500
var grip: float = 3.0 
var thrustLine: Line2D
# Called when the node enters the scene tree for the first time.


func _ready() -> void:
	Global.player = self
	for index in shipConfig.stages.size():
		if shipConfig.stages[index]:
			var stage_instance: Node2D = shipConfig.stages[index].spawn()
			stage_instance.name = stage_instance.data.name + str(index)
			stageInstances[index] = stage_instance
			stagePosition.add_child(stage_instance)
			stage_instance.global_rotation = global_rotation
	stageInstances[0].initialize()
	for index in shipConfig.boosts.size():
		if shipConfig.boosts[index]:
			for pos in boostPositions:
				var boost_instance: Node2D = shipConfig.boosts[index].spawn()
				boost_instance.name = boost_instance.data.name + str(index)
				boostInstances[index].append(boost_instance)
				pos.add_child(boost_instance)
				boost_instance.global_rotation = global_rotation
	for boost in boostInstances[0]:
		boost.initialize()
	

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
	if currentBoost < boostInstances.size():
		if boostInstances[currentBoost].all(func(b): return not is_instance_valid(b) or b.fuel <= 0):
			advanceBoost()
	velocity += get_gravity() * delta
	velocity = velocity.limit_length(topSpeed)
	move_and_slide()
	#print(velocity.length())
	
func advanceStage():
	currentStage += 1
	if currentStage >= stageInstances.size():
		return
	var next = stageInstances[currentStage]
	if is_instance_valid(next) and next.has_method("initialize"):
		next.initialize()
func advanceBoost():
	currentBoost += 1
	if currentBoost >= boostInstances.size():
		return
	var next = boostInstances[currentBoost]
	if is_instance_valid(next) and next.has_method("initialize"):
		next.initialize()
