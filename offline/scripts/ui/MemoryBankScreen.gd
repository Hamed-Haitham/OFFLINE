extends Control
@onready var header_label = $CenterContainer/Menu/HeaderLabel
@onready var instruction_label = $CenterContainer/Menu/InstructionLabel
@onready var status_label = $CenterContainer/Menu/StatusLabel
@onready var back_button= $CenterContainer/Menu/BackButton
@onready var overwrite_dialog = $OverwriteDialog
var selected_slot = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_style_label(header_label, 28, Color('#42E8F5'))
	_style_label(instruction_label, 15, Color('#91B8C2'))
	_style_label(status_label, 14, Color('#42E8F5'))
	header_label.text = 'Synaps V3 / Memory Banks'
	back_button.text = 'back to title'
	_style_button(back_button)
	for slot_number in range (1,4):
		var slot_button  = get_node("CenterContainer/Menu/Slot%dButton" % slot_number)
		_style_button(slot_button)
		slot_button.pressed.connect(_on_slot_pressed.bind(slot_number))
	back_button.pressed.connect(_on_back_pressed)
	overwrite_dialog.title = 'confirm overwrite?'
	overwrite_dialog.confirmed.connect(_on_overwrite_confirmed)
	refresh_slots()
func _on_slot_pressed(slot_number):
	if SaveManager.selection_mode == 'new':
		if SaveManager.slot_exists(slot_number):
			selected_slot = slot_number
			overwrite_dialog.dialog_text = 'memory bank %02d already contains data \n\nAre you sure you want to overwrite this save?? Your old progress will be lost' % slot_number
			overwrite_dialog.popup_centered()
		else:
			_create_new_game(slot_number)
	else:
		if not SaveManager.slot_exists(slot_number):
			status_label.text = 'no data found in this memory bank'
			return
		if SaveManager.load_slot(slot_number):
			status_label.text = 'memory bank %02d loaded successfully ' %slot_number
			print('loaded game data:', SaveManager.active_data)
		else: status_label.text = 'Error: save file could not be read'
func _on_overwrite_confirmed():
	if selected_slot >0:
		_create_new_game(selected_slot)
func _create_new_game(slot_number):
	if SaveManager.create_new_game(slot_number):
		status_label.text = 'new memory bank created, welcome KAI'
		get_tree().change_scene_to_file("res://scenes/cinematics/OpeningCutscene.tscn")
		refresh_slots()
	else: status_label.text = 'Error: Could not create save'
func _on_back_pressed():
	get_tree().change_scene_to_file('res://TitleScreen.tscn')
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
	button.add_theme_color_override('font_color',Color('#DDFBFF'))
	button.add_theme_font_size_override('font_size', 17)
	button.custom_minimum_size = Vector2(550, 90)
func refresh_slots():
	if SaveManager.selection_mode == 'new':
		instruction_label.text = 'Select a memory bank for your new journey'
	else:
		instruction_label.text = 'select a memory bank to contenue'
	for slot_number in range(1,4):
		var slot_button = get_node('CenterContainer/Menu/Slot%dButton' % slot_number)
		var data = SaveManager.read_slot(slot_number)
		if typeof(data) != TYPE_DICTIONARY:
			data={}
		if data.is_empty():
			slot_button.text = 'memory bank %02d // empty\nNo saved Data,select to begin' %slot_number
		else:
			var chapter= str(data.get('chapter', 'UNKNOWN'))
			var location = str(data.get('location','UNKNOWN'))
			var rescued = int(data.get('rescued_people', 0))
			var playtime = _format_playtime(int(data.get('playtime_seconds',0)))
			slot_button.text = 'memory bank %02d // data found\n%s\n%s | rescued: %d/6 | time: %s' %[
				slot_number,
				chapter,
				location,
				rescued,
				playtime
			]
func _format_playtime(seconds):
	var hours = floori(float(seconds) / 3600)
	var minutes = floori(float(seconds % 3600) / 60)
	var remaining_seconds = seconds % 60
	return '%02d:%02d:%02d' % [hours,minutes,remaining_seconds]
# Called every frame. 'delta' is the elapsed time since the previous frame.
