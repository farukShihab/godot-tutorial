extends Node

var score=0
var total_coins=15

@onready var coin_num: Label = $"../CoinsCollected/CoinNum"
@onready var label_7: Label = $"../Labels/Label7"

@onready var button: Button = $"../Button"

func add_point():
	score+=1
	coin_num.text="x"+str(score)
	if(score==total_coins):
		label_7.text="Congrats!!!\nYou have collected\nall the coins!!\nThe tutorial is over"
		button.visible=true
		Engine.time_scale=0.3
		button.button_up.connect(_game_end)
	print(score)

func _restart_game():
	Engine.time_scale=1
	get_tree().reload_current_scene()

func _game_end():
	_restart_game()
