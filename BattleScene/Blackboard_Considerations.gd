extends Blackboard

class_name BlackboardConsiderations

enum ConsiderationKey{ENEMIES_IN_RANGE=0,CLOSEST_ENEMY=1,MY_HEALTH=2}

func get_float(k:ConsiderationKey,default:=0.0)->float:
	var v = local_data.get(k)
	match typeof(v):
		TYPE_FLOAT,TYPE_INT,TYPE_BOOL:
			return float(v)
		_:
			return default
