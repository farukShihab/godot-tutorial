extends Node

@onready var mobile_jump: Button = $HBoxContainer/MobileJump
@onready var mobile_left: Button = $HBoxContainer2/MobileLeft
@onready var mobile_right: Button = $HBoxContainer3/MobileRight


@export var jump_action := "jump_touch"
@export var left_action := "move_left"
@export var right_action := "move_right"

func _ready():
	mobile_jump.button_down.connect(_on_down_jump)
	mobile_jump.button_up.connect(_on_up_jump)
	mobile_left.button_down.connect(_on_down_left)
	mobile_left.button_up.connect(_on_up_left)
	mobile_right.button_down.connect(_on_down_right)
	mobile_right.button_up.connect(_on_up_right)

func _on_down_jump():
	Input.action_press(jump_action)
func _on_down_left():
	Input.action_press(left_action)
func _on_down_right():
	Input.action_press(right_action)
	
func _on_up_jump():
	Input.action_release(jump_action)
func _on_up_left():
	Input.action_release(left_action)
func _on_up_right():
	Input.action_release(right_action)
