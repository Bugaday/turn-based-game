class_name ResponseCurveInverseExponential
extends ResponseCurve

func get_response(input:float)->float:
	return 1.0 - (input * input)
