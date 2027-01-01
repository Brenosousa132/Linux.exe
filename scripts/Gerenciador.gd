extends Node


var sons: Dictionary = {
	"clique_pressed": preload("res://audios/mouse_button_pressed.mp3"),
	"clique_solto": preload("res://audios/mouse_button_solto.mp3"),
	"notificação": preload("res://audios/universfield-new-notification-010-352755.mp3"),
	"som_ambiente": preload("res://audios/matin_records198-cpu-fan-327663.mp3"),
	"efeito_correto": preload("res://audios/freesound_community-correct-choice-43861.mp3"),
	"efeito_vitoria": preload("res://audios/tuomas_data-the-correct-answer-33-183620.mp3")
}

func _ready() -> void:
	var player = AudioStreamPlayer.new()
	player.stream = sons["som_ambiente"]
	add_child(player)
	player.play()

func tocar_som(som: String) -> void:
	
	var player = AudioStreamPlayer.new()
	player.stream = sons[som]
	add_child(player)
	player.play()
	
	player.finished.connect(player.queue_free)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			tocar_som("clique_pressed")
		elif not event.pressed:
			tocar_som("clique_solto")

	
