class_name Event
extends Resource

var object : PackedScene
var duration : int

func run() -> Node:
	var n: Node = object.instantiate()
	return n