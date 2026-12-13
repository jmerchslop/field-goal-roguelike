class_name LoadingVeil
extends Control

# Full-screen card shown while a run is built. Pixel Gothic, nearest-neighbor.

const NAVY := Color(0.04, 0.07, 0.10)
const PLATE := Color(0.05, 0.08, 0.10)
const GOLD := Color(0.95, 0.78, 0.28)
const CREAM := Color(0.95, 0.92, 0.84)
const DIM := Color(0.18, 0.20, 0.24)
const FADE_SEC := 0.18
const PLATE_RECT := Rect2(340, 236, 600, 248)
const STATUS_PX := 28
const TIP_PX := 14
const SEGMENTS := 10
const SEGMENT_STEP_SEC := 0.08
const DOT_STEP_SEC := 0.25
const BALL_PATH := "res://art/field/football.png"
const BALL_SIZE := 33.0
const BALL_BOUNCE_PX := 18.0
const BALL_HOPS_PER_SEC := 1.6

var status := ""
var tip := ""
var age := 0.0
var fade := 0.0
var closing := false
var _ball: Texture2D


func _init() -> void:
	name = "LoadingVeil"
	anchor_left = 0.0
	anchor_top = 0.0
	anchor_right = 1.0
	anchor_bottom = 1.0
	offset_left = 0.0
	offset_top = 0.0
	offset_right = 0.0
	offset_bottom = 0.0
	size = Vector2(1280, 720)
	mouse_filter = MOUSE_FILTER_IGNORE
	texture_filter = TEXTURE_FILTER_NEAREST
	visible = false


func open(new_status: String, new_tip: String) -> void:
	status = new_status
	tip = new_tip
	age = 0.0
	fade = 1.0
	closing = false
	visible = true
	mouse_filter = MOUSE_FILTER_STOP
	queue_redraw()


func set_status(new_status: String) -> void:
	status = new_status
	queue_redraw()


func close(instant: bool) -> void:
	if instant:
		_hide_now()
	else:
		closing = true


func blocking() -> bool:
	return visible


func _hide_now() -> void:
	closing = false
	fade = 0.0
	visible = false
	mouse_filter = MOUSE_FILTER_IGNORE


func _process(delta: float) -> void:
	if not visible:
		return
	age += delta
	if closing:
		fade -= delta / FADE_SEC
		if fade <= 0.0:
			_hide_now()
			return
	queue_redraw()


static func base_text(text: String) -> String:
	var trimmed := text
	while trimmed.ends_with("."):
		trimmed = trimmed.substr(0, trimmed.length() - 1)
	return trimmed


static func dot_count(age: float) -> int:
	return int(floor(age / DOT_STEP_SEC)) % 4


static func status_frame(text: String, age: float) -> String:
	var dots := ""
	for _i in dot_count(age):
		dots += "."
	return base_text(text) + dots


static func lit_segment(age: float) -> int:
	return int(floor(age / SEGMENT_STEP_SEC)) % SEGMENTS


static func segment_rects() -> Array:
	var rects: Array = []
	var width := 40.0
	var gap := 8.0
	var total := float(SEGMENTS) * width + float(SEGMENTS - 1) * gap
	var x := PLATE_RECT.position.x + (PLATE_RECT.size.x - total) * 0.5
	var y := PLATE_RECT.position.y + 170.0
	for _i in SEGMENTS:
		rects.append(Rect2(x, y, width, 12.0))
		x += width + gap
	return rects


static func ball_offset(age: float) -> float:
	return -absf(sin(age * PI * BALL_HOPS_PER_SEC)) * BALL_BOUNCE_PX


func _draw() -> void:
	if not visible:
		return
	var a := clampf(fade, 0.0, 1.0)
	draw_rect(Rect2(Vector2.ZERO, size), Color(NAVY.r, NAVY.g, NAVY.b, 0.97 * a))
	draw_rect(PLATE_RECT, Color(PLATE.r, PLATE.g, PLATE.b, a))
	draw_rect(PLATE_RECT, Color(GOLD.r, GOLD.g, GOLD.b, a), false, 3.0)
	_draw_ball(a)
	_draw_status(a)
	_draw_segments(a)
	_draw_tip(a)


func _draw_ball(a: float) -> void:
	var picture := _ball_texture()
	var ball_h := BALL_SIZE * (32.0 / 24.0)
	var center := Vector2(
		PLATE_RECT.position.x + PLATE_RECT.size.x * 0.5,
		PLATE_RECT.position.y + 62.0 + ball_offset(age) + ball_h * 0.5
	)
	var spin := sin(age * TAU * 0.8) * 0.35
	var lift := clampf(-ball_offset(age) / BALL_BOUNCE_PX, 0.0, 1.0)
	var shadow_w := BALL_SIZE * (1.0 - lift)
	var shadow := Rect2(center.x - shadow_w * 0.5, PLATE_RECT.position.y + 92.0, shadow_w, 4.0)
	draw_rect(shadow, Color(0.02, 0.025, 0.03, 0.55 * a))
	draw_set_transform(center, spin, Vector2.ONE)
	if picture == null:
		draw_circle(Vector2.ZERO, BALL_SIZE * 0.5, Color(0.42, 0.24, 0.10, a))
	else:
		draw_texture_rect(picture, Rect2(-BALL_SIZE * 0.5, -ball_h * 0.5, BALL_SIZE, ball_h), false, Color(1, 1, 1, a))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func _draw_status(a: float) -> void:
	var shown := status_frame(status, age)
	var anchor := base_text(status) + "..."
	var width := BitmapFonts.measure_px("ui", anchor, STATUS_PX)
	var at := Vector2(PLATE_RECT.position.x + (PLATE_RECT.size.x - float(width)) * 0.5, PLATE_RECT.position.y + 116.0)
	BitmapFonts.paint_px(self, "ui", shown, at, STATUS_PX, Color(GOLD.r, GOLD.g, GOLD.b, a))


func _draw_segments(a: float) -> void:
	var lit := lit_segment(age)
	var rects: Array = segment_rects()
	for i in rects.size():
		var behind := (lit - int(i) + SEGMENTS) % SEGMENTS
		var ink := DIM
		if behind == 0:
			ink = GOLD
		elif behind == 1:
			ink = DIM.lerp(GOLD, 0.55)
		elif behind == 2:
			ink = DIM.lerp(GOLD, 0.25)
		var seg: Rect2 = rects[i]
		draw_rect(seg, Color(ink.r, ink.g, ink.b, a))


func _draw_tip(a: float) -> void:
	if tip == "":
		return
	var width := BitmapFonts.measure_px("ui", tip, TIP_PX)
	var at := Vector2(
		PLATE_RECT.position.x + (PLATE_RECT.size.x - float(width)) * 0.5,
		PLATE_RECT.position.y + PLATE_RECT.size.y - 40.0
	)
	BitmapFonts.paint_px(self, "ui", tip, at, TIP_PX, Color(CREAM.r, CREAM.g, CREAM.b, 0.85 * a))


func _ball_texture() -> Texture2D:
	if _ball != null:
		return _ball
	if not ResourceLoader.exists(BALL_PATH):
		return null
	_ball = load(BALL_PATH) as Texture2D
	return _ball
