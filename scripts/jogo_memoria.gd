extends PanelContainer

@onready var X = $X
@onready var btn_reiniciar = $reiniciar
@onready var grade = $GridContainer
var primeiro_btn: Button = null
var segundo_btn: Button = null
var acertos: Array[Button] = []

var minhas_cartas: Array[Texture2D] = [
	preload("res://imagens/gato.jpeg"),
	preload("res://imagens/gato.jpeg"),
	preload("res://imagens/icon.svg"),
	preload("res://imagens/icon.svg"),
	preload("res://imagens/icone_aleatorio.png"),
	preload("res://imagens/icone_aleatorio.png"),
	preload("res://imagens/SHYYTPOSTERS__ MENES - 🇧🇷🤠.jpeg"),
	preload("res://imagens/SHYYTPOSTERS__ MENES - 🇧🇷🤠.jpeg"),
	preload("res://imagens/Tela_fundo.png"),
	preload("res://imagens/Tela_fundo.png")
]

# Conecta todos os botões da grade a função
func _ready() -> void:
	minhas_cartas.shuffle()
	for botao in grade.get_children():
		botao.pressed.connect(func(): ao_clicar_carta(botao))
	embaralhar_cartas()
	
	btn_reiniciar.pressed.connect(func(): reiniciar_jogo(false))
	X.pressed.connect(func(): reiniciar_jogo(true))
	
# Função que revela a carta qeu foi selecionada
func ao_clicar_carta(btn: Button) -> void:
	var imagem1: TextureRect
	var imagem2: TextureRect 
	if primeiro_btn == null:
		primeiro_btn = btn
		primeiro_btn.get_node("Imagem").visible = true
		primeiro_btn.disabled = true
		
	else:
		segundo_btn = btn
		segundo_btn.disabled = true
		
	if primeiro_btn != null and segundo_btn != null:
		imagem1 = primeiro_btn.get_node("Imagem")
		imagem1.visible = true
		
		imagem2 = segundo_btn.get_node("Imagem")
		imagem2.visible = true
		
		for B in grade.get_children():
			B.disabled = true
			
		conferir_vitoria(imagem1, imagem2)
	
# Verifica se o par escolhido possuem as mesmas cartas
func conferir_vitoria(imagem1: TextureRect, imagem2: TextureRect) -> void:
	for B in grade.get_children():
			B.disabled = true
	
	# Marcamos o par certo colocando-os em uma Array
	if imagem1.texture == imagem2.texture:
		acertos.append(primeiro_btn)
		acertos.append(segundo_btn)
		Gerenciador.tocar_som("efeito_correto")
	else:
		await get_tree().create_timer(0.8).timeout
		imagem1.visible = false
		imagem2.visible = false
	
	# Verificamos se o botão foi marcado para cada botão na grade
	var cont = 0
	for B in grade.get_children():
		if not acertos.has(B):
			B.disabled = false
		else:
			cont += 1
		
		# Toca uma musiquinha quando todas as cartas são reveladas
		if cont >= 10:
			Gerenciador.tocar_som("efeito_vitoria")
		
	primeiro_btn = null
	segundo_btn = null
	
func reiniciar_jogo(x: bool) -> void:
	acertos.clear()
	primeiro_btn = null
	segundo_btn = null
	
	for B in grade.get_children():
		B.disabled = false
		B.get_child(0).visible = false
	
	if x:
		self.visible = false
	embaralhar_cartas()

func embaralhar_cartas() -> void:
	minhas_cartas.shuffle()
	var cont: int = 0
	for botoes in grade.get_children():
		botoes.get_node("Imagem").texture = minhas_cartas[cont]
		cont += 1
		
