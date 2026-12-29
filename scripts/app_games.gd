extends PanelContainer

@export var janela_mem: PackedScene
@export var janela_for: PackedScene
@onready var btn_mem = $VBoxContainer/Jogo_memoria
@onready var btn_for = $VBoxContainer/Jogo_forca
@onready var X = $X

func _ready() -> void:
	btn_mem.pressed.connect(func(): abrir_jogo(janela_mem))
	btn_for.pressed.connect(func(): abrir_jogo(janela_for))
	X.pressed.connect(func(): self.visible = false)
	
func abrir_jogo(janela: PackedScene) -> void:
	var nova_janela = janela.instantiate()
	self.add_child(nova_janela)
	
