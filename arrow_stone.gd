extends Node2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

@export var float_height: float = 6.0
@export var float_speed: float = 3.0

var base_y: float = 0.0
var time: float = 0.0

func _ready():
	base_y = position.y
	anim.play("guide")

func _process(delta):
	time += delta
	position.y = base_y + sin(time * float_speed) * float_height
