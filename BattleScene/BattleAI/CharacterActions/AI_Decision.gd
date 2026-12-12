@abstract
class_name AIDecision extends Resource

@export var action : ActionCommand
@export var consideration_entries : Array[ConsiderationEntry]


@abstract func get_action_request(unit:Character,battle_scene:SceneBattle)->ActionRequest


func get_score(context:AIContext) -> float:
	if consideration_entries.size() <= 0:
		return 0.0
	var score : float = 1.0
	for con in consideration_entries:
		score *= con.score(context.actor)
	return score


#Average scores across decisions that have differing number of considerations
func compensate_considerations(score:float)->float:
	var factor : float = 1 - (1 / consideration_entries.size())
	var make_up : float = (1 - score) * factor
	return score + make_up * score


#@abstract func get_action_points_required(_unit:Character,battle_scene:SceneBattle)->int
