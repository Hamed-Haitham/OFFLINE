extends Node2D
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
	for i in range(18):
		var rain_x = 720 + (i * 25)
		var rain_y = 110 + ((i * 37)%230)
		draw_line(
			Vector2(rain_x,rain_y),
			Vector2(rain_x -5, rain_y + 13),
			Color('#527D99'),
			2.0
		)
