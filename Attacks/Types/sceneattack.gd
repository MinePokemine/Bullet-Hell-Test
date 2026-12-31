class_name SceneAttack
extends Attack

@export var scene : PackedScene

func run(manager : LevelManager):
	var obj = scene.instantiate()
	manager.add_child(obj);
	if (obj is AttackScene):
		var atk : AttackScene = obj as AttackScene;
		atk.manager = manager;