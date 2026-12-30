extends PanelContainer

@export var historico: RichTextLabel
@export var mensagem: LineEdit
const PROMPT = "[color=green]usuário[color=white]:[color=blue]~[/color]$ "
var nome_app: String
var acessado: bool = false
@onready var x = $VBoxContainer/HBoxContainer/x
@onready var _max = $VBoxContainer/HBoxContainer/max
@onready var _min = $VBoxContainer/HBoxContainer/min
var maximizada: bool = false
var pos_anterior: Vector2 = Vector2.ONE
var arrastando:bool = false
var offest: Vector2 = Vector2.ZERO

# Um dicionário para os aplicativos caso queira abrir via comando
@onready var apps: Dictionary = {
	"Aquivos": $"../arquivos",
	"Mensagens": $"../Chat",
	"Webniverse": $"../Webniverse",
	"jogos": $"../App_games",
}

@onready var arquivos: Dictionary = {
	"diario.txt": "",
	
	"sKjfOPleuKQWn": "[color=red]CRVYUJTGI7VTFVIUKYUHLIkvyfCDTRVJHGFVGHbKBJGFdcytvhjbvkthgcdgjhvnmhgkyuvYRCUTYF
	UITFVYUBHJGHBIyvkgfubyjhKHGYTFJGYHMJbivutifbygjhvtygfvghbvjgkftkjghblgkCRVJTHGB,HJKJUBDVTFHTKGFUDRJTVGRH
	yuvjgfygjhvgbkhlbyuvkyDIRVTFHGBJHNIBLUVTCHGFbuy KFDTVFYUTGKJBHIgvuIFTCYVFGHUGJTrfVYIUGBJKkfvidtyrvkgyhgiuft
	VFYUTVGHGBHJG VDCVtfgyHBUVIDTfgj
	VYIfGHJBUIVYhGH
	VghvYUBIKJhgutbkBTKYJHIyjvhtGBILKUMyT7FTIYUHtjy
	 GFIYVKJHbivygBUIjkhglfvtidrytubgjhLUITFVRGhJYgVTCYFVGBJHGKVfTG
	VFBGUyGVTUYTGYJHBLVGITDRYTFBVICIYKTGYHbigVFIYITUGJK.YHLOT67iutyFYTghF
	ftvygbHJBFYDTRVFYUGHLN GBIYTvhtbyhnJBGIVTYGHGHytyHMOhINJNIjh BN
	b LHJGBNOI
	
	GBIlg BIUL GJKh
	HBI njhUIJBHiuJHNLKhJK
	G BbgIUJNHIJKHN
	
	gBIUGuijHGYUHJBHiuljgbhkjbHINU
	hvgtyubHOFTYGBJHNBGjhlgovuftbugyjhTBUYHG
	tvfgvgbHVGF
	vFVJGKHGYUVHTgH GVYJHGBHIUJVG
	IYGJKHMgVTGfv uhbjgvitghvNVghvGHJVGKYBUJYGVUYHJGYKVHTGHUJBy[/color]"
}

func _ready() -> void:
	x.pressed.connect(fechar)
	_max.pressed.connect(max_janela)
	_min.pressed.connect(min_janela)

# Caso o usuário tenha digitad e enviado para o terminal
func mensagem_enviada(_new_text: String) -> void:
		_ao_digitar(mensagem.text)

# Verificamos e rodamos o devido comando no teminal
func _ao_digitar(texto_bruto: String) -> void:
	# Pegamos o texto e o separamos em comando para parâmetro
	var partes: PackedStringArray = texto_bruto.strip_edges().split(" ",false)
	var cmd = partes[0]
	
	match cmd:
		"":
			escrever(PROMPT)
		"help":
			escrever(PROMPT + texto_bruto)
			escrever("Segue alguns comandos:
				
	help: listar comandos existentes;
	ls: listar pastas e arquivos de um diretório;
	clear: limpar histórico;
	run 'nome_app': Abrir um apliativo
	cat 'nome_arquivo': Ler o conteúdo do arquivo")
		"ls":
			escrever(PROMPT + texto_bruto)
			for nome in arquivos:
				escrever(nome)
		"clear":
			historico.clear()
			mensagem.clear()
		
		# Para a instrução 'run' vamos pegar o parametro partes[1] e verificar se existe para poder abrir
		"run":
			if partes.size() < 2:
				escrever(PROMPT + texto_bruto)
				escrever("[color=red]Erro[/color]: Informe o aplicativo que deseja abrir.")
				return
			var nome_apli = partes[1]
			if apps.has(nome_apli):
				escrever(PROMPT + texto_bruto)
				escrever("Abrindo " + nome_apli)
				await get_tree().create_timer(1).timeout
				apps[nome_apli].z_index = 1
				apps[nome_apli].visible = true
				self.visible = false
			else:
				escrever(PROMPT + texto_bruto)
				escrever("Aplicativo não encontrado")
		"cat":
			if partes.size() < 2:
				escrever(PROMPT + texto_bruto)
				escrever("[color=red]ERRO[/color]: Informe o arquivo após a instrução")
				return
			var nome_arquivo = partes[1]
			if arquivos.has(nome_arquivo):
				if nome_arquivo == "sKjfOPleuKQWn" and not acessado:
					acessado = true
					escrever("Você me acessou :)")
					await get_tree().create_timer(2).timeout
					await escrita_devagar(arquivos[nome_arquivo])
					await get_tree().create_timer(2).timeout
					escrever("[color=red]AVISO[/color]: Seu sistema está sendo acessado pelo usuário: [color=red]YFUYJhn hgvbluknjhibyvgbnhukh YVGBUIHJBIVYktjvgbilukjHGBYUHJN")
					while self.visible != false:
						escrever("[color=red]FECHE AGORA[/color]")
						await get_tree().create_timer(1).timeout
				elif nome_arquivo == "sKjfOPleuKQWn" and acessado:
					escrever("[color=red]ERRO[/color]: Acesso negado")
					return
				escrever(PROMPT + texto_bruto)
				escrever(arquivos[nome_arquivo])
			else:
				escrever(PROMPT + texto_bruto)
				escrever("Arquivo não encontrado.")
		_:
			escrever(PROMPT + texto_bruto)
			escrever(texto_bruto + ": Comando não encontrado. Digite help para ver os comandos existentes.")
			
func escrever(texto: String,) -> void:
	historico.append_text(texto + "\n")
	mensagem.clear()

func fechar() -> void:
	historico.clear()
	self.visible = false
	
func escrita_devagar(texto: String, velocidade: float = 0.001) -> void:
	for letra in texto:
		historico.text += letra
		await get_tree().create_timer(velocidade).timeout
	historico.text += "\n"
	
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
