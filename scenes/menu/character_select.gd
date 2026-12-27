extends Control

const DIM := Color(0.55, 0.55, 0.55)

var selected: String = ""

@onready var btn_female: Button = $Popup/BtnFemale
@onready var btn_male: Button = $Popup/BtnMale
@onready var mark_female: Label = $Popup/BtnFemale/Mark
@onready var mark_male: Label = $Popup/BtnMale/Mark
@onready var name_input: LineEdit = $Popup/NameInput
@onready var btn_enter: Button = $Popup/BtnEnter


func _ready() -> void:
	btn_female.pressed.connect(_select.bind("perempuan"))
	btn_male.pressed.connect(_select.bind("laki_laki"))
	name_input.text_changed.connect(_on_name_changed)
	btn_enter.pressed.connect(_on_enter_pressed)

	name_input.text = SaveManager.data["nama"]
	_select("")  # awal: belum ada yang dipilih


func _select(id: String) -> void:
	selected = id
	mark_female.visible = id == "perempuan"
	mark_male.visible = id == "laki_laki"
	btn_female.modulate = DIM if id == "laki_laki" else Color.WHITE
	btn_male.modulate = DIM if id == "perempuan" else Color.WHITE
	_update_button()


func _on_name_changed(_text: String) -> void:
	_update_button()


func _update_button() -> void:
	btn_enter.disabled = selected == "" or name_input.text.strip_edges() == ""


func _on_enter_pressed() -> void:
	SaveManager.set_player(selected, name_input.text)
	SceneRouter.go(self, SceneRouter.MAIN_MENU)
