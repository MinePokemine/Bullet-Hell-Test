class_name LevelAttacker
extends Node2D

@export var level : Level
var t : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _process(Δt: float) -> void:
	t += Δt;
	if (t > level.tickLength):
		print("Attacking")
		t -= level.tickLength;
		var a : Attack = level.attacks[randi_range(0, len(level.attacks) - 1)];
		a.run(self);
