extends Node

const MOD_DIR := "BurgerMinus-ModList"

var mod_dir_path := ""

func _init() -> void:
	
	mod_dir_path = ModLoaderMod.get_unpacked_dir().path_join(MOD_DIR)
	
	ModLoaderMod.install_script_extension(mod_dir_path.path_join("extensions/Scripts/Menus/StartMenu.gd"))
