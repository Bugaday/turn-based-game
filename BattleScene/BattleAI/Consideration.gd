class_name Consideration extends Resource

#@export var consideration_key : BlackboardConsiderations.ConsiderationKey
#var consideration_value : float
#@export var min_value : float = 0.0
#@export var max_value : float = 10.0


func compute(ctx:AIContext)->float:
	return 0.0


func get_input(ctx:AIContext)->float:
	return ctx.get_value(self)
	
	#var num_enemies : float = float(AIBlackboardInfoGenerator.enemies_in_range(unit,battle_scene.battle_data.ai_registry).size())
	#var raw_value =  unit.blackboard_considerations.get_float(consideration_key)
	#return clampf(inverse_lerp(min_value,max_value,raw_value),0.0,1.0)
