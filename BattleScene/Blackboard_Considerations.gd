extends Blackboard

class_name BlackboardConsiderations

enum ConsiderationKey{ENEMIESINRANGE=0,CLOSESTENEMY=1,MYHEALTH=2}

func get_float(k:ConsiderationKey,default:=0.0)->float:
	var v = local_data.get(k)
	match typeof(v):
		TYPE_FLOAT,TYPE_INT,TYPE_BOOL:
			return float(v)
		_:
			return default
