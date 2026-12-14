extends CharacterBody2D

@onready var player: CharacterBody2D = $"../CharacterBody2D"
@onready var area: Area2D = $Area2D
@onready var collarea: CollisionShape2D = $Area2D/CollisionShape2D

var speed = 150
var exploding = false
var dmg = 15 * Cranked.enemydmgmulti


func _ready() -> void:
	collarea.shape = collarea.shape.duplicate()


func _physics_process(delta: float) -> void:
	if exploding:
		collarea.shape.radius += 0.1
		speed += 1

	if is_instance_valid(player):
		var dir = global_position.direction_to(player.global_position)
		velocity = dir * speed
		move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if is_instance_valid(body) and body.has_method("player") and not exploding:
		exploding = true
		collarea.set_deferred("disabled", false)

		var tween = create_tween()
		tween.set_loops()
		tween.tween_property(self, "modulate", Color(1, 0, 0, 1), 0.3)
		tween.tween_property(self, "modulate", Color(1, 1, 1, 1), 0.3)

		await get_tree().create_timer(5.0).timeout

		for i in area.get_overlapping_bodies():
			if is_instance_valid(i) and i.has_method("take_dmg"):
				i.take_dmg(dmg)
				if i.has_method("knockback"):
					i.knockback(global_position.direction_to(i.global_position))

		Cranked.enemies -= 1
		queue_free()
