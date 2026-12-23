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
		'last_saved': Time.get_datetime_string_from_system()
	}
	return save_current_game()
func save_current_game():
	if active_slot == 0:
		return false
	active_data['last_saved'] = Time.get_datetime_string_from_system()
	var file = FileAccess.open(get_save_path(active_slot), FileAccess.WRITE)
	if file == null:
		push_error('could not save the game')
		return false
func read_slot(slot_number):
	if not slot_exists(slot_number):
		return{}
	var file = FileAccess.open(get_save_path(slot_number), FileAccess.READ)
	if file == null:
		return {}
	var loaded_data = JSON.parse_string(file.get_as_text())
func load_slot(slot_number):
	var loaded_data = read_slot(slot_number)
	if loaded_data.is_empty():
		return false
	active_slot = slot_number
	active_data = loaded_data
	return true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
