class_name Interact
extends Control


@onready var title: Label = $Background/Title


var add_gate: AddGate = null
var subtract_gate: SubtractGate = null
var detector: LightDetector = null

var current_status: Status = null


func _ready() -> void:
	_clear_variables(true)


## Returns whether the interact screen was updated.
func set_current_node(node: Node2D) -> bool:
	if node is AddGate:
		_clear_variables()
		add_gate = node
		_display()
		
		return true
	
	if node is SubtractGate:
		_clear_variables()
		subtract_gate = node
		_display()
		
		return true
	
	if node is LightDetector:
		_clear_variables()
		detector = node
		_display()
		
		return true
	
	
	return false


func _clear_variables(hide_ui: bool = true) -> void:
	visible = not hide_ui
	if current_status:
		current_status.visible = false
		current_status = null
	
	add_gate = null
	detector = null
	subtract_gate = null


func _display() -> void:
	var node: Node2D = null
	
	if detector:
		title.text = "Light Detector"
		current_status = $Background/State/StatusDetector
		node = detector
	
	if add_gate:
		title.text = "Add Gate"
		current_status = $Background/State/AddGateStatus
		node = add_gate
	
	if subtract_gate:
		title.text = "Subtract Gate"
		current_status = $Background/State/SubtractGateStatus
		node = subtract_gate
	
	if not current_status or not node:
		return
	
	current_status.initialize_status(node)
	current_status.visible = true
	visible = true


func _hide() -> void:
	_clear_variables(true)


func _on_gui_input(event: InputEvent) -> void:
	if not event.is_action_pressed("interact"):
		return
	
	_hide()
