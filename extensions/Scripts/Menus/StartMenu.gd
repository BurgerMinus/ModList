extends "res://Scripts/Menus/StartMenu.gd"

var mod_list_label

func _ready():
	super()
	
	var mod_data = ModLoaderMod.get_mod_data_all()
	var mod_list = "Loaded Mods:\n"
	
	for mod_name in mod_data.keys():
		mod_list += mod_name + ("" if ModLoaderMod.is_mod_active(mod_name) else " (INACTIVE)") + "\n"
	
	if not is_instance_valid(mod_list_label):
		mod_list_label = Label.new()
		mod_list_label.position = Vector2(10, 10)
		add_child(mod_list_label)
	
	mod_list_label.text = mod_list
