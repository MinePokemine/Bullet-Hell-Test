class_name LevelAttacker
extends Node2D

var level : Level
var t : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _process(dt: float) -> void:
	t += dt;
	if (t > level.tickLength):
		t -= level.tickLength;
		var a : Attack = level.attacks[randi_range(0, len(level.attacks))];
		a.run();