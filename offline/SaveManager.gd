extends Node
const SAVE_DIRECTORY = 'user://offline_saves/'
const SLOT_COUNT = 3
var selection_mode = 'new'
var active_slot = 0
var active_data = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var save_directory = DirAccess.open('user://')
	if save_directory == null:
		push_error('could not open the save directory')
		return
	if not save_directory.dir_exists('offline_saves'):
		var error = save_directory.make_dir('offline_saves')
		if error != OK:
			push_error('could not create the save folder')
func get_save_path(slot_number):
	return SAVE_DIRECTORY + 'slot_' + str(slot_number) + '.json'
func slot_exists(slot_number):
	if slot_number < 1 or slot_number > SLOT_COUNT:
		return false
	return FileAccess.file_exists( get_save_path(slot_number))
func create_new_game(slot_number):
	if slot_number < 1 or slot_number > SLOT_COUNT:
		return false
	active_slot = slot_number
	active_data = {
		'chapter': 'ACT I - BOOT UP',
		'location': "Kai's Apartment",
		'checkpoint': "Apartment Workbench",
		'playtime_seconds': 0,
		'rescued_people': 0,
		'scrap': 0,
		'credits': 0,
		'health': 100,
		'max_health': 100,
		'headset_level':1,
		'abilities': ['PING'],
		'scene_path':'res://scenes/worlds/Apartment.tscn',
		'player_position':[0,0],
		'last_saved': Time.get_datetime_string_from_system()
	}
	return save_current_game(false)
func save_current_game(capture_runtime: bool = true):
	if active_slot < 1 or active_slot > SLOT_COUNT:
		push_error('no valid save slot selected!')
		return false
	active_data['last_saved'] = Time.get_datetime_string_from_system()
	if capture_runtime:
		var current_scene = get_tree().current_scene
		if current_scene != null and current_scene.scene_file_path !='':
			active_data['scene_path'] = current_scene.scene_file_path
		var players = get_tree().get_nodes_in_group('player')
		if players.size() > 0 and players[0] is Node2D:
			var player =players[0] as Node2D
			active_data['player_position'] = [player.global_position.x,player.global_position.y]
	var file = FileAccess.open(get_save_path(active_slot), FileAccess.WRITE)
	if file == null:
		push_error('could not save the game')
		return false
	var json_text = JSON.stringify(active_data, '\t')
	file.store_string(json_text)
	file.flush()
	file.close()
	print('game saved sucessfully!')
	print('Save location: ', get_save_path(active_slot))
	return true
func read_slot(slot_number):
	if slot_number < 1 or slot_number > SLOT_COUNT:
		return {}
	if not slot_exists(slot_number):
		return{}
	var file = FileAccess.open(get_save_path(slot_number), FileAccess.READ)
	if file == null:
		push_warning('could not open save file')
		return {}
	var json_text = file.get_as_text()
	file.close()
	if json_text.strip_edges().is_empty():
		push_warning('save file is empty')
		return {}
	var json = JSON.new()
	var error = json.parse(json_text)
	if error != OK:
		push_warning('invalid save file' + json.get_error_message())
		return{}
	var loaded_data = json.data
	if typeof(loaded_data) != TYPE_DICTIONARY:
		push_warning('save data has an invalid format')
		return {}
	return loaded_data
func load_slot(slot_number):
	var loaded_data = read_slot(slot_number)
	if loaded_data.is_empty():
		return false
	active_slot = slot_number
	active_data = loaded_data
	return true
# Called every frame. 'delta' is the elapsed time since the previous frame.
