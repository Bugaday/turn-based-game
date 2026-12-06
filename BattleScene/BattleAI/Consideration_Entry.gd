class_name ConsiderationEntry

extends Resource

@export var consideration : Consideration
@export var curve : Curve

func score(unit:Character)->float:
	var result : float = curve.sample_baked(consideration.get_consideration_score(unit))
	print("Scoring: ",result, " on Consideration entry: ",str(consideration.consideration_key))
	return curve.sample_baked(consideration.get_consideration_score(unit))
