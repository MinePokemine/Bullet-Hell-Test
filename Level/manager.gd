class_name LevelManager
extends Node2D

@export var level : Level
@export var player : PlayerController
var t : float

func _ready() -> void:
	if (player == null):
		var children = get_children()
		for child in children: if child is PlayerController:
			player = child;
			break;

func _process(Δt: float) -> void:
	t += Δt;
	if (t > level.tickLength):
		print("Attacking")
		t -= level.tickLength;
		var a : Attack = level.attacks[randi_range(0, len(level.attacks) - 1)];
		a.run(self);
