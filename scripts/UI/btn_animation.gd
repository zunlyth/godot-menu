extends Button

@onready var particles: CPUParticles2D = $GPUParticles2D
@onready var line: Line2D = $Line2D
@onready var container: VBoxContainer = $"../.."
@onready var saves: VBoxContainer = $"../../../saves"


# Pending (To the expanding line)
var start := Vector2(81, 342)
var end := Vector2(255, 342)

func _ready():
	# Expanding line start
	line.points = [start, end]

func _on_mouse_entered() -> void:
	# Particles logic
	particles.emitting = true


func _on_mouse_exited() -> void:
	# Particles logic
	particles.emitting = false

func _on_pressed() -> void:
	container.position = Vector2(-497, 259)
	saves.position = Vector2(84.0, 225.0)

func _on_btn_credits_pressed() -> void:
	container.visible = false

func _on_btn_exit_pressed() -> void:
	get_tree().quit()
