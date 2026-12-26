extends Node
# Autoload: SaveManager

const PATH := "user://save.json"

var data: Dictionary = {
	"karakter": "",
	"nama": "",
	"kode": "",
	"volume_bgm": 0.8,
	"volume_sfx": 0.8,
	"levels": {}
}


func _ready() -> void:
	load_data()


func load_data() -> void:
	if not FileAccess.file_exists(PATH):
		return
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(PATH))
	if parsed is Dictionary:
		data.merge(parsed, true)


func save_data() -> void:
	var file := FileAccess.open(PATH, FileAccess.WRITE)
	if file == null:
		push_warning("Gagal menyimpan, kode error: %d" % FileAccess.get_open_error())
		return
	file.store_string(JSON.stringify(data, "\t"))
	file.close()


func set_player(karakter: String, nama: String) -> void:
	data["karakter"] = karakter
	data["nama"] = nama.strip_edges().left(12)
	save_data()


func has_player() -> bool:
	return data["karakter"] != "" and data["nama"] != ""
