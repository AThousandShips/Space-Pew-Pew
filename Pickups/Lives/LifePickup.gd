extends Area2D


@onready var life_sprite: Sprite2D = $LifeSprite


const LIFE_AMOUNT: int = 1


# Timeout for despawning this, in seconds.
const TIMEOUT: float = 10.0
const PULSE_DELAY: float = TIMEOUT / 2.0
const PULSE_TIME_SLOW: float = TIMEOUT / 4.0
const PULSE_TIMES_SLOW: int = 4
const PULSE_TIME_FAST: float = TIMEOUT / 4.0
const PULSE_TIMES_FAST: int = 6

# Rotation speed, in radians per second.
const ROTATE_SPEED: float = PI / 3.0


var life_tween: Tween


func _ready() -> void:
	life_tween = get_tree().create_tween()

	# Pulse after 50% of timeout, pulse faster and faster.
	var pulse_tween_slow := get_tree().create_tween().set_trans(Tween.TRANS_SINE)
	pulse_tween_slow.set_ease(Tween.EASE_OUT).tween_property(life_sprite, ^"modulate", Color(1, 1, 1, 0.25), PULSE_TIME_SLOW / (PULSE_TIMES_SLOW * 2.0))
	pulse_tween_slow.set_ease(Tween.EASE_IN).tween_property(life_sprite, ^"modulate", Color(1, 1, 1, 1), PULSE_TIME_SLOW / (PULSE_TIMES_SLOW * 2.0))
	pulse_tween_slow.set_loops(PULSE_TIMES_SLOW)

	var pulse_tween_fast := get_tree().create_tween().set_trans(Tween.TRANS_SINE)
	pulse_tween_fast.set_ease(Tween.EASE_OUT).tween_property(life_sprite, ^"modulate", Color(1, 1, 1, 0.25), PULSE_TIME_FAST / (PULSE_TIMES_FAST * 2.0))
	pulse_tween_fast.set_ease(Tween.EASE_IN).tween_property(life_sprite, ^"modulate", Color(1, 1, 1, 1), PULSE_TIME_FAST / (PULSE_TIMES_FAST * 2.0))
	pulse_tween_fast.set_loops(PULSE_TIMES_FAST)

	life_tween.tween_interval(PULSE_DELAY)
	life_tween.tween_subtween(pulse_tween_slow)
	life_tween.tween_subtween(pulse_tween_fast)
	life_tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT).tween_property(life_sprite, ^"modulate", Color(1, 1, 1, 0.0), PULSE_TIME_FAST / (PULSE_TIMES_FAST * 2.0))
	life_tween.tween_callback(_timeout)


func _timeout() -> void:
	visible = false
	queue_free()


func _process(delta: float) -> void:
	# Rotate constantly.
	life_sprite.rotation += ROTATE_SPEED * delta


func _on_body_entered(body: Node2D) -> void:
	if not visible:
		return

	if body.has_method(&"pick_up_life") and body.pick_up_life(LIFE_AMOUNT):
		visible = false
		queue_free()
