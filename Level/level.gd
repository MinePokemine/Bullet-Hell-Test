class_name Level
extends Resource

@export_category("Metadata")
@export var name : String
@export var difficulty : Difficulty

@export_category("Gameplay")
@export var attacks : Array[Attack]
@export var tickLength : float

enum Difficulty{ TUTORIAL, EASY, STANDARD, HARD, IMPOSSIBLE }