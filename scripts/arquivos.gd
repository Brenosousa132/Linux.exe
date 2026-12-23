extends PanelContainer

signal arquivo_selecionado(titulo: String, conteudo: String)
@onready var btn_diario =  $HBoxContainer2/BoxContainer/Arquivo1

func _on_x_pressed() -> void:
	self.visible = false
	
var lista_arquivos: Dictionary = {
	"diario.txt": "Dia 1: Algo estranho aconteceu hoje. Enquanto estava organizando minha pasta, percebo que havia um arquivo.txt
	 que eu não me lembro de ter o criado. Joguei esse arquivo na lixeira.
	Depois de um tempo eu o vejo novamente no mesmo lugar onde estava antes. Não sei se é aqueles tipo de
	arquivo que quando tentamos deletá-lo o sistema impede. Mas enfim, estou ignorando-o no momento.",
}

func _ready() -> void:
	btn_diario.pressed.connect(func(): abrir_nota("Diário.txt"))
	
func abrir_nota(nome_arquivo: String) -> void:
	var texto = lista_arquivos["diario.txt"]
	arquivo_selecionado.emit(nome_arquivo, texto)
	
	
