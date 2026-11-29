extends Resource

class_name AIDecision

@export var considerations :  Array[BlackboardConsiderations.ConsiderationKey]
@export var consideration_entries : Array[ConsiderationEntry]
var consideration_values : Array[float]
var normalised_considerations : Array[float]

func get_action(unit:Character,battle_scene:SceneBattle)->ActionCommand:
	return null


func get_score(unit:Character,battle_scene:SceneBattle) -> float:
	#get_considerations(unit,battle_scene)
	if considerations.size() <= 0:
		return 0.0
	#normalise_considerations()
	var score : float = 1.0
	for con : BlackboardConsiderations.ConsiderationKey in considerations:
		var raw_score : float = 0.0
		#unit.character_blackboard_.get_value(String(con))
		#raw_score *= con.consideration_value
		#var compenesated_score : float = compensate_considerations(raw_score)
	return score

#func get_considerations(unit:Character,battle_scene:SceneBattle):
	##Runs the functions needed to get info
	##Don't need to update these then every time any character does an action? Like moving or attacking
	#consideration_values.clear()


func normalise_considerations():
	pass


func compensate_considerations(score:float)->float:
	var factor : float = 1 - (1 / considerations.size())
	var make_up : float = (1 - score) * factor
	return score + make_up * score

func get_action_points_required(_unit:Character,battle_scene:SceneBattle)->int:
	return get_action(_unit,battle_scene).calc_action_point_cost()
