extends Control

var texto
var senha :String = "1234"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	texto = get_node("LineEdit")
	if texto.text == senha and Input.is_action_just_pressed("Enter"):
		print("senha correta")
		get_tree().change_scene_to_file("res://Tela_principal.tscn")
	elif not texto.text == senha and Input.is_action_just_pressed("Enter"):
		print("senha incorreta")
		texto.text = ""
		get_node("mensagem").visible = not get_node("mensagem").visible
		await get_tree().create_timer(1.0).timeout
		get_node("mensagem").visible = not get_node("mensagem").visible
