class_name ActionAttack extends ActionDefinition


func is_valid(req:ActionRequest,battle:SceneBattle)->bool:
	return get_cost(req,battle) <= req.actor.action_points_current


func get_cost(req:ActionRequest,battle:SceneBattle)->int:
	return 40


func execute(req:ActionRequest,battle:SceneBattle)-> void:	
	req.target.health_current -= req.actor.weapon_current.damage
	pass
