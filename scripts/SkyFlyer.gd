class_name SkyFlyer
extends RefCounted

const BLIMP_SHEET_PATH := "res://art/field/blimp-a-sheet-8x11.png"
const BLIMP_FRAME_W := 512
const BLIMP_FRAME_H := 192
const BLIMP_HFRAMES := 8
const BLIMP_VFRAMES := 11
const BLIMP_FRAME_COUNT := 88
const BLIMP_FPS := 12.0
const BLIMP_ANGULAR_WIDTH_DEG := 14.0
const BLIMP_BAND := 0.40
const BLIMP_RADIUS_FRAC := 0.90
const BLIMP_AZ_START_DEG := -55.0
const BLIMP_AZ_END_DEG := 55.0
const BLIMP_SPEED_DEG_PER_SEC := 2.5
const BLIMP_FIRST_DELAY_SEC := 4.0
const BLIMP_GAP_MIN_SEC := 20.0
const BLIMP_GAP_MAX_SEC := 60.0
const BLIMP_ON_BOSS := false
const PLANE_SHEET_PATHS: PackedStringArray = [
	"res://art/field/banner-plane-go-for-three-sheet-6x1.png",
	"res://art/field/banner-plane-no-doinks-sheet-6x1.png",
	"res://art/field/banner-plane-nice-kick-sheet-6x1.png",
]
const PLANE_BANNER_COUNT := 3
const PLANE_FRAME_W := 704
const PLANE_FRAME_H := 128
const PLANE_HFRAMES := 6
const PLANE_VFRAMES := 1
const PLANE_FRAME_COUNT := 6
const PLANE_FPS := 10.0
const PLANE_ANGULAR_WIDTH_DEG := 20.0
const PLANE_BAND := 0.25
const PLANE_RADIUS_FRAC := 0.90
const PLANE_AZ_START_DEG := -55.0
const PLANE_AZ_END_DEG := 55.0
const PLANE_SPEED_DEG_PER_SEC := 5.0
const PLANE_FIRST_DELAY_SEC := 12.0
const PLANE_GAP_MIN_SEC := 30.0
const PLANE_GAP_MAX_SEC := 80.0
const PLANE_RETRY_SEC := 3.0
const PLANE_ON_BOSS := false

var flying := false
var az_deg := 0.0
var wait_left := BLIMP_FIRST_DELAY_SEC
var anim_time := 0.0
var rng := RandomNumberGenerator.new()
var plane_flying := false
var plane_az_deg := 0.0
var plane_wait_left := PLANE_FIRST_DELAY_SEC
var plane_anim_time := 0.0
var plane_rng := RandomNumberGenerator.new()
var banner_id := 0


func _init() -> void:
	rng.randomize()
	plane_rng.randomize()
	wait_left = BLIMP_FIRST_DELAY_SEC
	plane_wait_left = PLANE_FIRST_DELAY_SEC


func tick(delta: float) -> void:
	anim_time += delta
	if not flying:
		wait_left -= delta
		if wait_left <= 0.0:
			flying = true
			az_deg = BLIMP_AZ_START_DEG
		return
	az_deg += BLIMP_SPEED_DEG_PER_SEC * delta
	if az_deg >= BLIMP_AZ_END_DEG:
		flying = false
		wait_left = rng.randf_range(BLIMP_GAP_MIN_SEC, BLIMP_GAP_MAX_SEC)


func frame() -> int:
	var index := int(anim_time * BLIMP_FPS) % BLIMP_FRAME_COUNT
	if index < 0:
		index += BLIMP_FRAME_COUNT
	return index


func tick_plane(delta: float, blimp_is_flying: bool) -> void:
	plane_anim_time += delta
	if not plane_flying:
		plane_wait_left -= delta
		if plane_wait_left <= 0.0:
			if blimp_is_flying:
				plane_wait_left = PLANE_RETRY_SEC
			else:
				plane_flying = true
				plane_az_deg = PLANE_AZ_START_DEG
				banner_id = plane_rng.randi_range(0, PLANE_BANNER_COUNT - 1)
		return
	plane_az_deg += PLANE_SPEED_DEG_PER_SEC * delta
	if plane_az_deg >= PLANE_AZ_END_DEG:
		plane_flying = false
		plane_wait_left = plane_rng.randf_range(PLANE_GAP_MIN_SEC, PLANE_GAP_MAX_SEC)


func plane_frame() -> int:
	var index := int(plane_anim_time * PLANE_FPS) % PLANE_FRAME_COUNT
	if index < 0:
		index += PLANE_FRAME_COUNT
	return index


static func elevation_deg(cam_pos: Vector3, look: Vector3, fov_deg: float, band: float) -> float:
	var board = load("res://scripts/main.gd")
	var ahead := look - cam_pos
	var look_elev := rad_to_deg(atan2(ahead.y, Vector2(ahead.x, ahead.z).length()))
	var top_elev := look_elev + fov_deg * 0.5
	var roof := Vector3(0.0, board.STAND_HEIGHT, board.STAND_BOWL_Z - 2.0 * board.STAND_TIER_STEP) - cam_pos
	var roof_elev := rad_to_deg(atan2(roof.y, Vector2(roof.x, roof.z).length()))
	return roof_elev + band * (top_elev - roof_elev)


static func direction(az: float, el: float) -> Vector3:
	var az_rad := deg_to_rad(az)
	var el_rad := deg_to_rad(el)
	return Vector3(sin(az_rad) * cos(el_rad), sin(el_rad), -cos(az_rad) * cos(el_rad))
