extends Button

var janela = false

func _on_x_pressed() -> void:
	if not janela:
		$imagem.visible = not $imagem.visible
		janela = not janela
