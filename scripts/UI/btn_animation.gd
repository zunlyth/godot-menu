extends Button

@onready var particles: CPUParticles2D = $GPUParticles2D
@onready var line: Line2D = $Line2D

var start := Vector2(81, 342)
var end := Vector2(255, 342)

func _ready():
	line.points = [start, end]

func _on_mouse_entered() -> void:
	particles.emitting = true


func _on_mouse_exited() -> void:
	particles.emitting = false
