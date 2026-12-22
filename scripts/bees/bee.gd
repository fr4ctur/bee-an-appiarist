class_name Bee
extends Node2D

var flySpeed: float = 100
var target: Node2D
var hive: BeeHive
var returnToHive: bool = false

var pollen: float

@export var testTarget: Node2D


func _ready() -> void:
	print("Ready to work!")

func _physics_process(delta):
	Move(delta)

func Move(delta: float) -> void:
	# Some form of movement and pathfinding
	if (target == null): return
	self.position = self.position.move_toward(target.position, flySpeed * delta)
	
	if (!returnToHive and self.position == target.position):
		print("Reached target! Returning to Hive!")
		returnToHive = true
		target = hive
	
	if (returnToHive and self.position == target.position):
		print("Returned to the hive!")
		target = null
	pass
