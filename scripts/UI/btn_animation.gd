extends TextureButton

@export var text = "no_text"

@onready var txt_button: RichTextLabel = $MarginContainer/txt_button
@onready var ptc_hover: CPUParticles2D = $MarginContainer/ptc_hover
@onready var ptc_inbutton: CPUParticles2D = $MarginContainer/ptc_inbutton
@onready var snd_click: AudioStreamPlayer2D = $MarginContainer/snd_click
@onready var snd_hover: AudioStreamPlayer2D = $MarginContainer/snd_hover


func _ready():
	txt_button.text = text

func _on_mouse_entered() -> void:
	snd_hover.play()
	#ptc_hover.emitting = true
	ptc_inbutton.emitting = true
	txt_button.text = "[shake rate=8.5 level=10 connected=1]%s[/shake]" % text

func _on_mouse_exited() -> void:
	#ptc_hover.emitting = false
	ptc_inbutton.emitting = false
	txt_button.text = text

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
