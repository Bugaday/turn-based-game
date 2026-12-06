class_name ConsiderationEnemiesInRange extends Consideration

@export var max_count : float = 5.0

#Specific implementation for Enemies in Range Consideration
func compute(ctx:AIContext)->float:
	var n := 0
	for other in ctx.characters:
		var in_weapon_range : float = ctx.actor.weapon_current.weapon_range
		var distance : float = ctx.actor.position.distance_to(ctx.other.position)
		if ctx.actor.faction != other.faction and in_weapon_range > distance:
			n += 1
	return clampf(n / max_count,0.0,1.0)
