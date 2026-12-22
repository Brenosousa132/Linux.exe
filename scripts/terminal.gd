extends PanelContainer

@export var historico: RichTextLabel
@export var mensagem: LineEdit
const PROMPT = "[color=green]usuário[color=white]:[color=blue]~[/color]$ "

func mensagem_enviada(new_text: String) -> void:
		_ao_digitar(mensagem.text)

func _ao_digitar(texto_bruto: String) -> void:
	var cmd = texto_bruto.to_lower().strip_edges()
	match cmd:
		"":
			escrever(PROMPT)
		"help":
			escrever(PROMPT + texto_bruto)
			escrever("Segue alguns comandos:
				
help: listar comandos existentes;
ls: listar pastas e arquivos de um diretório;
clear: limpar histórico;")

		"ls":
			escrever(PROMPT + texto_bruto)
			escrever("[color=white]diretório vazio ")
		"clear":
			historico.clear()
			mensagem.clear()
		_:
			escrever(PROMPT + texto_bruto)
			escrever(texto_bruto + ": Comando não encontrado. Digite help para ver os comandos existentes.")
			
func escrever(texto: String,) -> void:
	historico.append_text(texto + "\n")
	mensagem.clear()

func _on_x_terminal_pressed() -> void:
	historico.clear()
	$".".visible = false
