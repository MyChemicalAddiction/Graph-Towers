extends Node2D
class_name IsometricLine

'''
Manually draws an isometric line according to the set export variables.
'''

@export var length: int = 60
@export var thickness: int = 1
@export var color: Color = Color.DARK_RED

func _draw() -> void:
	var x := 0
	var y := 0
	for i in range(length):
		# pattern: two pixels right, one pixel down
		var pattern := i % 3

		# draw a filled pixel block
		draw_rect(Rect2(x * thickness, y * thickness, thickness, thickness), color, true)

		# move along the isometric pattern
		if pattern == 0 or pattern == 1:
			x += 1
		else:
			y += 1

func set_pos(new_pos: Vector3): ## Used to set the position of the trajectory (as communicated by AnimatedSpriteFrameListener)
	pass
