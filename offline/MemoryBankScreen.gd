extends Control
@onready var header_label = $CenterContainer/Menu/HeaderLabel
@onready var instruction_label = $CenterContainer/Menu/InstructionLabel
@onready var status_label = $CenterContainer/Menu/StatusLabel
@onready var back_button= $CenterContainer/Menu/BackButton
@onready var overwrite_dialog = $OverwriteDialog
var selected_slot = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
func _style_label(label, font_size, font_color):
	label.add_theme_color_override('font_color', font_color)
	label.add_theme_color_override('font_size', font_size)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
func _style_button(button):
	var normal_style = StyleBoxFlat.new()
	normal_style.bg_color = Color('#0C1C2B')
	normal_style.border_color = Color('#20CFE0')
	normal_style.set_border_width_all(2)
	normal_style.set_corner_radius_all(5)
	var hover_style: StyleBoxFlat = normal_style.duplicate()
	hover_style.bg_color = Color('#17445A')
	hover_style.border_color = Color('#8AFAFF')
	var pressed_style: StyleBoxFlat = normal_style.duplicate()
	pressed_style.bg_color =Color('#071522')
	button.add_theme_stylebox_override('normal', normal_style)
	button.add_theme_stylebox_override('hover', hover_style)
	button.add_theme_stylebox_override('pressed', pressed_style)
	button.add_theme_stylebox_override('font_color', Color('#DDFBFF'))
	button.add_theme_stylebox_override('font_size', 17)
	button.custom_minimum_size = Vector2(550, 90)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
