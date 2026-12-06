class_name AIContext extends RefCounted


var actor : Character
var characters : Array[Character]
var level : SceneBattle
var _cache : Dictionary = {}


static func create(unit:Character,battle_scene:SceneBattle)->AIContext:
	var ctx : AIContext = AIContext.new()
	ctx.actor = unit
	ctx.characters = battle_scene.battle_data.all_characters
	return ctx


func get_value(c:Consideration)->float:
	if _cache.has(c): #If the cache already has the value??
		return _cache[c]
	var v := c.compute(self)
	_cache[c] = v
	return v
