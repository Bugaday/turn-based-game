extends Node

class_name CommandProcessor

signal on_command_queue_started(StateGame)
signal on_command_queue_finished()

var command_queue : Array[ActionRequest]
var current_command : ActionCommand
var queue_running : bool


func _process(_delta: float) -> void:
	if current_command and current_command.has_method("update_action"):
		current_command.update_action()


#Adds the Action Request to the queue
func add_action(action_request:ActionRequest):
	command_queue.append(action_request)
	var action : ActionCommand = action_request.action
	action.action_finished.connect(action_complete,CONNECT_ONE_SHOT)
	start_queue()


func start_queue():
	if queue_running:
		return
	else:
		current_command = command_queue[0].action
		current_command.log_action_verb()
		#await get_tree().create_timer(1.0).timeout
		on_command_queue_started.emit(StateGameAction.new(current_command.action))
		execute_queue()


func execute_queue():
	if command_queue.size() > 0:
		queue_running = true
		current_command.action_finished.connect(execute_queue,CONNECT_ONE_SHOT)
		current_command.action.start_action()
	else:
		queue_finished()


func action_complete():
	command_queue.remove_at(0)


func queue_finished():
	#await get_tree().create_timer(1.0).timeout
	queue_running = false
	current_command = null
	on_command_queue_finished.emit()
