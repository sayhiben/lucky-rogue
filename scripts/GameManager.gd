extends Node2D

enum GameState {
	MENU,
	PLAYING,
	SHOPPING,
	GAME_OVER
}

var current_state: GameState = GameState.MENU
var current_floor: int = 1
var coins: int = 0
var rent_amount: int = 50
var spins_remaining: int = 10

signal state_changed(new_state: GameState)
signal coins_changed(amount: int)
signal floor_changed(floor: int)

func _ready() -> void:
	print("Lucky Rogue - Game Started")
	print("Current State: MENU")
	
func change_state(new_state: GameState) -> void:
	current_state = new_state
	state_changed.emit(new_state)
	
func add_coins(amount: int) -> void:
	coins += amount
	coins_changed.emit(coins)
	
func pay_rent() -> bool:
	if coins >= rent_amount:
		coins -= rent_amount
		coins_changed.emit(coins)
		return true
	return false
	
func advance_floor() -> void:
	current_floor += 1
	rent_amount = int(rent_amount * 1.5)
	spins_remaining = 10 + current_floor
	floor_changed.emit(current_floor)