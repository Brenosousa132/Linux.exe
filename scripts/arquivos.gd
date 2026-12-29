extends PanelContainer

signal arquivo_selecionado(titulo: String, conteudo: String)
@onready var box_botoes =  $HBoxContainer2/BoxContainer
@onready var p_notas = $HBoxContainer2/VboxContainer/Notas
var pasta_atual: String = ""
@onready var lixeira = $HBoxContainer2/VboxContainer/Lixeira


func _on_x_pressed() -> void:
	self.visible = false
	
var arquivos: Dictionary = {
	"notas": [
		{"nome": "Diário", "conteudo": "Dia 1: Algo estranho aconteceu hoje. Enquanto estava organizando minha pasta, percebo que havia um arquivo.txt
	 que eu não me lembro de ter o criado. Joguei esse arquivo na lixeira.
	Depois de um tempo eu o vejo novamente no mesmo lugar onde estava antes. Não sei se é aqueles tipo de
	arquivo que quando tentamos deletá-lo o sistema impede. Mas enfim, estou ignorando-o no momento."},
	{"nome": "Lista_tarefas", "conteudo": "Lista de tarefas para fazer:
		Jogar jogos
		Var mensagens
		Essas coisas"}
	],
	"lixeira": [
		{"nome": "HIJJBTbiuykLJK", "conteudo": "Você me acessou :)"},
	]
}


func abrir_pasta(nome: String) -> void:
	if pasta_atual == nome:
		return
		
	# Limpa os botões da pasta anterior caso mude de pasta.
	for botao in box_botoes.get_children():
		botao.get_parent().remove_child(botao)
		
	# Adiiona os botões de acordo com o Dictionary arquivos.
	for arquivo in arquivos[nome]:
		var botao = Button.new()
		box_botoes.add_child(botao)
		botao.text = arquivo["nome"]
		pasta_atual = nome
		var _conteudo: String = arquivo["conteudo"]
		botao.pressed.connect(func(): abrir_nota(botao.text, _conteudo))
		
		
func _ready() -> void:
	p_notas.pressed.connect(func(): abrir_pasta("notas"))
	lixeira.pressed.connect(func(): abrir_pasta("lixeira"))
	
	for button in box_botoes.get_children():
		button.pressed.connect(func(): abrir_nota(pasta_atual, button.text))
	
# Tem aue emitir um sinal para a cena Tela_princ por causa do tamanho da tela, provavelmente vou arrumar isso.
func abrir_nota(nome: String, conteudo: String):
	arquivo_selecionado.emit(nome, conteudo)
