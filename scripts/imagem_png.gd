extends Button

#Tira a visibilidade da imagem

func _on_x_pressed() -> void:
		$imagem.visible = not $imagem.visible
