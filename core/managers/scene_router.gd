class_name SceneRouter
extends RefCounted
# Semua alamat scene dikumpulkan di sini.

const CHARACTER_SELECT := "res://scenes/menu/character_select.tscn"
const MAIN_MENU := "res://scenes/menu/main_menu.tscn"


static func go(from: Node, path: String) -> void:
	if not ResourceLoader.exists(path):
		push_warning("Scene belum dibuat: " + path)
		return
	from.get_tree().change_scene_to_file(path)
