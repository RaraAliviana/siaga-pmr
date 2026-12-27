extends Button

@export var tex_normal: Texture2D
@export var tex_hover: Texture2D
@export var tex_pressed: Texture2D

@onready var panel: NinePatchRect = $Panel


func _ready() -> void:
	draw.connect(_update_texture)
	_update_texture()


func _update_texture() -> void:
	match get_draw_mode():
		DRAW_PRESSED, DRAW_HOVER_PRESSED:
			panel.texture = tex_pressed
		DRAW_HOVER:
			panel.texture = tex_hover
		_:
			panel.texture = tex_normal
