extends TextureButton

@onready var particles: CPUParticles2D = $GPUParticles2D
#@onready var container: VBoxContainer = $"../.."
@onready var saves: VBoxContainer = $"../../../saves"
@onready var hover_sound: AudioStreamPlayer2D = $"../../../hoverSound"
@onready var click_sound: AudioStreamPlayer2D = $"../../../clickSound"
@onready var rich_text_label: RichTextLabel = $RichTextLabel

func _on_mouse_entered() -> void:
	# Particles logic
	hover_sound.play()
	particles.emitting = true
	rich_text_label.text = "[wave amp=59 freq=2]Play[wave]"
	print("Hovered")


func _on_mouse_exited() -> void:
	# Particles logic
	particles.emitting = false
	rich_text_label.text = "Play"

func _on_pressed() -> void:
	#container.position = Vector2(-497, 259)
	#saves.position = Vector2(84.0, 225.0)
	click_sound.play()
	#container.position.x = -497
	saves.position.x = 84
	print("Pressed")

func _on_btn_credits_pressed() -> void:
	click_sound.play()
	#container.visible = false

func _on_btn_exit_pressed() -> void:
	click_sound.play()
	get_tree().quit()
