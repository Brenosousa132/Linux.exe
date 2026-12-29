extends PanelContainer

@onready var btn_amigo: Button = $hbox/vbox/VBoxContainer/amigo
@onready var btn_desconhecido: Button = $hbox/vbox/VBoxContainer/descocnhecido
@onready var texto_msg: RichTextLabel = $hbox/VBoxContainer/texto_msm
@onready var text_bar = $hbox/VBoxContainer/digitando
var frase_atual: String = ""

func _ready() -> void:
	btn_amigo.pressed.connect(func(): aparecer_mensagem("amigo"))
	$hbox/VBoxContainer/digitando.visible = false
	
	# 1. Conecta o sinal na função nova (uma única vez)
	text_bar.text_changed.connect(_on_text_bar_changed)
	
	# 2. Espera 3 segundos e INICIA a conversa diretamente
	await get_tree().create_timer(3.0).timeout
	escrever_mensagem("amigo")
	

func _on_x_pressed() -> void:
	texto_msg.clear()
	$hbox/VBoxContainer/digitando.visible = false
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
		{"autor": "amigo", "texto": "beleza então"}
	]
}

func aparecer_mensagem(nome_contato: String) -> void:
	$hbox/VBoxContainer/digitando.visible = true
	texto_msg.clear()
	for msg in mensagem[nome_contato]:
		if msg["autor"] == "eu":
			texto_msg.append_text("[right]" + msg["texto"] + "[/right] \n")
		else:
			texto_msg.append_text("[left]" + msg["texto"]+ "[/left] \n")
			
func escrever_mensagem(contato: String) -> void:
	if not a_escrever.has(contato):
		a_escrever[contato] = []
	for msg in a_escrever[contato]:
		if msg["autor"] == "eu":
			# 1. Define qual frase o jogador tem que digitar agora
			frase_atual = msg["texto"]
			text_bar.text = ""
			text_bar.editable = true
			
			# 2. Fica preso aqui até o jogador apertar Enter COM a frase completa
			while true:
				await text_bar.text_submitted
				if text_bar.text.length() >= frase_atual.length():
					break
			
			# 3. Limpa a barra depois que ele enviou
			frase_atual = ""
			text_bar.text = ""
			text_bar.editable = false
		else:
			# Pequena pausa para simular o amigo respondendo
			await get_tree().create_timer(1.2).timeout
			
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
