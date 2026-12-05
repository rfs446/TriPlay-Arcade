extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		GameManager.reset_level_coins()
		get_tree().reload_current_scene.call_deferred()
