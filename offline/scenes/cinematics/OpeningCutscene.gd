extends Node2D
@onready var camera: Camera2D = $Camera2D
@onready var cutscene_manager = $CutsceneManager
var camera_tween: Tween
var intro_lines = [
	{
		'speaker':'MERIDIAN CITY',
		'text': 'YEAR 2097',
		'camera_y':360
	},
	{
		'speaker': 'NARRATOR',
		'text': 'The city was built in two layers',
		'camera_y':360
	},
	{
		'speaker':'NARRATOR',
		'text':'Above, the Apex. Glass towers. Clean air Endless light',
		'camera_y':360
	},
	{
		'speaker':'NARRATOR',
		'text':'The people who lived here never had to touch the ground',
		'camera_y':460
	},
	{
		'speaker':'NARRATOR',
		'text':'Below,the Under-level',
		'camera_y':1080
	},
	{
		'speaker':'NARRATOR',
		'text':'Old metro stations became homes, Abandoned server rooms became appartments',
		'camera_y':1080
	},
	{
		'speaker':'NARRATOR',
		'text':'The air way grey, The Neon was second-hand, and rain never really stopped',
		'camera_y':1080
	},
	{
		'speaker':'NARRATOR',
		'text':'Then came the Weave',
		'camera_y':1080
	},
	{
		'speaker':'NARRATOR',
		'text':"A network you don't just use, you could walk inside it",
		'camera_y':1080
	},
	{
		'speaker':'NARRATOR',
		'text':'You could visit friends, work, play, and live entire second lives',
		'camera_y':1080
	},
	{
		'speaker':'NARRATOR',
		'text':'The newest version was Synapse OS V9',
		'camera_y':1080
	},
	{
		'speaker':'NARRATOR',
		'text':'It was everywhere, Everyone was connected',
		'camera_y':1080
	},
	{
		'speaker':'PUBLIC BROADCAST',
		'text':'MINISTRY OF CONTINUITY, CONNECTING TOMORROW',
		'camera_y':1080
	},
	{
		'speaker':'NARRATOR',
		'text':'Nobody asked what it would cost...',
		'camera_y':1080
	}
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	camera.position = Vector2(640,360)
	camera.enabled = true
	cutscene_manager.line_started.connect(_on_line_started)
	cutscene_manager.sequence_finished.connect(_on_sequence_finished)
	cutscene_manager.play_cutscene(intro_lines)
func _on_line_started(line_index,line_data):
	var target_y = float(line_data.get('camera_y',camera.position.y))
	if is_equal_approx(camera.position.y,target_y):
		return
	if camera_tween != null and camera_tween.is_running():
		camera_tween.kill()
	camera_tween = create_tween()
	camera_tween.set_trans(Tween.TRANS_SINE)
	camera_tween.set_ease(Tween.EASE_IN_OUT)
	camera_tween.tween_property(
		camera,
		'position',
		Vector2(640,target_y),
		2.5
	)
func _on_sequence_finished():
	print('MERIDIAN CITY INTRODUCTION COMPLETE')
	if SaveManager.active_slot >0:
		SaveManager.active_data['city_intro_completed'] = true
		SaveManager.save_current_game()
	await  cutscene_manager.fade_to_black(1.2)
	var error = get_tree().change_scene_to_file("res://scenes/worlds/Apartment.tscn")
	if error != OK:
		push_error("Could not load Kai's appartment!")
