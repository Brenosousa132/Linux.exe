extends PanelContainer

@onready var bar_pesq = $VBoxContainer/barra_pesquisa
@onready var resultados = $VBoxContainer/res_possiveis
@onready var janela = $janela

@onready var btn_res1 = $VBoxContainer/res_possiveis/resultado
@onready var btn_res2 = $VBoxContainer/res_possiveis/resultado2
@onready var btn_x = $x

var sites: Dictionary = {
	"erro404": preload("res://nodes/j_erro_404.tscn"),
	"noticias": preload("res://nodes/j_noticias.tscn")
	
}

func _ready() -> void:
	bar_pesq.text_changed.connect(aparecer_resultados)
	btn_res1.pressed.connect(func(): pesquisar(btn_res1.text))
	btn_res2.pressed.connect(func(): pesquisar(btn_res2.text))
	btn_x.pressed.connect(func(): fechar_aba())
	bar_pesq.text_submitted.connect(pesquisar)
	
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
	var busca: String = corrigir_acentos(novo_texto)
	
	if busca == "":
		resultados.visible = false
		return
	
	var acertos: bool = false
	for botao in resultados.get_children():
		var nome_site: String = corrigir_acentos(botao.text)
		if nome_site.contains(busca):
			botao.visible = true
			acertos = true
		else:
			botao.visible = false
	resultados.visible = acertos
	
func pesquisar(link: String):
	link = corrigir_acentos(link)
	for filho in janela.get_children():
		filho.queue_free()
		
	if sites.has(link):
		var nova_janela = sites[link].instantiate()
		janela.add_child(nova_janela)
	else:
		var pagina_erro = sites["erro404"].instantiate()
		janela.add_child(pagina_erro)
	bar_pesq.clear()
	
	
func fechar_aba() -> void:
	bar_pesq.clear()
	if janela.get_children() != null:
		for filho in janela.get_children():
			filho.queue_free()
	self.visible = false

	
