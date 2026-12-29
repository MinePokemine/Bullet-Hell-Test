class_name LevelManager
extends Node

@export var level : Level

var time : float = 0

func _ready() -> void:
	pass;

func _process(Δt: float) -> void:
	time += Δt;
	
	
