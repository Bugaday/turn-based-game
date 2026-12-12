extends Node

class_name CommandProcessor

signal on_command_queue_started(StateGame)
signal on_command_queue_finished()

var command_queue : Array[ActionRequest]
var current_request : ActionRequest
var queue_running : bool = false
var battle_ : SceneBattle


#Adds the Action Request to the queue
func add_action(action_request:ActionRequest):
	command_queue.append(action_request)
	if not queue_running:
		start_queue()


func start_queue():
	queue_running = true
	on_command_queue_started.emit(StateGameAction.new())
	while not command_queue.is_empty():
		current_request = command_queue.pop_front()
		await current_request.action.execute(current_request,battle_)
	current_request = null
	queue_running = false
	on_command_queue_finished.emit()
	#await get_tree().create_timer(1.0).timeout


#func _process(_delta: float) -> void:
	#if current_command and current_command.has_method("update_action"):
		#current_command.update_action()


#func execute_queue():
	#if command_queue.size() > 0:
		#queue_running = true
		#current_command.action_finished.connect(execute_queue,CONNECT_ONE_SHOT)
		#current_command.action.start_action()
	#else:
		#queue_finished()
#
#
#func action_complete():
	#command_queue.remove_at(0)
#
#
#func queue_finished():
	##await get_tree().create_timer(1.0).timeout
	#queue_running = false
	#current_command = null
	#on_command_queue_finished.emit()
