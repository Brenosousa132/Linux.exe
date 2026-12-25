extends PanelContainer

@export var janela_mem: PackedScene
@onready var btn_mem = $VBoxContainer/Jogo_memoria
@onready var X = $X

func _ready() -> void:
	btn_mem.pressed.connect(func(): abrir_jogo(janela_mem))
	X.pressed.connect(func(): self.visible = false)
	
func abrir_jogo(janela: PackedScene) -> void:
	var nova_janela = janela.instantiate()
	self.add_child(nova_janela)
	
