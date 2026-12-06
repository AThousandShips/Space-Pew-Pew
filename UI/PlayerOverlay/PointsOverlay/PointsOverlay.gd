extends Control


@onready var points_counter := %PointsCounter


func update_points(points: int) -> void:
	points_counter.text = "%dx" % points
