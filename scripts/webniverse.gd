extends PanelContainer

signal abrir_pesquisa(titulo: String)

@onready var bar_pesq = $VBoxContainer/barra_pesquisa
@onready var resultados = $VBoxContainer/res_possiveis

@onready var btn_res1 = $VBoxContainer/res_possiveis/resultado
@onready var btn_x = $x

func _ready() -> void:
	bar_pesq.text_changed.connect(aparecer_resultados)
	btn_res1.pressed.connect(func(): pesquisar(btn_res1.text))
	btn_x.pressed.connect(func(): fechar_aba())
	
func corrigir_acentos(texto: String):
	var acentos: Dictionary = {
		"á": "a", "ã": "a", "à": "a",
		"é": "e", "è": "e",
		"í": "i", "ĩ": "i", "ì": "i",
		"õ": "o", "ó": "o",
		"ú": "u",
	}
	var resultado: String = texto.to_lower().strip_edges()
	for com_acento in acentos:
		resultado = resultado.replace(com_acento, acentos[com_acento])
	return resultado
	
func aparecer_resultados(novo_texto: String) -> void:
	resultados.visible = novo_texto.strip_edges() != ""
	
func pesquisar(link: String):
	link = corrigir_acentos(link)
	abrir_pesquisa.emit(link)
	
func fechar_aba() -> void:
	bar_pesq.clear()
	$Janela_pesquisa.visible = false
	self.visible = false

	
