@tool
class_name Follower
extends Node2D

# -- Exported Variables --
var attack : AttackScene
var targetType : TargetType:
	set(value):
		notify_property_list_changed();
		targetType = value;
var targetNode : Node2D
var moveSpeed : float
var targetPosition : Vector2

func _get_property_list() -> Array[Dictionary]:
	var properties : Array = [];
	
	properties.append({
		"name": "attack",
		"type": TYPE_OBJECT,
		"usage": PROPERTY_USAGE_DEFAULT,
		"hint": PROPERTY_HINT_NODE_TYPE,
		"hint_string": AttackScene
	})
	
	# - Movement Properties
	properties.append({
		"name": "Movement Properties",
		"type": TYPE_NIL,
		"usage": PROPERTY_USAGE_GROUP,
		"hint_string": "move"
	})
	properties.append({
		"name": "moveSpeed",
		"type": TYPE_FLOAT,
		"usage": PROPERTY_USAGE_DEFAULT,
	})
	
	# - Target Settings
	properties.append({
		"name": "Target Settings",
		"type": TYPE_NIL,
		"usage": PROPERTY_USAGE_GROUP,
		"hint_string": "target"
	})
	properties.append({
		"name": "targetType",
		"type": TYPE_INT,
		"hint": PROPERTY_HINT_ENUM,
		"hint_string": ",".join(TargetType.keys()),
		"usage": PROPERTY_USAGE_DEFAULT
	})
	# targetType == TargetType.NONE
	var noneUsage = PROPERTY_USAGE_DEFAULT if (targetType == TargetType.NONE) else PROPERTY_USAGE_STORAGE;
	# targetType == TargetType.NODE
	var nodeUsage = PROPERTY_USAGE_DEFAULT if (targetType == TargetType.NODE) else PROPERTY_USAGE_STORAGE;
	properties.append({
		"name": "targetNode",
		"type": TYPE_OBJECT,
		"hint": PROPERTY_HINT_NODE_TYPE,
		"hint_string": "Node2D",
		"usage": nodeUsage
	})
	# targetType == TargetType.POSITION
	var posUsage = PROPERTY_USAGE_DEFAULT if (targetType == TargetType.POSITION) else PROPERTY_USAGE_STORAGE;
	properties.append({
		"name": "targetPosition",
		"type": TYPE_VECTOR2,
		"usage": posUsage
	})
	# targetType == TargetType.PLAYER
	var plrUsage = PROPERTY_USAGE_DEFAULT if (targetType == TargetType.PLAYER) else PROPERTY_USAGE_STORAGE;
	
	return properties;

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