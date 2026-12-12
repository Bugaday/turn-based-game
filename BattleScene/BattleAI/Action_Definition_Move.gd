class_name ActionMove extends ActionDefinition

@export var move_speed_modifier : float = 1.0


func get_path_for_move(req:ActionRequest,battle:SceneBattle)->PackedVector2Array:
	return battle.path_finder.get_path_from_char(req.actor.position,req.position,true)
	
	
func calc_single_cell_cost(start:Vector2,end:Vector2,unit:Character)->int:
	return int(start.distance_to(end) / float(GridProps2D.cellSize.x) * unit.base_stats.move_speed)


func get_cost(req:ActionRequest,battle:SceneBattle)->int:
	var path : PackedVector2Array = get_path_for_move(req,battle)
	var total : int = 0
	for i in range(path.size()-1):
		total += calc_single_cell_cost(path[i],path[i+1],req.actor)
	return total
	
	
func is_valid(req:ActionRequest,battle:SceneBattle)->bool:
	var path : PackedVector2Array = get_path_for_move(req,battle)
	return path.size() > 1 \
	and calc_single_cell_cost(path[0],path[1],req.actor) <= req.actor.action_points_current
	
	
func execute(req:ActionRequest,battle:SceneBattle)-> void:
	var actor = req.actor
	var path : PackedVector2Array = get_path_for_move(req,battle)
	while path.size() >= 2:
		var step_cost : int = calc_single_cell_cost(path[0],path[1],req.actor)
		if step_cost > actor.action_points_current:
			break
		var dist : float = path[0].distance_to(path[1])
		#How fast is the tween to the next cell in the path based on character stats
		var time : float = dist / GridProps2D.gridSizeX * actor.base_stats.move_speed / move_speed_modifier
		var tween : Tween = actor.create_tween()
		tween.tween_property(actor,"global_position",path[1],time)
		await tween.finished
		actor.action_points_current -= step_cost
		#Grid and pathfinder occupancy updates go in here
		path.remove_at(0)
	UIBattle.game_log.log(actor.character_name + " [color=#4aff44]moved[/color] to " + str(GridService.world_to_grid(actor.position)))
