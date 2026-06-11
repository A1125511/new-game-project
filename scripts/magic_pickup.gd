extends Area2D
## 魔法道具：玩家碰到後解鎖魔法球攻擊。

const Sfx := preload("res://scripts/sfx.gd")

var _collected := false

@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	var bob := create_tween().set_loops()
	bob.tween_property(sprite, "position:y", sprite.position.y - 5.0, 0.65) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	bob.tween_property(sprite, "position:y", sprite.position.y, 0.65) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)


func _on_body_entered(body: Node) -> void:
	if _collected or not body.is_in_group("player"):
		return
	_collected = true
	Sfx.play(self, "power_up", -4.0)
	if body.has_method("unlock_magic"):
		body.unlock_magic()
	set_deferred("monitoring", false)
	var tw := create_tween()
	tw.tween_property(self, "scale", Vector2.ZERO, 0.2).set_trans(Tween.TRANS_BACK)
	tw.parallel().tween_property(self, "modulate:a", 0.0, 0.2)
	tw.tween_callback(queue_free)
