extends PanelContainer


@onready var label_titulo = $HBoxContainer/titulo
@onready var conteudo_texto = $VBoxContainer/texto
@onready var btn_fechar = $HBoxContainer/X


func _ready() -> void:
	btn_fechar.pressed.connect(queue_free)
	

func configurar(titulo: String, conteudo: String) -> void:
	label_titulo.text = titulo
	conteudo_texto.text = conteudo
