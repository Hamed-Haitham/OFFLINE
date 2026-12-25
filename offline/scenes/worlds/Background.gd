extends Node2D
var rain_drops: Array[Vector2] = []
var rain_speed:float =150
var rain_count: int =45
func _ready() -> void:
	randomize()
	for i in range(rain_count):
		var random_x = randf_range(715,1175)
		var random_y = randf_range(100,360)
		rain_drops.append(Vector2(random_x,random_y))
func _process(delta) -> void:
	for i in range(rain_drops.size()):
		var drop = rain_drops[i]
		drop.x -= 18 * delta
		drop.y += rain_speed * delta
		if drop.y > 365:
			drop.x = randf_range(715,1175)
			drop.y = randf_range(98,120)
		rain_drops[i] = drop
	queue_redraw()
func _draw():
	draw_rect(Rect2(0,0,1280,720), Color('#101923'))
	draw_rect(Rect2(0,0,1280,570),Color('#202D39'))
	draw_rect(Rect2(0,0,1280,55),Color('#111A24'))
	draw_rect(Rect2(0,570,1280,150),Color('#34333A'))
	draw_rect(Rect2(0,570,1280,8),Color('#111923'))
	draw_rect(Rect2(700,85,490,295),Color('#0A111A'))
	draw_rect(Rect2(712,97,466,271),Color('#152D40'))
	draw_rect(Rect2(712,97,466,8),Color('#345269'))
	draw_rect(Rect2(937,97,6,271),Color('#101923'))
	draw_rect(Rect2(712,229,466,6),Color('#101923'))
	draw_rect(Rect2(725,160,75,208),Color('#101D2D'))
	draw_rect(Rect2(810,130,105,238),Color('#0B1828'))
	draw_rect(Rect2(955,175,80,193),Color('#102238'))
	draw_rect(Rect2(1045,145,110,223),Color('#0B1929'))
	draw_rect(Rect2(740,185,8,5),Color('#36B9D1'))
	draw_rect(Rect2(760,215,8,5),Color('#36B9D1'))
	draw_rect(Rect2(780,185,8,5),Color('#36B9D1'))
	draw_rect(Rect2(830,160,10,6),Color('#42D9E8'))
	draw_rect(Rect2(860,190,10,6),Color('#42D9E8'))
	draw_rect(Rect2(890,160,10,6),Color('#42D9E8'))
	draw_rect(Rect2(975,205,9,5),Color('#36B9D1'))
	draw_rect(Rect2(1005,245,9,5),Color('#36B9D1'))
	draw_rect(Rect2(1070,175,10,6),Color('#42D9E8'))
	draw_rect(Rect2(1100,210,10,6),Color('#42D9E8'))
	draw_rect(Rect2(1130,175,10,6),Color('#42D9E8'))
	draw_rect(Rect2(0,100,650,5),Color('#34404A'))
	draw_rect(Rect2(0,350,650,4),Color('#34404A'))
	draw_rect(Rect2(80,55,12,400),Color('#111A24'))
	draw_rect(Rect2(95,55,5,400),Color('#53616B'))
	for drop in rain_drops:
		draw_line(
			drop,
			drop + Vector2(-4, 12),
			Color(0.35,0.62,0.78,0.75),
			2.0
		)
