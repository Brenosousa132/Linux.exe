extends PanelContainer

@onready var titulo = $titulo
@onready var conteudo = $conteudo
@onready var timer = $Timer


var notificacoes: Dictionary = {
	"Mensagens:": "Novas mensagens"
}


func exibir_notificacao(nome: String) -> void:
	Gerenciador.tocar_som("notificação")
	titulo.text = nome
	conteudo.text = notificacoes[nome]

	var pos_inicial: Vector2 = global_position
	var pos_visivel: Vector2 = pos_inicial + Vector2(-350, 0)

	# Entra rápido e desacelera no final (Ease Out)
	var tween_entrada = create_tween()
	tween_entrada.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween_entrada.tween_property(self, "global_position", pos_visivel, 0.6)
	await tween_entrada.finished

	# Fica visível por 4 segundos
	await get_tree().create_timer(2.0).timeout

	# Sai acelerando (Ease In) de volta para a posição inicial exata
	var tween_saida = create_tween()
	tween_saida.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	tween_saida.tween_property(self, "global_position", pos_inicial, 0.5)
	await tween_saida.finished

	
	titulo.text = ""
	conteudo.text = ""
