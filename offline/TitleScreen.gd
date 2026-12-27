extends Control
@onready var background = $Backgound
@onready var menu = $CenterContainer/Menu
@onready var system_label =$CenterContainer/Menu/SystemLabel
@onready var title_label = $CenterContainer/Menu/TitleLabel
@onready var subtitle_label = $CenterContainer/Menu/SubtitleLabel
@onready var new_game_button = $CenterContainer/Menu/NewGameButton
@onready var load_game_button = $CenterContainer/Menu/LoadGameButton
@onready var exit_button = $CenterContainer/Menu/ExitButton
@onready var status_label = $CenterContainer/Menu/StatusLabel
@onready var footer_label = $CenterContainer/Menu/FooterLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	background.color = Color("#050B14")
	menu.custom_minimum_size = Vector2(420, 0)
	menu.add_theme_constant_override('separation', 14)
	system_label.text = 'Synaps V3 LEGACY SYSTEM'
	title_label.text = 'OFFLINE'
	subtitle_label.text = 'MERIDAN CITY / 2097'
	new_game_button.text = 'NEW GAME'
	load_game_button.text = 'LOAD GAME'
	exit_button.text = 'EXIT'
	status_label.text = 'select an option'
	style_label(system_label, Color('#42E8F5'), 16)
	style_label(title_label, Color('#E8FCFF'), 82)
	style_label(subtitle_label, Color('#91B8C2'), 15)
	style_label(status_label, Color('#42E8F5'), 14)
	style_label(footer_label, Color('#52717E'), 12)
	style_button(new_game_button)
	style_button(load_game_button)
	style_button(exit_button)
	new_game_button.pressed.connect(_on_new_game_pressed)
	load_game_button.pressed.connect(_on_load_game_pressed)
	exit_button.pressed.connect(_on_exit_pressed)
func style_label(label, color, font_size):
	label.add_theme_color_override( 'font_color', color)
	label.add_theme_font_size_override('font_size', font_size)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
func style_button(button):
	var normal_style = StyleBoxFlat.new()
	normal_style.bg_color = Color('#102436')
	normal_style.border_color = Color('#20CFE0')
	normal_style.set_border_width_all(1.5)
	normal_style.set_corner_radius_all(4)
	var hover_style: StyleBoxFlat = normal_style.duplicate()
	hover_style.bg_color = Color('#17445A')
	hover_style.border_color = Color('#8AFAFF')
	var pressed_style: StyleBoxFlat = normal_style.duplicate()
	pressed_style.bg_color = Color('#071522')
	button.add_theme_stylebox_override('normal', normal_style)
	button.add_theme_stylebox_override('hover', hover_style)
	button.add_theme_stylebox_override('pressed', pressed_style)
	button.add_theme_color_override('font_color', Color('#DDFBFF'))
	button.add_theme_color_override('font_hover_color', Color('FFFFFF'))
	button.add_theme_font_size_override('font_size', 20)
	button.custom_minimum_size = Vector2(360, 59)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
func _on_new_game_pressed():
	SaveManager.selection_mode = 'new'
	get_tree().change_scene_to_file('res://scripts/ui/MemoryBankScreen.tscn')
func _on_load_game_pressed():
	SaveManager.selection_mode = 'load'
	get_tree().change_scene_to_file("res://scripts/ui/MemoryBankScreen.tscn")
func _on_exit_pressed():
	get_tree().quit()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
