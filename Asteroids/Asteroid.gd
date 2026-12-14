extends RigidBody2D


## List of parts to spawn when destroyed.
@export var part_scenes: Array[PackedScene]

## Number of points awarded on destroying.
@export var score_value: int = 1


# TODO: Make pickups more dynamic.
const LIFE_PICKUP: PackedScene = preload("res://Pickups/Lives/LifePickup.tscn")


func exit_map() -> void:
	queue_free()


func _spawn_parts() -> void:
	for i in randi_range(2, 6):
		var part: RigidBody2D = (part_scenes.pick_random() as PackedScene).instantiate()

		part.position = position
		part.rotation = randf() * 2 * PI
		part.linear_velocity = linear_velocity.rotated(randf_range(-PI / 6, PI / 6)) * randf_range(0.9, 1.5)
		part.angular_velocity = randf_range(PI / 4.0, PI / 3.0) * (randi_range(0, 2) - 1)

		get_parent().add_child.call_deferred(part)


func _spawn_pickup() -> void:
	# Spawn a life with a probability of 0.25.
	if randf() <= 0.25:
		var pickup: Node2D = LIFE_PICKUP.instantiate()

		pickup.position = position

		get_parent().add_child.call_deferred(pickup)


func _on_detector_body_entered(body: Node2D) -> void:
	if not visible:
		return

	if body.has_method(&"hit_target") and body.hit_target(score_value):
		visible = false
		_spawn_parts()
		_spawn_pickup()
		queue_free()
	elif body.has_method(&"collide_target") and body.collide_target(self):
		# TODO: React to hitting player.
		pass
