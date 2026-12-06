extends RigidBody2D


# The player or other object that fired this, for score.
var source : Node = null


func exit_map() -> void:
	queue_free()


func hit_target(points: int) -> bool:
	source.add_score(points)
	queue_free()
	return true
