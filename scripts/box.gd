extends StaticBody2D

var destroyed := false

@onready var animation: AnimationPlayer = $AnimationPlayer

func _process(_delta: float) -> void:
	if destroyed:
		animation.play("break")
