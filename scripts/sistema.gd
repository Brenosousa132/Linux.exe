extends Node

signal evento_iniciado(id_evento: String)

var acontecimentos: Dictionary = {}

func rodar_acontecimentos(id_evento: String, requisitos: String = ""):
	
	# Verificamos se um evento aconteceu
	if acontecimentos.has(id_evento):
		return false
		
	# Verificamos se um requisito não foi atendido para rodar o evento
	elif requisitos != "" and not acontecimentos.has(requisitos):
		return false
	
	# Caso receba um evento novo que tenha um requisito atendido
	acontecimentos[id_evento] = true
	evento_iniciado.emit(id_evento)
	return true
	
	
