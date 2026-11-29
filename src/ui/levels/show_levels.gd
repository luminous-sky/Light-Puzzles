extends HFlowContainer

@onready var levels: Levels = $"../.."

var setting_level: bool = false


func _ready() -> void:
	if not SaveData.level_map:
		if not levels.start_scene:
			printerr("Cannot load levels as level map is not initialized!")
			return
		
		SaveData.init_level_map()
	
	var counter = 1
	
	var cur_level: String = SaveData.start_level_in_map
	while cur_level in SaveData.level_map:
		var level_data: Array = SaveData.level_map[cur_level]
		var level_name = level_data[0]
		var next_level = level_data[1]
		
		
		var new_margins: MarginContainer = $Level.duplicate()
		new_margins.name = level_name
		
		var new_button: Button = new_margins.get_node("Button")
		new_button.text = " " + str(counter) + " "
		
		if SaveData.is_level_completed(cur_level) or SaveData.is_current_level(cur_level):
			new_button.pressed.connect(change_levels.bind(cur_level))
		else:
			new_button.disabled = true
		
		add_child(new_margins)
		new_margins.visible = true
		
		
		counter += 1
		cur_level = next_level


func change_levels(new_level: String) -> void:
	if setting_level:
		return
	
	setting_level = true
	Transition.transition_scene(new_level)
