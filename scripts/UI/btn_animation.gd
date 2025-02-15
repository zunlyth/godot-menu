extends TextureButton

#@onready var container: VBoxContainer = $"../.."
@onready var saves: VBoxContainer = $"../../../saves"
@onready var hover_particles: CPUParticles2D = $hover_particles
@onready var snd_click: AudioStreamPlayer2D = $snd_click
@onready var snd_hover: AudioStreamPlayer2D = $snd_hover
@onready var txt_button: RichTextLabel = $txt_button

func _on_mouse_entered() -> void:
	# Particles logic
	snd_hover.play()
	hover_particles.emitting = true
	txt_button.text = "[wave amp=59 freq=2]Play[wave]"
	print("Hovered")


func _on_mouse_exited() -> void:
	# Particles logic
	hover_particles.emitting = false
	txt_button.text = "Play"

func _on_pressed() -> void:
	#container.position = Vector2(-497, 259)
	#saves.position = Vector2(84.0, 225.0)
	snd_click.play()
	#container.position.x = -497
	#saves.position.x = 84
	print("Pressed")

func _on_btn_credits_pressed() -> void:
	snd_click.play()
	#container.visible = false

func _on_btn_exit_pressed() -> void:
	snd_click.play()
	get_tree().quit()


func _on_ready() -> void:
	txt_button.text = "loooooooool"
