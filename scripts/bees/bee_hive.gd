class_name BeeHive
extends Node2D

var queen: QueenBee

var numberOfLarva: int
var numberOfWorkers: int

var stress: int

@export var testWorker: Bee
@export var testTarget: Node2D

func _ready() -> void:
	print("Spawning bee...")
	SpawnBee()
	print("Bee spawned!")


func SpawnBee() -> void:
	var newBee: Bee = Bee.new()
	if (testTarget != null):
		newBee.target = testTarget
	newBee.hive = self
	self.add_child(newBee)
