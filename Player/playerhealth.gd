class_name PlayerHealth
extends Node2D

@export var maxHealth : float;
@export var collider : Area2D;
@export var controller : PlayerController
var health : float;

func _ready() -> void:
	health = maxHealth;
	
	if (collider == null):
		var children = find_children("*", "Area2D", true, false);
		if (len(children) == 0):
			print("No Area2D child")
		else:
			collider = children[0]
			
	if (controller == null):
		var p : Node = get_parent();
		while !(p is PlayerController):
			if (p == null):
				print("No PlayerController ancestor")
			p = p.get_parent();
		
			
	collider.area_entered.connect(colliderEntered)

	
func colliderEntered(area : Area2D) -> void:
	if (area is PlayerCollider):
		pass
	if (area is HazardCollider):
		var hazard: HazardCollider = area as HazardCollider;
		health -= hazard.damage
		if (health <= 0):
			health = 0;
			die(hazard)
			
func _process(Δt : float) -> void:
	#print(health);
	health = health;
		
		
func die(killer : Area2D):
	controller.dead = true
