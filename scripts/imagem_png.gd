extends Button

var janela = true

func _on_gui_input(event: InputEvent) -> void:
	if janela and event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed and event.double_click:
			$imagem.visible = not $imagem.visible
			janela = not janela


func _on_x_pressed() -> void:
	if not janela:
		$imagem.visible = not $imagem.visible
		janela = not janela
