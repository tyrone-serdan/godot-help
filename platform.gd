extends StaticBody3D

@onready var collision = $Collider
@onready var respawn = $RespawnTimer
@onready var warning = $WarningTimer
@onready var texture = $Texture
@onready var mesh = $MeshInstance3D

# NOTE: PUTTING the line of code for "var mat" inside _ready
# some reason throws me an error, so im doing as done below to avoid that.
# if theres any other way to fix it do tell pls i am lost

func warn_player():
	var mat = texture.get_surface_override_material(0)
	mat.set_shader_parameter("alpha", 0.5)
	warning.start()

func _on_warning_timer_timeout():
	visible = false
	collision.disabled = true
	respawn.start()

func _on_respawn_timer_timeout():
	var mat = texture.get_surface_override_material(0)
	mat.set_shader_parameter("alpha", 1.0)
	visible = true
	collision.disabled = false
	
	#var specific_number = get_name().substr(8,8)
	#specific_number = int(specific_number)
	
	var platform_to_remove = Global.selected_platforms.size() - 1
	print("Removed: " + Global.selected_platforms[platform_to_remove])
	Global.selected_platforms.erase(platform_to_remove)
	
	print("Platforms: ", Global.selected_platforms)
	
