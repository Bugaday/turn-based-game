@abstract
class_name ActionDefinition extends Resource

@export var action_name : String = "Unnamed Action"
@export var action_verb : String = "Action Verb Unnamed"
@export_flags("Postion","Target") var requires := 0


func is_valid(req:ActionRequest,battle:SceneBattle)->bool:
	return get_cost(req,battle) <= req.actor.action_points_current


func get_cost(req:ActionRequest,battle:SceneBattle)->int:
	return 40


func draw_preview(req:ActionRequest,battle:SceneBattle)->void:
	pass


@abstract func execute(req:ActionRequest,battle:SceneBattle)->void
