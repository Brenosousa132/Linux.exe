extends PanelContainer


@onready var pesquisado = $".."
@onready var tema = $VBoxContainer/titulo
@onready var conteudo = $VBoxContainer/conteudo
@onready var btn_voltar = $VBoxContainer/HBoxContainer/voltar_pag

func _ready() -> void:
	pesquisado.abrir_pesquisa.connect(abrir_aba)
	btn_voltar.pressed.connect(func(): self.visible = false)
	
	
var pesquisas: Dictionary = {
	"noticias": [
		{"titulo": "Últimas Notícias:", "conteudo": 
	"Há o que parece ser um hacker tentando invadir os computadores alheios e assustando os usuários.
Relatos de pessoas atacads disseram que foram vítimas desses ataques alegaram que o hacker deixava notas
em arquivos .txt. As pessoas que leram o conteúdo desse arquivo ficaram mais agressivas sem motivo
aparente. Ainda estamos tentando rastrear o suposto invasor, o que conseguimos atú agora é que ele
ataca computadores com sistema operacional Linux. Caso seja usuério de um, tome cuidado."},
	],
}
	
func abrir_aba(titulo: String) -> void:
	for ttl in pesquisas[titulo]:
		tema.text = ttl["titulo"]
		conteudo.text = ttl["conteudo"]
	self.visible = true
			
