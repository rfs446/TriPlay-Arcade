extends Area2D

# Сила підкидання (у гравця звичайний стрибок -450, тому -750 підкине майже вдвічі вище)
@export var bounce_force: float = -700.0

func _on_body_entered(body: Node2D) -> void:
	# Перевіряємо, чи це персонаж (у нього є властивість velocity)
	if body.name == "Player" and "velocity" in body:
		body.velocity.y = bounce_force
