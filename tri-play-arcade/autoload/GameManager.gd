extends Node

var coins: int = 0

func add_coin() -> void:
	coins += 1
	print("Загальний баланс монет: ", coins)
