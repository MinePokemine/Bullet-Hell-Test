class_name Destruct
extends Timer

@export var toDestruct : Node

func _ready() -> void:
	timeout.connect(sTimeout);

func sTimeout() -> void:
	queue_free();
	toDestruct.queue_free();