extends PanelContainer

@onready var btn_amigo: Button = $VBoxContainer/hbox/vbox/VBoxContainer/amigo
@onready var texto_msg: RichTextLabel = $VBoxContainer/hbox/VBoxContainer/texto_msm
@onready var text_bar = $VBoxContainer/hbox/VBoxContainer/digitando
@onready var bmax = $VBoxContainer/HBoxContainer/max
@onready var bmin = $VBoxContainer/HBoxContainer/min
var frase_atual: String = ""
var maximizada: bool = true
var pos_anterior: Vector2 = Vector2.ONE
var arrastando:bool = false
var offest: Vector2 = Vector2.ZERO


func _ready() -> void:
	btn_amigo.pressed.connect(func(): aparecer_mensagem("amigo"))
	text_bar.visible = false
	bmax.pressed.connect(max_janela)
	bmin.pressed.connect(min_janela)
	
	# 1. Conecta o sinal na função nova (uma única vez)
	text_bar.text_changed.connect(_on_text_bar_changed)

func _on_x_pressed() -> void:
	texto_msg.clear()
	text_bar.visible = false
	self.visible = false

var mensagem: Dictionary = {
	"amigo": [
		{"autor": "outro", "texto": "Amigo: 
Eai cumparça, e aquele negocinho que faz trluu. Jogue na minha papaia. \n"},
		{"autor": "eu", "texto": "Eai cara, como vão as coisas? \n"},
		{"autor": "outro", "texto": "Amigo: 
Vão bem, e você, como tá esses dias isolados nesse seu covil? \n"},
		{"autor": "eu", "texto": "Bem até, houve algns acontecimentos estranhos, mas nada de muito anormal. \n"},
		{"autor": "outro", "texto": "Amigo: 
Como assim? \n"},
		{"autor": "eu", "texto": "depois te explico \n"},
	],
}

var a_escrever: Dictionary = {
	"amigo": [
		{"autor": "amigo", "texto": "Ei cara, me conta, o que está acontecendo."},
		{"autor": "eu", "texto": "Não foi nada"},
		{"autor": "amigo", "texto": "beleza então"},
		{"autor": "acabou"},
		
		{"autor": "eu", "texto": "Ei cara, preciso de sua ajuda"},
		{"autor": "amigo", "texto": "O que foi mano"}
	]
}

func aparecer_mensagem(nome_contato: String) -> void:
	text_bar.visible = true
	texto_msg.clear()
	for msg in mensagem[nome_contato]:
		if msg["autor"] == "eu":
			texto_msg.append_text("[right]" + msg["texto"] + "[/right] \n")
		else:
			texto_msg.append_text("[left]" + msg["texto"]+ "[/left] \n")
			
func escrever_mensagem(contato: String) -> void:
	if not a_escrever.has(contato):
		a_escrever[contato] = []
	
	# Troquei 'for' pelo 'while', para usar o pop_front() que diminui a lista
	while not a_escrever[contato].is_empty():
		# Já tira o primeiro item da fila aqui em cima
		var msg: Dictionary = a_escrever[contato].pop_front()
		
		# 1. Checa o marcador de pausa ANTES de tentar ler msg["texto"]
		if msg["autor"] == "acabou":
			return
		
		# 2. Lógica de quem está falando
		if msg["autor"] == "eu":
			frase_atual = msg["texto"]
			text_bar.text = ""
			text_bar.editable = true
			
			while true:
				await text_bar.text_submitted
				if text_bar.text.length() >= frase_atual.length():
					break
			
			frase_atual = ""
			text_bar.text = ""
			text_bar.editable = false
		else:
			await get_tree().create_timer(1.2).timeout
		
		# 3. Adiciona no histórico e atualiza a tela
		var nova_msg: Dictionary = {
			"autor": msg["autor"],
			"texto": msg["texto"]
		}
		mensagem[contato].append(nova_msg)
		aparecer_mensagem(contato)


func _on_text_bar_changed(novo_texto: String) -> void:
	if frase_atual == "":
		return # Se não for a vez do jogador digitar, ignora
	
	# Mostra só a quantidade de letras que o jogador já digitou
	var qtd_digitada: int = novo_texto.length()
	text_bar.text = frase_atual.left(qtd_digitada)
	text_bar.caret_column = text_bar.text.length()

func max_janela() -> void:
	if not maximizada:
		pos_anterior = self.position
	self.position = Vector2.ZERO
	self.size = get_viewport_rect().size
	maximizada = true

func min_janela() -> void:
	if maximizada:
		self.size = Vector2(720, 440)
		position = pos_anterior
		maximizada = false

func _on_panel_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		if not maximizada:
			arrastando = true
			self.move_to_front()
			
			offest = self.global_position - event.global_position
		
	if event is InputEventMouseButton and not event.pressed or maximizada:
		arrastando = false
		
	if event is InputEventMouseMotion and arrastando == true:
		global_position = event.global_position + offest
