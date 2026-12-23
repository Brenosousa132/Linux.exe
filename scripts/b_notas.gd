extends PanelContainer

var salvar = false

func _on_x_pressed() -> void:
	salvar = false
	self.visible = false
	

func _on_salvar_pressed() -> void:
	salvar = true
