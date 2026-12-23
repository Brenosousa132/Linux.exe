extends Control

var texto
var senha :String = "1234"
var tela = true 
@onready var btn_esconder = $caixa_senha/esconder

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	btn_esconder.pressed.connect(func(): $caixa_senha.secret = not $caixa_senha.secret)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_caixa_senha_text_submitted(new_text: String) -> void:
	
	#Caso a senha digitada corretamente e pressionado enter
	if texto.text == senha and Input.is_action_just_pressed("Enter"):
		print("senha correta")
		get_tree().change_scene_to_file("res://nodes/Tela_principal.tscn")
		
	#Caso a senha digitaa incorretamente
	elif not texto.text == senha and Input.is_action_just_pressed("Enter"):
		print("senha incorreta")
		texto.text = ""
		get_node("mensagem").visible = not get_node("mensagem").visible
		await get_tree().create_timer(1.0).timeout
		get_node("mensagem").visible = not get_node("mensagem").visible
	
# Entrada supinpa
func _process(delta: float) -> void:
	texto = get_node("caixa_senha")
	if tela and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		$caixa_senha.visible = not $caixa_senha.visible
		tela = not tela
		while true:
			$container/ft_usu.position += Vector2(0,-1)
			texto.modulate.a += 0.1
			$container/ft_usu.modulate.a -= 0.01
			$container/msg_bvu.modulate.a -= 0.1
			await get_tree().create_timer(0.01).timeout
			texto.position += Vector2(0,-0.5)
			if $container/ft_usu.position == Vector2(0,-20):
				break
