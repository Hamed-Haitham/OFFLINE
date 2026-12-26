extends Node2D
func _draw() -> void:
	draw_rect(Rect2(0,0,1280,720),Color('#142B40'))
	draw_rect(Rect2(0,500,1280,220),Color('#263D51'))
	draw_rect(Rect2(50,180,180,540),Color('#203B52'))
	draw_rect(Rect2(250,80,220,640),Color('#1A344B'))
	draw_rect(Rect2(500,220,170,500),Color('#29465C'))
	draw_rect(Rect2(710,120,230,600),Color('#1B344B'))
	draw_rect(Rect2(980,190,200,530),Color('#29465C'))
	for x in range(75,210,35):
		for y in range(220,670,45):
			draw_rect(Rect2(x,y,12,19),Color('#80D9E8'))
	for x in range(280,440,35):
		for y in range(130,670,45):
			draw_rect(Rect2(x,y,12,19),Color('#B2EAF2'))
	for x in range(535,640,35):
		for y in range(260,670,45):
			draw_rect(Rect2(x,y,12,19),Color('#80D9E8'))
	for x in range(750,910,35):
		for y in range(160,670,45):
			draw_rect(Rect2(x,y,12,19),Color('#B2EAF2'))
	for x in range(1010,1150,35):
		for y in range(230,670,45):
			draw_rect(Rect2(x,y,12,19),Color('#80D9E8'))
	draw_rect(Rect2(0,700,1280,40),Color('#080F18'))
	draw_rect(Rect2(0,700,1200,5),Color('#40576A'))
	draw_rect(Rect2(100,700,35,40),Color('#26323D'))
	draw_rect(Rect2(570,700,45,40),Color('#26323D'))
	draw_rect(Rect2(1060,700,45,40),Color('#26323D'))
	draw_rect(Rect2(0,720,1280,720),Color('#101A25'))
	draw_rect(Rect2(40,850,210,590),Color('#202A34'))
	draw_rect(Rect2(280,920,170,520),Color('#29343E'))
	draw_rect(Rect2(480,800,240,640),Color('#1A2631'))
	draw_rect(Rect2(750,900,190,540),Color('#29343E'))
	draw_rect(Rect2(980,830,260,610),Color('#1A2631'))
	draw_rect(Rect2(80,950,10,25),Color('#3BB9D1'))
	draw_rect(Rect2(320,1010,10,25),Color('#3BB9D1'))
	draw_rect(Rect2(540,890,10,25),Color('#D16B78'))
	draw_rect(Rect2(800,990,10,25),Color('#3BB9D1'))
	draw_rect(Rect2(1050,950,10,25),Color('#D16B78'))
	draw_rect(Rect2(0,1260,1280,180),Color('#252C35'))
	draw_line(
		Vector2(100,1320),
		Vector2(350,1320),
		Color('#34718C'),
		3
	)
	draw_line(
		Vector2(550,1360),
		Vector2(800,1360),
		Color('#34718C'),
		3
	)
	draw_line(
		Vector2(940,1300),
		Vector2(1150,1300),
		Color('#34718C'),
		3
	)
