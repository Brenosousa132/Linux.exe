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
	"forum linuxbr": [
		{"titulo": "Fórum LinuxBR",
		"conteudo": "Brics123:
			Quero a ajuda de vocês. Ultimamente estou notando algumas coisas estranhas no meu computador, como
			arquivos aparecendo do nada, janelas estranhas que ficam piscando na tela, fotos assustadoras, essas
			coisas. Isso está me deixando louco, não sei se é um vírus ou algo do tipo, mas não lembro de ter
			baixado alguma coisa de suspeito, será que é um hacker? Alguem me ajuda.
			
COMENTÁRIOS:
	Ronaldo: Não sei como posso te ajudar, pois estou com esse mesmo problema e também estou tentando encontrar
	uma solução. Pelo que eu sei ele invade o terminal e escreve alguns comandos que eu nem sabia que existia.
	Ele usa esses comandos para brincar com a pessoa.
	
	Gleds: Cara, eu também estou nessa mesma luta kkk
	
	Anonnimus: Acho que sei o que pode te ajudar, andei pesquisando bem afundo e encontrei um site que pode ajudar.
	Basicamente é um site falando exatamente sobre esse problema que vem atormentando as pessoas. Caso tenha tentando
	entrar no site e você seja bloqueado, vou estar deixando o comando para executar no terminal.
	Primeiro liste os usuários logados no seu Linux, caso encontre alguem que não lembre de ter logado, use o seguite
	comando: skf logout 'nome-usuário'
	Isso vai fazer com que force o usuário sair da sua lista de usuários com permissão ao acesso do seu computador
	"}
	]
}
	
func abrir_aba(titulo: String) -> void:
	for ttl in pesquisas[titulo]:
		tema.text = ttl["titulo"]
		conteudo.text = ttl["conteudo"]
	self.visible = true
			
