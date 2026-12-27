extends CanvasLayer
signal line_started(line_index,line_data)
signal sequence_finished
@onready var dialogue_panel=$DialoguePanel
@onready var speaker_label=$DialoguePanel/VBoxContainer/SpeakerLabel
@onready var dialogue_label=$DialoguePanel/VBoxContainer/DialogueLabel
@onready var continue_label=$DialoguePanel/VBoxContainer/ContinueLabel
@onready var fade_rect =$FadeRect
@onready var type_timer=$TypeTimer
@onready var text_blip =$TextBlip
var dialogue_lines: Array = []
var current_line=-1
var typing_index = 0
var is_typing= false
var is_active = false
@export var letter_delay =0.035

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	layer =10
	dialogue_panel.anchor_left = 0.04
	dialogue_panel.anchor_top =0.75
	dialogue_panel.anchor_right =0.95
	dialogue_panel.anchor_bottom=0.97
	dialogue_panel.custom_minimum_size = Vector2(0,175)
	var panel_style = StyleBoxFlat.new()
	panel_style.bg_color = Color('#071321')
	panel_style.border_color =Color("#42DDF2")
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(5)
	panel_style.set_content_margin_all(18)
	dialogue_panel.add_theme_stylebox_override('panel',panel_style)
	speaker_label.add_theme_color_override("font_color",Color('#42DDF2'))
	speaker_label.add_theme_font_size_override("font_size",20)
	dialogue_label.add_theme_color_override("font_color",Color('#E6EEF5'))
	dialogue_label.add_theme_font_size_override("font_size",23)
	dialogue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialogue_label.custom_minimum_size = Vector2(0,90)
	continue_label.text = 'Press Space to Continue'
	continue_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	continue_label.add_theme_color_override("font_color",Color('#42DDF2'))
	continue_label.add_theme_font_size_override("font_size",13)
	type_timer.one_shot =true
	type_timer.wait_time = letter_delay
	type_timer.timeout.connect(_on_type_timer_timeout)
	fade_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade_rect.color = Color(0,0,0,0)
	fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fade_rect.z_index =100
	dialogue_panel.hide()
func play_cutscene(lines:Array):
	dialogue_lines = lines.duplicate(true)
	current_line =-1
	is_active = true
	dialogue_panel.show()
	_show_next_line()
func _show_next_line():
	current_line += 1
	if current_line >= dialogue_lines.size():
		_finish_sequence()
		return
	var line = dialogue_lines[current_line]
	speaker_label.text = str(line.get('speaker',''))
	dialogue_label.text = str(line.get('text',''))
	typing_index = 0 
	dialogue_label.visible_characters = 0
	is_typing = true
	continue_label.text = 'Press Space to Reveal'
	line_started.emit(current_line,line)
	if dialogue_label.text.is_empty():
		_finish_current_line()
	else:
		type_timer.start()
func fade_to_black(duration = 1):
	var tween = create_tween()
	tween.tween_property(
		fade_rect,
		'color',
		Color(0,0,0,1),
		duration
	)
	await tween.finished
func fade_from_black(duration=1):
	fade_rect.color = Color(0,0,0,1)
	var tween = create_tween()
	tween.tween_property(
		fade_rect,
		'color',
		Color(0,0,0,0),
		duration
	)
	await tween.finished
func _finish_sequence():
	type_timer.stop()
	is_typing = false
	is_active = false
	dialogue_panel.hide()
	sequence_finished.emit()
func _unhandled_input(event) -> void:
	if not is_active:
		return
	if event.is_action_pressed('ui_accept'):
		if event is InputEventKey and event.echo:
			return
		if is_typing:
			_finish_current_line()
		else:
			_show_next_line()
		get_viewport().set_input_as_handled()
func _on_type_timer_timeout():
	if not is_typing:
		return
	typing_index += 1
	dialogue_label.visible_characters = typing_index
	if typing_index %3 ==0:
		if text_blip.stream != null:
			text_blip.pitch_scale = randf_range(0.95,1.05)
			text_blip.play()
	if typing_index >= dialogue_label.text.length():
		_finish_current_line()
	else:
		type_timer.start()
func _finish_current_line():
	type_timer.stop()
	is_typing = false
	dialogue_label.visible_characters = -1
	continue_label.text = 'Press Space to Continue'


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
