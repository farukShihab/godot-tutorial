extends Button

@export var action_name := "jump"

func _ready():
	button_down.connect(_on_down)

func _on_down():
	Input.action_press(action_name)
