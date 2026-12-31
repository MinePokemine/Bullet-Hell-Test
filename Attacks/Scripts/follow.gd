@tool
class_name Follower
extends Node2D

# -- Exported Variables --
@export var attack : AttackScene
@export_group("Target Settings")
@export var targetType : TargetType:
	set(value):
		notify_property_list_changed();
		targetType = value;
@export var 物targetNode : Node2D:
	get: return targetNode;
	set(value): targetNode = value;
var targetNode : Node2D
@export var 置targetPosition : Vector2:
	get: return targetPosition;
	set(value): targetPosition = value;
var targetPosition : Vector2

@export_group("Movement Properties")
@export var moveSpeed : float

func _validate_property(property: Dictionary) -> void:
	if (typePrefixes.values().has(property.name.split("")[0])):
		if (typePrefixes[targetType] != property.name.split("")[0]):
			property.usage = PROPERTY_USAGE_STORAGE
		else:
			print(property.name)
			property.name = "".join(property.name.split("").slice(1))
			print(property.name)

# -- Runtime Variables --
var goal : Vector2

func defineGoal():
	match (targetType):
		TargetType.NONE:
			goal = position;
		TargetType.NODE:
			goal = targetNode.position;
		TargetType.PLAYER:
			goal = attack.manager.player.position;
			

func _process(delta: float) -> void:
	if (Engine.is_editor_hint()):
		pass
	else:
		defineGoal();
		var move := (goal - position).normalized() * moveSpeed * delta
		position += move
	

enum TargetType {NONE, NODE, POSITION, PLAYER}
var typePrefixes: Dictionary[TargetType, String] = {TargetType.NONE: "無", TargetType.NODE: "物", TargetType.POSITION: "置", TargetType.PLAYER: "人"}