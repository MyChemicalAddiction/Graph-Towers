extends Node2D

'''
Modifies the position of a trajectory to match the sprite of the tower.
'''

@export var trajectory: Node;
@export var sprite: AnimatedSprite2D

## Maps frames of the Animated Sprite to the corresponding position of the trajectory.
## The int key represents the numbered frame of the animated sprite.
## The first two values of the Vector3 represent the 2d position for the starting point of the trajectory.
## The third point of the Vector3 represents whether it's pointed up (-1) or down (1).
@export var positions_dict: Dictionary[int, Vector3] 

func _ready():
	trajectory.set_pos(positions_dict[sprite.frame])
