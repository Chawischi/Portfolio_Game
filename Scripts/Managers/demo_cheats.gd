extends Node

# =====================================================================
#  DEMO CHEATS (Autoload) — SÓ NA BRANCH "demo"
#  Atalhos para a apresentação. Nunca fazer merge na main.
#
#    F1 = pular para a próxima fase. Ao chegar na Level5, o próximo
#         pulo vai para o Trecho 4 (onde fica a flor 5) e para aí:
#         a fase final só é acessada jogando (com as flores).
#    F2 = pegar as 5 flores (garante o final bom)
# =====================================================================

const LEVEL5_INDEX: int = 4			# Posição da Level5 em GameManager.level_scenes
const LEVEL5_LAST_TRECHO: int = 3	# Trecho4_level5 (índice 3)

const ALL_FLOWERS: Array[String] = [
	"flower_level_1",
	"flower_level_2",
	"flower_level_3",
	"flower_level_4",
	"flower_level_5",
]

func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventKey and event.pressed and not event.echo):
		return

	match event.keycode:
		KEY_F1:
			_skip()
		KEY_F2:
			_give_all_flowers()

func _give_all_flowers() -> void:
	for id in ALL_FLOWERS:
		if not GameManager.is_flower_taken(id):
			GameManager.flowers_collected.append(id)
	HUD.update_flower_count()
	AudioManager.play_sfx("flower_secured")

func _skip() -> void:
	# Não pula durante abertura de fase, transição, diálogo ou cutscene
	var player = get_tree().get_first_node_in_group("player")
	if player == null or player.is_input_locked or GameManager.is_changing_level:
		return

	# Antes da Level5: pula de fase normalmente
	if GameManager.current_level_index < LEVEL5_INDEX:
		GameManager.go_to_next_level()
		return

	# Na Level5: vai para o Trecho 4 e não passa disso
	if GameManager.current_level_index == LEVEL5_INDEX:
		var orch = get_tree().get_first_node_in_group("orchestrator")
		if orch == null or orch.is_transitioning:
			return
		if orch.current_index < LEVEL5_LAST_TRECHO:
			orch.current_index = LEVEL5_LAST_TRECHO
			orch._load_trecho_at(LEVEL5_LAST_TRECHO, "esquerda", "Marker_Ponto_Esquerda")
	# Level5_final: não faz nada
