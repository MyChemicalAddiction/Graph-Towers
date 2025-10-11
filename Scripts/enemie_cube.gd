extends PathFollow2D

@export var SPEED: float = 50.0
var reached_end = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	progress += SPEED * delta
	if progress_ratio >= 1.0 and not reached_end:
		reached_end = true
		on_reach_end()
		
func on_reach_end():
	#Functionality for later
	queue_free()

func take_damage():
	modulate = Color.RED


func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("bullet"):
		take_damage()
