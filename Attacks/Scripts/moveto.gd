class_name MoveTo
extends Node2D

@export var target : Node2D
@export var lengthTime : float

var movement : Vector2
var time : float = 0

func _ready() -> void:
	movement = target.position - position;
	
func _process(delta: float) -> void:
	if (time < 0): return;
	time += delta;
	
	if (time >= lengthTime):
		time = -1;
		position = target.position;
		return;
	
	position += movement * (delta / lengthTime);
	