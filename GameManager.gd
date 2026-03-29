extends Node

var rng = RandomNumberGenerator.new()
var platforms: Array
@onready var selection_timer = $SelectionTimer
@onready var difficulty_timer = $DifficultyTimer

func _ready():
	platforms = get_tree().get_nodes_in_group("Platforms")
	print("Game Manager loaded & starting!")

func _on_selection_timer_timeout():
	var safe_platform = false
	var platform: StaticBody3D
	
	if Global.selected_platforms.size() == 9:
		return
	
	while not safe_platform:
		var chosen_platform = rng.randi_range(0, platforms.size() - 1)
		
		platform = platforms[chosen_platform]
		
		if platform.get_name() in Global.selected_platforms:
			continue
		else:
			safe_platform = true
			
			platform = platforms[chosen_platform]
			Global.selected_platforms.append(platform.get_name())
			print("Adding: " + platform.get_name() + " to selected_platforms")
			print("Platforms: ", Global.selected_platforms)
	
	platform.warn_player()

func _on_difficulty_timer_timeout():
	if selection_timer.wait_time <= 0.7:
		print("Game is at maximum difficulty now")
		difficulty_timer.stop()
		return
	
	selection_timer.wait_time -= 0.2
