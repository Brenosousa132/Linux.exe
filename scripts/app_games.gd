extends Panel

@export var janela_mem: PackedScene
@export var janela_for: PackedScene
@onready var btn_mem = $VBoxContainer/Jogo_memoria
@onready var btn_for = $VBoxContainer/Jogo_forca
@onready var X = $VBoxContainer/HBoxContainer/X
@onready var btn_max = $VBoxContainer/HBoxContainer/Max
@onready var btn_min = $VBoxContainer/HBoxContainer/Min
var maximizada: bool = true
var pos_anterior: Vector2 = Vector2.ONE
var arrastando:bool = false
var offest: Vector2 = Vector2.ZERO


func _ready() -> void:
	btn_mem.pressed.connect(func(): abrir_jogo(janela_mem))
	btn_for.pressed.connect(func(): abrir_jogo(janela_for))
	X.pressed.connect(func(): self.visible = false)
	btn_max.pressed.connect(max_janela)
	btn_min.pressed.connect(min_janela)
	
func abrir_jogo(janela: PackedScene) -> void:
	var nova_janela = janela.instantiate()
	self.get_parent().add_child(nova_janela)
	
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
		
