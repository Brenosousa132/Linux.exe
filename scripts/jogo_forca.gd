extends PanelContainer

@onready var box_label = $HBox
@onready var btn_reiniciar = $REINICIAR
@onready var x = $X
var palavras: Array = ["GATO", "PEIXE", "GARRAFA", "LAPIS", "ESTOU AQUI"]
var palavra: Array

func _ready() -> void:
	gerar_palavras()
	btn_reiniciar.pressed.connect(gerar_palavras)
	x.pressed.connect(func(): fechar_jogo())
	


func gerar_palavras() -> void:
	
	# Antes de começar o jogo, devemos limpar a Array palavra e tirar os filhos caso fique salvo uma partida anterior
	palavra.clear()
	for label in box_label.get_children():
		label.get_parent().remove_child(label)
		
	var _palavra = palavras.pick_random()
	
	# Com a palavra sorteada, vamos separar cada letra na Array palavra e adicionar uma Label ao HBox
	for letra in _palavra:
		palavra.append(letra)
		var label = Label.new()
		label.add_theme_font_size_override("font_size", 50)
		label.text = "_"
		box_label.add_child(label)
		
func _unhandled_input(event: InputEvent) -> void:
	
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode >= KEY_A and event.keycode <= KEY_Z:
			var letra = OS.get_keycode_string(event.keycode)
			verificar_letra(letra)

func verificar_letra(letra: String) -> void:
	var cont = 0
	for label in box_label.get_children():
		if palavra[cont] == letra:
			label.text = letra
		cont += 1
		
func fechar_jogo() -> void:
	palavra.clear()
	for label in box_label.get_children():
		label.get_parent().remove_child(label)
	self.visible = false
	
