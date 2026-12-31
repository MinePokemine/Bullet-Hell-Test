class_name PlayerController
extends Node2D

@export var level : LevelManager

@export var speed : float
@export var accel : float
@export var decel : float

var velL: float = 0
var velR: float = 0
var velU: float = 0
var velD: float = 0

var dead : bool = false

func _process(Δt: float) -> void:
	if (dead):
		return
	
	if (Input.is_action_pressed("Left" )): velL = min(1, velL + accel + decel);
	if (Input.is_action_pressed("Right")): velR = min(1, velR + accel + decel);
	if (Input.is_action_pressed("Up"   )): velU = min(1, velU + accel + decel);
	if (Input.is_action_pressed("Down" )): velD = min(1, velD + accel + decel);
	
	position += Vector2.LEFT  * speed * velL * Δt;
	position += Vector2.RIGHT * speed * velR * Δt;
	position += Vector2.UP    * speed * velU * Δt;
	position += Vector2.DOWN  * speed * velD * Δt;
	
	velL = max(0, velL - decel);
	velR = max(0, velR - decel);
	velU = max(0, velU - decel);
	velD = max(0, velD - decel);