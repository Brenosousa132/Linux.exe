extends PanelContainer

@onready var btn_amigo: Button = $hbox/vbox/VBoxContainer/amigo
@onready var btn_desconhecido: Button = $hbox/vbox/VBoxContainer/descocnhecido
@onready var texto_msg: RichTextLabel = $hbox/VBoxContainer/texto_msm

func _ready() -> void:
	btn_amigo.pressed.connect(func(): aparecer_mensagem("amigo"))
	btn_desconhecido.pressed.connect(func(): aparecer_mensagem("desconhecido"))
	$hbox/VBoxContainer/digitando.visible = false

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
	"desconhecido": [
		{"autor": "outro", "texto": "Desconhecido: 
Eu vejo você enquanto você dorme \n"},
		{"autor": "eu", "texto": "quem é você? \n"},
		{"autor": "outro", "texto": "Desconhecido: 
Logo logo você saberá... \n"},
	],
}


func aparecer_mensagem(nome_contato: String) -> void:
	$hbox/VBoxContainer/digitando.visible = true
	texto_msg.clear()
	for msg in mensagem[nome_contato]:
		if msg["autor"] == "eu":
			texto_msg.append_text("[right]" + msg["texto"] + "[/right] \n")
		else:
			texto_msg.append_text("[left]" + msg["texto"]+ "[/left] \n")
			
