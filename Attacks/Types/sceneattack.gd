class_name SceneAttack
extends Attack

@export var scene : PackedScene

func run(attacker : LevelAttacker):
	var obj = scene.instantiate()
	attacker.add_child(obj);