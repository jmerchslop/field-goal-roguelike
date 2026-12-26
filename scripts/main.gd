extends Node3D

# Shows the kick in 3D and reads the keyboard.
# Kick rules live in KickLogic. The run lives in RunLogic.
# 1 unit = 1 yard. The goal line is Z = 0. The kicker stands on +Z and looks toward -Z.
# Negative sideways yards are -X, which is screen-left when you look up-field.

const ScreenshotDriverScript := preload("res://scripts/ScreenshotDriver.gd")
const BALL_RADIUS := 0.18

var logic := KickLogic.new()
var run := RunLogic.new()
var _taking_pictures := false
var _approach_time := 0.0
var _bank_time := 0.0
var selecting := false
var showing_records := false
var records_page := 0
var front := FrontEnd.new()
var paused := false
const CLOCK_READY_DELAY_S := 0.75
var _twist_time := 0.0
var _twist_armed := false
var _clock_done := false
var _clock_ready := 0.0
var _clock_held := false
var _clock_holding_beat := false
var _clock_opened := false
var _clock_logged := false
var clock_sounds: Array[String] = []
var _posts_judged := false
var _bridge_time := 0.0
var _bridge_judged := false
var _bridge_hold := -1.0
const DRAW_BRIDGE_WALL := "res://art/field/draw_bridge_wall.png"
const DRAW_BRIDGE_SIDE := Color(113.0 / 255.0, 109.0 / 255.0, 102.0 / 255.0)
const DRAW_BRIDGE_FIELD_Y := 0.03
const TUNNEL_CLEAR_MARGIN_PX := 36.0
const TUNNEL_EDGE_ALPHA := 0.32
var pause_index := 0
var pause_settings := false
const PAUSE_BUTTON_COUNT := 4
const PAUSE_SETTINGS_INDEX := 2
var _checkpoint: Dictionary = {}
var save_note := ""
var _note_time := 0.0
var hold_desktop_quit := false
var _trophy_time := 0.0
var _unlock_time := 0.0
var _unlock_seen := ""
var _frame_watch := 0.0
var _frame_peak := 0.0
var _cash_time := 0.0
var _vitamin_time := 0.0
var highlight := -1
var end_age := -1.0
var end_choice := 0
var tad_card_age := -1.0
var tad_card_fade := -1.0
var tad_card_done := false
var tad_picker_slot := -1
const SELECT_FLIP_SEC := 0.3
const SKIN_COUNT := 3
var select_back_slot := -1
var select_skin := 0
var run_color_skin := false
var run_legendary := false
var _pending_color_skin := false
var _pending_legendary := false
var select_flip_age := -1.0
var select_flip_to_back := true
var meter_time := 0.0
var _pose := "idle"
var _run_time := 0.0
var _swing_time := 0.0
var _swing_from := 0.0
var _early_swing := false
var _swinging := false
var _sway_time := 0.0
var _power_press_queued := false

var _world: Node3D
var _camera: Camera3D
var _shot_cam_hold := false
var _ball: Sprite3D
var _tee: MeshInstance3D
var _arrow: MeshInstance3D
var aim_corridor := {
	"visible": false,
	"origin": Vector3.ZERO,
	"far": Vector3.ZERO,
	"width": 0.0,
	"left": Vector3.ZERO,
	"right": Vector3.ZERO,
}
var _shadow: MeshInstance3D
var _shadow_mat: StandardMaterial3D
var _ball_edge: Sprite3D
var _ball_doinked := false
var _ball_doink_time := 0.0
var _ball_held := false
var _ball_hold_sy := 1.0
var _ball_hold_sx := 1.0
var _ball_hold_roll := 0.0
var _kicker_sprite: Sprite3D
var _post_l: MeshInstance3D
var _goal_stem: MeshInstance3D
var _post_r: MeshInstance3D
var _crossbar: MeshInstance3D
var _bridge: MeshInstance3D
var _mud: MeshInstance3D
var _marks: Node3D
var _stands: Node3D
var _benches: Node3D
var _extras: Node3D
var _floods: Node3D
var _ring: Sprite3D
var _ring_glow: Sprite3D
var _ring_pop := -1.0
var _inner_ring: Sprite3D
var _inner_zone: Node3D
var _inner_zone_fill: MeshInstance3D
var _inner_zone_left: MeshInstance3D
var _inner_zone_right: MeshInstance3D
var _inner_zone_fill_mat: StandardMaterial3D
var _inner_zone_edge_mat: StandardMaterial3D
var _inner_pop := -1.0
var glare_time := 0.0
var offer_hover := -1
var offer_hover_from := -1
var offer_hover_age := 0.08
var offer_primed := false
var help_open := false
var help_page := 0
var first_run_help_live := false
var _first_run_help_open := false
var _beams: Node3D
var _beam_mat: ShaderMaterial
var _pool_mat: ShaderMaterial
var _glare_mat: ShaderMaterial
var _skirt_mat: ShaderMaterial
var _beam_span := -1.0
var _beam_tee_x := 0.0
var _beam_tee_z := -1.0
var _stand_mats: Array[ShaderMaterial] = []
var _stand_decks: MeshInstance3D
var _deck_mat: ShaderMaterial
var stand_deck_list: Array = []
var _stand_shader: Shader
var _castle_stand_shader: Shader
var lights_look := {
	"on": false,
	"beams": 0,
	"sky": Color.WHITE,
	"stands": Color.WHITE,
	"breath_sec": BEAM_BREATH_SEC,
	"peak": BEAM_PEAK,
	"pool": BEAM_POOL,
}
var _sky_mat: ShaderMaterial
var sky_texture_path := ""
var skyflyer: SkyFlyer = SkyFlyer.new()
var _blimp: Sprite3D
var _plane: Sprite3D
var _weather_anchor: Node3D
var _rain: GPUParticles3D
var _snow: GPUParticles3D
var weather_state := {
	"kind": "none",
	"amount": 0,
	"fall": 0.0,
	"dim": 1.0,
}
var grass_bounds := {
	"min_z": 0.0,
	"max_z": 0.0,
	"tile": GRASS_TILE_YARDS,
}
var _field_distance := -1.0
# Grass box is 54 yards wide. Painted sidelines sit at ±25. Stands sit just outside the grass.
const STAND_X := 27.45
const BENCH_PATH := "res://art/field/sideline-bench-group.png"
const BENCH_MD5 := "1ad18818c9c50a231cc231a6b95560d1"
# First group is 24 yards downfield of the tee. Centers are 11 yards apart.
# At this scale the group is about 2.6 yards wide, so 11 yards leaves a clear
# stretch of apron between copies.
const BENCH_FIRST_DOWNFIELD := 24.0
const BENCH_SPACING_YARDS := 11.0
# Apron is x = 25 to STAND_X. Plant toward the stands, not on the white line.
const BENCH_X := 26.4
const BENCH_FOOT_ROW := 375.0
const BENCH_CANVAS_H := 384.0
# Standing coach, cap at sprite y=12 to the baseline y=375.
const BENCH_PERSON_PX := 364.0
# The 35-yard aim camera sits about 30.5 yards in front of the first group.
# At fov 58 and 720 px, 40 screen pixels is 1.88 yards of person.
const BENCH_PIXEL_SIZE := 1.88 / BENCH_PERSON_PX
const BENCH_FOOT_Y := 0.06
# Two static figures in the gap after each bench, toward the posts.
const EXTRA_FIRST_OFFSET := 2.5
const EXTRA_SPACING := 2.0
# Exactly 2.5 yards is the designed gap, so only a closer figure counts as overlap.
const EXTRA_BENCH_CLEAR := 2.5
const EXTRA_PATHS: Array[String] = [
	"res://art/field/bench-extra-1-helmet.png",
	"res://art/field/bench-extra-2-kneel.png",
	"res://art/field/bench-extra-3-stretch.png",
	"res://art/field/bench-extra-4-trainer.png",
	"res://art/field/bench-extra-5-lineman.png",
]
const EXTRA_FOOT_ROWS: Array[float] = [375.0, 295.0, 407.0, 375.0, 375.0]
const EXTRA_CANVAS_H: Array[float] = [384.0, 304.0, 416.0, 384.0, 384.0]
const STAND_HEIGHT := 14.0
const STAND_TILE := 28.0
const STAND_BOWL_Z := -2.4
const STAND_TIER_STEP := 3.0
const STAND_ROOF_DEPTH := 16.0
const DECK_STADIUM := Color8(20, 21, 25)
const DECK_CASTLE := Color8(46, 43, 48)
# Lamp underside sits on the 14-yard roof. Empty canvas padding is not steel.
const LIGHT_SIDE_PIXEL := 14.0 / 569.0
const LIGHT_END_PIXEL := 14.0 / 370.0
# The low kick camera looks up at a roof that is closer than the mast, so the
# lamps have to sit a little above the 14-yard wall or the stands swallow them.
const LIGHT_SIDE_LIFT := 0.95
const LIGHT_SIDE_OUT := 3.2
const LIGHT_END_BACK := 2.6
const LIGHT_SPACING := 90.0
# Lamp rows measured from the gantry art. The beam starts on the yellow faces.
const LAMP_SIDE_ROW := 429.0
const LAMP_END_ROW := 211.0
const LAMP_SIDE_CANVAS := 1024.0
const LAMP_END_CANVAS := 640.0
const LAMP_SIDE_FOOT := 1008.0
const LAMP_END_FOOT := 624.0
const BEAM_MAX := 8
const BEAM_BREATH_SEC := 2.0
const BEAM_BREATH := 0.15
const BEAM_PEAK := 0.30
const BEAM_POOL := 0.15
const BEAM_FADE_POW := 1.35
const GLARE_PEAK := 0.32
const GLARE_RADIUS := 2.0
const PLAY_HALF := 27.0
const PLAY_Z := -8.0
const CLEAR_EDGE := Color(0.64, 0.80, 0.95)
# Horizon band of the Endless night painting, RGB 42, 55, 100.
const NIGHT_EDGE := Color8(42, 55, 100)
# About 35% darker than white, pulled toward cool navy. Stands are about 20% darker.
const DUSK_SKY := Color(0.58, 0.66, 0.82)
const DUSK_STAND := Color(0.78, 0.80, 0.84)
# Painted stand colors that must stay still: roof, base, rails, walkway.
const STAND_ARCH_RGB: Array[Vector3i] = [
	Vector3i(20, 21, 25),
	Vector3i(14, 15, 18),
	Vector3i(22, 23, 27),
	Vector3i(158, 195, 225),
	Vector3i(120, 160, 196),
	Vector3i(196, 222, 240),
	Vector3i(196, 150, 98),
	Vector3i(236, 196, 140),
	Vector3i(121, 93, 60),
	Vector3i(146, 121, 86),
	Vector3i(34, 32, 32),
]
# Fan dots are the speckles brighter than the near-black gaps.
const STAND_DOT_MIN := 52
# One hop up and back. 0.8s of a 3.2s gap means about 1 in 4 dots is moving.
const STAND_BOB_PIXELS := 2.0
const STAND_BOB_SEC := 0.8
const STAND_BOB_CYCLE := 3.2
const LIGHT_SIDE_PATH := "res://art/field/floodlight-sideline.png"
const LIGHT_SIDE_B_PATH := "res://art/field/floodlight-sideline-b.png"
const LIGHT_END_PATH := "res://art/field/floodlight-endzone.png"
const RING_PATH := "res://art/field/bonus-coin.png"
const RING_PIXEL := 3.0 / 713.0
const RING_CENTER_Y := 5.33
const RING_POP_SEC := 0.25
const BONUS_RING_GLOW_SCALE := 1.16
const BONUS_RING_GLOW_COLOR := Color(1.0, 0.90, 0.40)
const BONUS_RING_GLOW_ALPHA_MIN := 0.30
const BONUS_RING_GLOW_ALPHA_MAX := 0.60
const BONUS_RING_GLOW_PERIOD := 1.2
const INNER_ZONE_BOTTOM := 3.45
const INNER_ZONE_TOP := 13.33
const INNER_ZONE_EDGE := 0.06
const INNER_ZONE_GREEN := Color(0.30, 1.00, 0.40)
const INNER_ZONE_FILL_ALPHA := 0.28
const INNER_ZONE_EDGE_ALPHA := 0.75
const INNER_ZONE_FIRE := Color(1.0, 0.55, 0.1)
const GRASS_TILE_YARDS := 12.0
const GRASS_PATH := "res://art/field/grass-tile.png"
const SNOW_GROUND_PATH := "res://art/field/snow-ground-tile.png"
const SKY_CLEAR_PATH := "res://art/field/sky-clear.png"
const SKY_OVERCAST_PATH := "res://art/field/sky-overcast.png"
const SKY_NIGHT_PATH := "res://art/field/endless/endless-night-sky.png"
const SUN_ENERGY := 1.25
const AMBIENT_ENERGY := 0.7
const OVERCAST_DIM := 0.74
const MUD_PATCH_WIDTH := 3.2
const MUD_PATCH_DEPTH := 2.4
const MUD_PATCH_THICK := 0.02
const MUD_PATCH_Y := 0.05
const RAIN_PARTICLES := 360
const MONSOON_PARTICLES := 780
const SNOW_PARTICLES := 200
const RAIN_FALL := 16.0
const MONSOON_FALL := 28.0
const SNOW_FALL := 2.4
const _STAND_PATHS: Array[String] = [
	"res://art/field/crowd-stand-strip-a.png",
	"res://art/field/crowd-stand-strip-b.png",
	"res://art/field/crowd-stand-strip-c.png",
]
const CASTLE_FLOOR_PATH := "res://art/field/endless/endless-floor-tile.png"
const _CASTLE_STAND_PATHS: Array[String] = [
	"res://art/field/endless/endless-wall-strip-a.png",
	"res://art/field/endless/endless-wall-strip-b.png",
	"res://art/field/endless/endless-wall-strip-c.png",
]
# Left A-C-B, right B-A-C, bowl A-B-C. Not mirrored.
const _STAND_LEFT: Array[int] = [0, 2, 1]
const _STAND_RIGHT: Array[int] = [1, 0, 2]
const _STAND_BOWL: Array[int] = [0, 1, 2]
var stand_bounds := {
	"min_z": 0.0,
	"max_z": 0.0,
	"x": STAND_X,
	"height": STAND_HEIGHT,
	"nodes": 0,
	"variants": 3,
}
# 0 is the real kick. 1..4 preview 75, 200, 500, 1000, then back to the real kick.
var _preview_step := 0
var too_weak_age := -1.0
var too_weak_flavor := ""
var too_weak_numbers := ""
var too_weak_debug := ""
var _too_weak_sounded := false
var result_age := 0.0
var cam_w := 0.0
var cam_started := false
var _special_banner := 0.0
var _fire_sound_played := false
var _gust_owed := false
var _gust_keep := false
var _embers: CPUParticles3D
const FIRE_WHOOSH := "res://audio/sfx_on_fire_whoosh.ogg"
var cam_skipped := false
var cam_delay := 0.0
var _cam_hold: Dictionary = {}
var _cam_hold_on := false
const _PREVIEW_DISTANCES: Array[float] = [75.0, 200.0, 500.0, 1000.0]
var _ribbon_l: MeshInstance3D
var _ribbon_r: MeshInstance3D
var _ribbon_time := 0.0
const _POST_TOP_Y := 13.33
const CONE_LENGTH_YARDS := 5.0
const CONE_MOUTH_YARDS := 0.12
const CONE_NEAR_HALF := 0.16
const TRAIL_POINT_CAP := 80
const TRAIL_FADE_SEC := 0.55
const TRAIL_LENGTH_YARDS := 8.0
const TRAIL_WORLD_HALF := 0.028
const TRAIL_MIN_PIXELS := 3.2
# Visual only. Jordan can tune these without touching the kick.
const BALL_TEE_HEIGHT_YD := 0.65
const BALL_EDGE_ON := true
const BALL_EDGE_BRIGHTNESS := 0.45
const BALL_ART_LONG_PX := 17.0
const BALL_SHADOW_FALLOFF_YD := 3.0
const BALL_SHADOW_TEE_ALPHA := 0.35
const BALL_SHADOW_MIN_ALPHA := 0.12
const BALL_SHADOW_PEAK_YD := 6.4
const BALL_SHADOW_OVAL := 1.35
const BALL_TUMBLE_MIN := 0.62
const BALL_SPIN_MIN_RPS := 1.8
const BALL_SPIN_MAX_RPS := 3.6
const BALL_SPIN_OVERPOWER_RPS := 4.2
const BALL_ROLL_DEG := 6.0
const BALL_ROLL_HZ := 1.2
const BALL_SHANK_SPIN := 0.6
const BALL_SHANK_ROLL_DEG := 25.0
const BALL_SHANK_HZ_A := 2.3
const BALL_SHANK_HZ_B := 3.7
const BALL_SHANK_SX_MIN := 0.85
const BALL_DOINK_ROLL_DEG := 20.0
const BALL_DOINK_ROLL_SEC := 0.3
const BALL_SETTLE_SEC := 0.15
const BALL_POP := 0.20
const BALL_POP_PEAK_YD := 6.4
const BALL_MIN_PIXELS := 8.0
const BALL_MIN_REF_HEIGHT := 576.0
const BALL_TRAIL_START_YD := 0.12
const TRAIL_COLOR := Color(1.0, 0.93, 0.8, 1.0)
var _trail: MeshInstance3D
var _trail_points := PackedVector3Array()
var _trail_alpha := 1.0
var _trail_fade := 0.0
var _hud
const LOADING_LAYER := 50
const LOADING_MIN_SEC := 0.3
const LOADING_READY_STATUS := "LINING UP THE KICK..."
var loading_instant := DisplayServer.get_name() == "headless"
var loading_log: Array = []
var _loading_count := 0
var _veil: LoadingVeil


func _ready() -> void:
	Loadout.print_sprite_map()
	logic.stats = run.stats
	_world = $World
	_camera = $Camera3D
	_hud = $HUD/Overlay
	_hud.game = self
	_add_loading_veil()
	_style_world()
	_build_field()
	_build_uprights()
	_build_ball()
	_build_kicker_sprite()
	selecting = false
	front.screen = FrontEnd.Screen.TITLE
	highlight = -1
	_show_fresh_unlocks()
	get_tree().set_auto_accept_quit(false)
	if OS.get_environment("FG_SHOTS") != "1":
		return
	_taking_pictures = true
	var driver := ScreenshotDriverScript.new()
	driver.board = self
	var dir := OS.get_environment("FG_SHOT_DIR")
	if dir != "":
		driver.shot_dir = dir
	driver.name = "ScreenshotDriver"
	add_child(driver)


func load_current_kick() -> void:
	_clear_trail()
	logic.reset_kick()
	_copy_run_onto_kick()
	if _preview_step > 0:
		logic.kick_distance = shown_distance()
	logic.sync_tee()
	_approach_time = 0.0
	_bank_time = 0.0
	_arm_boss_twist()
	if OS.is_debug_build() and OS.get_environment("FX1_FRAMES") == "1":
		_frame_watch = 1.0
		_frame_peak = 0.0
	consider_too_weak()
	_arm_tad_card()
	refresh_view()


func _copy_run_onto_kick() -> void:
	logic.kick_distance = run.distance_yards()
	logic.start_lateral_yards = run.spot_yards
	run.prepare_kick_stats()
	logic.stats = run.stats
	logic.wind_speed = run.wind_speed
	logic.wind_direction = run.wind_direction
	logic.insurance_ready = run.insurance_left > 0
	logic.luck = run.luck()
	logic.insured = false
	logic.lucky_save = false
	_copy_weather_onto_kick()
	logic.post_half_gap = run.post_half_gap()
	logic.post_center = float(run.post_shift_yards())
	logic.hold_result = run.posts_move() and not run.practicing
	logic.heavy_ball = run.has_curse(Loadout.HEAVY)
	logic.howling_wind = run.has_curse(Loadout.HOWLING)
	logic.shaky = run.has_curse(Loadout.SHAKY)
	logic.angle_scale = run.stats.angle_scale
	logic.practice_swing = run.practicing
	run.special_for_kick()
	_special_banner = 0.0
	_fire_sound_played = false
	meter_time = 0.0
	_reset_kick_pose()
	var gust_was_owed := _gust_owed
	Sfx.begin_kick()
	if _gust_keep:
		_gust_keep = false
		_gust_owed = gust_was_owed
		Sfx.kick_gust = not gust_was_owed
	else:
		_arm_wind_gust()
	_remember_run()


func _wind_gust_blocked() -> bool:
	if front == null or front.screen != FrontEnd.Screen.PLAY:
		return true
	if selecting or showing_records:
		return true
	if run == null:
		return true
	if run.awaiting_shop or run.awaiting_offer or run.awaiting_mulligan:
		return true
	if logic.phase != KickLogic.Phase.AIMING:
		return true
	if run.practicing or logic.practice_swing:
		return true
	return false


func _arm_wind_gust() -> void:
	_gust_owed = false
	if logic.practice_swing or logic.effective_wind_mph() < 8:
		return
	_gust_owed = true
	_release_wind_gust()


func _release_wind_gust() -> void:
	if not _gust_owed or _wind_gust_blocked():
		return
	_gust_owed = false
	Sfx.gust()


func settle_kick() -> void:
	if logic.phase == KickLogic.Phase.RESULT and not ResultStamp.hold_ready(reaction_age()):
		return
	if _preview_step > 0 and logic.phase == KickLogic.Phase.RESULT:
		var dist := shown_distance()
		logic.reset_kick()
		logic.kick_distance = dist
		logic.start_lateral_yards = run.spot_yards
		logic.sync_tee()
		_reset_kick_pose()
		refresh_view()
		return
	if logic.phase != KickLogic.Phase.RESULT:
		return
	if run.kick_resolved or run.awaiting_mulligan or run.awaiting_offer:
		return
	if run.practicing:
		run.end_practice()
		# Practice reloads this same kick. It does not earn another gust.
		_gust_keep = true
		load_current_kick()
		return
	if run.can_mulligan(logic.result_text):
		run.begin_mulligan(logic.result_text, logic.offset_yards, logic.perfect, logic.inner_ring_hit)
		return
	if logic.insured:
		run.consume_insurance()
	run.resolve_kick(logic.result_text, logic.offset_yards, logic.perfect, logic.inner_ring_hit)
	_cash_time = 0.0
	_finish_resolved_kick()


func _finish_resolved_kick() -> void:
	if run.phase != RunLogic.Phase.PLAYING:
		run.bomb_bonus_pending = false
	if run.ring_offer_pending:
		if run.open_ring_offer():
			_remember_run()
			return
		if run.phase == RunLogic.Phase.PLAYING:
			run.begin_retry()
			load_current_kick()
		return
	if run.forced_curse_due():
		if run.open_forced_curse_offer():
			_remember_run()
			return
	if run.wants_upgrade():
		run.roll_offer()
		_remember_run()
	elif run.phase == RunLogic.Phase.PLAYING:
		run.begin_retry()
		load_current_kick()


func retake_with_mulligan() -> void:
	if not run.use_mulligan():
		return
	_cue("mulligan")
	var distance := logic.kick_distance
	var spot := logic.start_lateral_yards
	logic.reset_kick()
	logic.kick_distance = distance
	logic.start_lateral_yards = spot
	_copy_run_onto_kick()
	logic.sync_tee()
	_approach_time = 0.0
	_bank_time = 0.0
	consider_too_weak()
	refresh_view()


func _cue(context: String) -> void:
	Sfx.cue(context)


func _sync_kick_audio(phase_before: int, forward_before: float) -> void:
	# Practice Swing uses this same path. It does not pick a different pool.
	var flying := logic.phase == KickLogic.Phase.FLIGHT or logic.phase == KickLogic.Phase.RESULT
	var was_meter := phase_before == KickLogic.Phase.AIMING or phase_before == KickLogic.Phase.POWER or phase_before == KickLogic.Phase.ACCURACY
	if was_meter and flying:
		Sfx.struck(logic.shanked, logic.accuracy_error, logic.stats.perfect_band, logic.stats.good_band, logic.perfect)
	var hits_post := logic.result_text == "DOINK" or logic.bank_shot
	if hits_post and forward_before < logic.kick_distance and logic.ball_forward_yards >= logic.kick_distance:
		Sfx.post()
	var wall_plane := logic.wall_plane_forward()
	if logic.result_text == "WALL" and forward_before < wall_plane and logic.ball_forward_yards >= wall_plane:
		Sfx.wall()


func _choose_card(index: int) -> void:
	# Read this before the pick. pick_card clears forced_offer_live.
	var forced := run.forced_offer_live
	if not run.pick_card(index):
		return
	_cue("offer")
	# A forced curse is the only pick on this kick. Do not open a normal offer after it.
	if run.open_bomb_offer():
		_remember_run()
		refresh_view()
		return
	if forced:
		_after_cards()
		return
	_after_cards()


func _pick_rung(index: int) -> void:
	if not run.pick_rung(index, logic):
		refresh_view()
		return
	_cue("offer")
	logic.kick_distance = run.distance_yards()
	logic.sync_tee()
	consider_too_weak()
	_remember_run()
	refresh_view()


func _after_cards() -> void:
	if run.last_result_made:
		if run.follow_offer() == "shop":
			_remember_run()
			refresh_view()
			return
		advance_run()
	else:
		run.begin_retry()
		load_current_kick()
	refresh_view()


func _leave_shop() -> void:
	if not run.awaiting_shop:
		return
	run.leave_shop()
	if run.last_result_made:
		advance_run()
	refresh_view()


func confirm_kicker() -> void:
	_preview_step = 0
	var id := Kickers.id_for_slot(highlight)
	if id == "":
		return
	if not Kickers.is_unlocked(id):
		save_note = Kickers.unlock_hint(id)
		refresh_view()
		return
	_start_run(id, front.run_mode)


func play_again() -> void:
	var id := run.kicker_id
	var mode := run.run_mode
	if id == "" or not Kickers.is_unlocked(id):
		open_select()
		return
	front.run_mode = mode
	highlight = Kickers.slot_for(id)
	_start_run(id, mode)


func select_flip_progress() -> float:
	if select_flip_age < 0.0:
		return 1.0 if select_back_slot >= 0 else 0.0
	var along := clampf(select_flip_age / SELECT_FLIP_SEC, 0.0, 1.0)
	if select_flip_to_back:
		return along
	return 1.0 - along


func select_back_showing() -> bool:
	return select_back_slot >= 0 and select_flip_progress() >= 0.5


func begin_select_flip(to_back: bool) -> void:
	if select_flip_age >= 0.0:
		return
	if to_back:
		if highlight < 0:
			return
		select_back_slot = highlight
		select_skin = 0
		select_flip_to_back = true
	else:
		if select_back_slot < 0:
			return
		select_flip_to_back = false
	select_flip_age = 0.0
	_cue("select")


func tick_select_flip(delta: float) -> void:
	if select_flip_age < 0.0:
		return
	select_flip_age += delta
	if select_flip_age < SELECT_FLIP_SEC:
		return
	select_flip_age = -1.0
	if not select_flip_to_back:
		select_back_slot = -1


func press_select_go() -> void:
	if not select_back_showing() or select_flip_age >= 0.0:
		return
	var id := Kickers.id_for_slot(highlight)
	if not skin_owned(id, select_skin):
		return
	_pending_color_skin = select_skin == 1 and id != "" and SaveData.tad_unlocked(id) >= 1
	_pending_legendary = select_skin == 2 and id != "" and SaveData.legendary_unlocked(id)
	confirm_kicker()


func skin_owned(id: String, skin: int) -> bool:
	if skin == 1:
		return color_skin_unlocked(id)
	if skin == 2:
		return legendary_unlocked(id)
	return true


func skin_portrait(id: String, skin: int) -> String:
	if skin == 1:
		return Kickers.color_skin_portrait(id)
	if skin == 2:
		return Kickers.legendary_portrait(id)
	return ""


static func skin_unlock_hint(skin: int) -> String:
	if skin == 1:
		return "WIN STANDARD"
	if skin == 2:
		return "WIN AT TAD 5"
	return ""


func step_select_skin(delta: int) -> void:
	select_skin = posmod(select_skin + delta, SKIN_COUNT)
	_cue("menu")
	refresh_view()


func color_skin_unlocked(id: String) -> bool:
	return SaveData.tad_unlocked(id) >= 1


func legendary_unlocked(id: String) -> bool:
	return SaveData.legendary_unlocked(id)


func skin_band_label(id: String) -> String:
	if select_skin == 1:
		if color_skin_unlocked(id):
			return "SKIN"
		return "LOCKED"
	if select_skin == 2:
		if legendary_unlocked(id):
			return "LEGENDARY"
		return "LOCKED"
	return "DEFAULT"


func _start_run(id: String, mode: String) -> void:
	_load_then("start", mode, _start_run_now.bind(id, mode))


func _start_run_now(id: String, mode: String) -> void:
	Sfx.bridge_stop()
	tad_picker_slot = -1
	select_back_slot = -1
	select_flip_age = -1.0
	too_weak_debug = ""
	too_weak_age = -1.0
	tad_card_age = -1.0
	tad_card_fade = -1.0
	tad_card_done = false
	selecting = false
	showing_records = false
	front.came_from_gate = false
	end_age = -1.0
	end_choice = 0
	_cue("select")
	run_color_skin = _pending_color_skin
	run_legendary = _pending_legendary
	_pending_color_skin = false
	_pending_legendary = false
	select_skin = 0
	run.start_with_kicker(id)
	run.run_mode = mode
	var picked := 0
	if mode == "standard":
		picked = SaveData.tad_selected(id)
	run.open_tad(picked)
	front.screen = FrontEnd.Screen.PLAY
	_tint_ball()
	load_current_kick()


func tap_f9() -> void:
	save_note = SaveData.press_f9(Time.get_ticks_msec() / 1000.0)
	_note_time = 0.0
	refresh_view()


func open_select() -> void:
	selecting = true
	showing_records = false
	end_age = -1.0
	tad_picker_slot = -1
	select_back_slot = -1
	select_skin = 0
	select_flip_age = -1.0
	front.screen = FrontEnd.Screen.SELECT
	highlight = Kickers.slot_for(Kickers.WALK_ON)
	_show_fresh_unlocks()
	refresh_view()


func _show_fresh_unlocks() -> void:
	if SaveData.fresh_unlocks.is_empty():
		return
	save_note = ", ".join(SaveData.fresh_unlocks)
	_note_time = 0.0


func _select_input(event: InputEvent) -> void:
	if select_flip_age >= 0.0:
		return
	if select_back_slot >= 0:
		_select_back_input(event)
		return
	if event is InputEventMouseMotion:
		var moved := event as InputEventMouseMotion
		var hover: int = _hud.kicker_slot_at(moved.position)
		if hover >= 0 and hover != highlight:
			highlight = hover
			tad_picker_slot = -1
			refresh_view()
		return
	if event is InputEventMouseButton:
		var mouse := event as InputEventMouseButton
		if mouse.pressed and (mouse.button_index == MOUSE_BUTTON_WHEEL_UP or mouse.button_index == MOUSE_BUTTON_WHEEL_DOWN):
			if front.run_mode == "standard" and _hud.tad_wheel_at(mouse.position):
				var wheel := 1 if mouse.button_index == MOUSE_BUTTON_WHEEL_UP else -1
				_step_tad(wheel)
			return
		if mouse.pressed and mouse.button_index == MOUSE_BUTTON_RIGHT:
			if tad_picker_slot >= 0:
				tad_picker_slot = -1
				refresh_view()
			return
		if mouse.pressed and mouse.button_index == MOUSE_BUTTON_LEFT:
			var nudged := int(_hud.tad_step_at(mouse.position))
			if nudged != 0 and tad_picker_slot == highlight:
				_step_tad(nudged)
				return
			_click_select_card(_hud.kicker_slot_at(mouse.position))
		return
	if not event is InputEventKey:
		return
	var key := event as InputEventKey
	if not key.pressed or key.echo:
		return
	if _debug_keys_on() and key.keycode == KEY_F9:
		tap_f9()
		return
	if Settings.pressed_event(event, "trophy"):
		showing_records = true
		records_page = 0
		front.records_return = FrontEnd.Screen.SELECT
		_cue("records")
		refresh_view()
		return
	if Settings.pressed_event(event, "back") and showing_records:
		showing_records = false
		_cue("records")
		refresh_view()
		return
	if Settings.pressed_event(event, "back") and not showing_records:
		if tad_picker_slot >= 0:
			tad_picker_slot = -1
			refresh_view()
			return
		_leave_character_select()
		return
	if showing_records:
		_turn_records_page(event)
		return
	if Settings.pressed_event(event, "choose_1"):
		_press_select_slot(0)
	elif Settings.pressed_event(event, "choose_2"):
		_press_select_slot(1)
	elif Settings.pressed_event(event, "choose_3"):
		_press_select_slot(2)
	elif key.keycode == KEY_4 or key.keycode == KEY_KP_4:
		_press_select_slot(3)
	elif key.keycode == KEY_5 or key.keycode == KEY_KP_5:
		_press_select_slot(4)
	elif key.keycode == KEY_6 or key.keycode == KEY_KP_6:
		_press_select_slot(5)
	elif key.keycode == KEY_7 or key.keycode == KEY_KP_7:
		_press_select_slot(6)
	elif key.keycode == KEY_8 or key.keycode == KEY_KP_8:
		_press_select_slot(7)
	elif key.keycode == KEY_LEFT or Settings.pressed_event(event, "menu_left"):
		highlight = SelectCard.step_highlight(highlight, -1, 0)
		tad_picker_slot = -1
		refresh_view()
	elif key.keycode == KEY_RIGHT or Settings.pressed_event(event, "menu_right"):
		highlight = SelectCard.step_highlight(highlight, 1, 0)
		tad_picker_slot = -1
		refresh_view()
	elif key.keycode == KEY_UP or Settings.pressed_event(event, "menu_up"):
		highlight = SelectCard.step_highlight(highlight, 0, -1)
		tad_picker_slot = -1
		refresh_view()
	elif key.keycode == KEY_DOWN or Settings.pressed_event(event, "menu_down"):
		highlight = SelectCard.step_highlight(highlight, 0, 1)
		tad_picker_slot = -1
		refresh_view()
	elif key.keycode == KEY_BRACKETLEFT:
		_step_tad(-1)
	elif key.keycode == KEY_BRACKETRIGHT:
		_step_tad(1)
	elif _debug_keys_on() and key.keycode == KEY_U and key.shift_pressed:
		_debug_tad(true)
	elif _debug_keys_on() and key.keycode == KEY_U:
		_debug_tad(false)
	elif Settings.pressed_event(event, "confirm"):
		_confirm_select()


func _select_back_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mouse := event as InputEventMouseButton
		if mouse.pressed and mouse.button_index == MOUSE_BUTTON_LEFT:
			if _hud.go_hit(mouse.position):
				press_select_go()
			else:
				var turn := int(_hud.skin_arrow_at(mouse.position))
				if turn != 0:
					step_select_skin(turn)
		return
	if not event is InputEventKey:
		return
	var key := event as InputEventKey
	if not key.pressed or key.echo:
		return
	if key.keycode == KEY_ESCAPE or Settings.pressed_event(event, "back"):
		begin_select_flip(false)
		refresh_view()
		return
	if key.keycode == KEY_BRACKETRIGHT or key.keycode == KEY_RIGHT or Settings.pressed_event(event, "menu_right"):
		step_select_skin(1)
		return
	if key.keycode == KEY_BRACKETLEFT or key.keycode == KEY_LEFT or Settings.pressed_event(event, "menu_left"):
		step_select_skin(-1)
		return
	if Settings.pressed_event(event, "confirm"):
		press_select_go()


func _press_select_slot(slot: int) -> void:
	if highlight != slot:
		highlight = slot
		tad_picker_slot = -1
		refresh_view()
		return
	_confirm_select()


func _click_select_card(slot: int) -> void:
	if slot < 0:
		return
	var previous := highlight
	highlight = slot
	var id := Kickers.id_for_slot(slot)
	if id == "" or not Kickers.is_unlocked(id):
		tad_picker_slot = -1
		select_back_slot = -1
		confirm_kicker()
		return
	if front.run_mode != "standard" or SaveData.tad_unlocked(id) < 1:
		tad_picker_slot = -1
		if previous == slot:
			begin_select_flip(true)
		refresh_view()
		return
	if tad_picker_slot == slot and previous == slot:
		begin_select_flip(true)
		refresh_view()
		return
	tad_picker_slot = slot
	refresh_view()


func _confirm_select() -> void:
	var id := Kickers.id_for_slot(highlight)
	if id == "" or not Kickers.is_unlocked(id):
		tad_picker_slot = -1
		select_back_slot = -1
		confirm_kicker()
		return
	if front.run_mode != "standard" or SaveData.tad_unlocked(id) < 1:
		tad_picker_slot = -1
		begin_select_flip(true)
		refresh_view()
		return
	if tad_picker_slot == highlight:
		begin_select_flip(true)
		refresh_view()
		return
	tad_picker_slot = highlight
	refresh_view()


func _step_tad(delta: int) -> void:
	if front.run_mode != "standard" or highlight < 0 or tad_picker_slot != highlight:
		return
	var id := Kickers.id_for_slot(highlight)
	if id == "" or not Kickers.is_unlocked(id):
		return
	SaveData.set_tad_selected(id, SaveData.tad_selected(id) + delta)
	refresh_view()


func _debug_tad(clear: bool) -> void:
	if highlight < 0:
		return
	var id := Kickers.id_for_slot(highlight)
	if id == "" or not Kickers.is_unlocked(id):
		return
	if clear:
		SaveData.debug_clear_tad(id)
		save_note = "TAD 0 DEBUG"
	else:
		var cap := SaveData.debug_raise_tad(id)
		if cap < 0:
			return
		save_note = "TAD %d DEBUG" % cap
	_note_time = 0.0
	refresh_view()


func _tint_ball() -> void:
	var info := Kickers.get_def(run.kicker_id)
	var ink := Color(0.45, 0.24, 0.1)
	if not info.is_empty():
		ink = info["color"]
	if _ball != null:
		_ball.modulate = ink.lerp(Color(0.72, 0.42, 0.18), 0.45)


func _apply_ball_sprite() -> void:
	if _ball == null:
		return
	var place := "tee"
	if logic.phase == KickLogic.Phase.FLIGHT or logic.phase == KickLogic.Phase.RESULT:
		place = "air"
	var path := Kickers.ball_sprite(run.kicker_id, place)
	var custom := path != ""
	if path == "":
		path = "res://art/field/football.png"
	if str(_ball.get_meta("art_path", "")) != path:
		_fit_sprite(_ball, path)
		_ball.set_meta("art_path", path)
	if custom:
		_ball.modulate = Color(1, 1, 1, 1)
	else:
		_tint_ball()
	_sync_ball_edge()


func advance_run() -> bool:
	if not run.go_to_next_kick():
		return false
	load_current_kick()
	return true


func restart_run() -> void:
	_preview_step = 0
	var id := run.kicker_id
	if id == "":
		open_select()
		return
	run.start_with_kicker(id)
	_tint_ball()
	load_current_kick()


func force_spot_side(side: int) -> void:
	run.set_next_side(side)


func force_weather(name: String) -> void:
	run.force_weather(name)
	_apply_conditions()
	logic.hold_result = run.posts_move() and not run.practicing
	_arm_boss_twist()
	consider_too_weak()
	refresh_view()


func _too_weak_blocked() -> bool:
	return paused or selecting or showing_records or _preview_step > 0


func consider_too_weak() -> void:
	if too_weak_age >= 0.0 or run.phase != RunLogic.Phase.PLAYING:
		return
	var report := run.too_weak_report(logic, _too_weak_blocked())
	if not bool(report["too_weak"]):
		return
	too_weak_age = 0.0
	too_weak_debug = ""
	too_weak_flavor = run.too_weak_flavor()
	too_weak_numbers = RunLogic.too_weak_numbers(float(report["best_case"]), float(report["required"]))
	_too_weak_sounded = false
	# Hold KICK CLOCK. The countdown must not start the meter under the stamp.
	_twist_armed = false
	_clock_done = false


func _finish_too_weak() -> void:
	if run.end_reason == "too_weak" and run.phase != RunLogic.Phase.PLAYING:
		too_weak_age = -1.0
		return
	too_weak_age = -1.0
	run.end_too_weak()
	refresh_view()


func _debug_too_weak_text(report: Dictionary) -> String:
	var zinc := "yes" if bool(report["zinc_block"]) else "no"
	var weak := "yes" if bool(report["too_weak"]) else "no"
	return "base %s  overpower %s  shakes %s  vitamin d %s  walk-on %s\nzinc %s  required %s  too weak %s" % [
		KickLogic.format_number(float(report["base"])),
		KickLogic.format_number(float(report["overpower"])),
		KickLogic.format_number(float(report["shakes"])),
		KickLogic.format_number(float(report["vitamin_d"])),
		KickLogic.format_number(float(report["walk_on"])),
		zinc,
		KickLogic.format_number(float(report["required"])),
		weak,
	]


func debug_too_weak(shift: bool) -> void:
	if run.phase != RunLogic.Phase.PLAYING or logic.phase != KickLogic.Phase.AIMING or run.practicing or _preview_step > 0:
		return
	if shift:
		var report := run.too_weak_report(logic, _too_weak_blocked())
		too_weak_debug = _debug_too_weak_text(report)
		print("TW1 ", too_weak_debug.replace("\n", " | "))
		refresh_view()
		return
	var before := run.too_weak_report(logic, false)
	logic.kick_distance = float(before["best_case"]) + 10.0
	logic.sync_tee()
	consider_too_weak()
	refresh_view()


func cycle_spot() -> void:
	run.cycle_debug_spot()
	logic.start_lateral_yards = run.spot_yards
	logic.sync_tee()
	refresh_view()


func preview_step() -> int:
	return _preview_step


func shown_distance() -> float:
	if _preview_step <= 0:
		return run.distance_yards()
	return _PREVIEW_DISTANCES[_preview_step - 1]


func hash_row_half() -> float:
	# Same x as a normal upright. Squeeze and Narrow Posts do not move the hashes.
	return KickConstants.POST_SEPARATION_YARDS * 0.5


func cycle_debug_distance() -> void:
	# J previews a distance. It does not spend an attempt or rewrite the kick.
	var attempts := run.attempts
	var kick_number := run.kick_number
	var saved := run.distance_yards()
	_preview_step = (_preview_step + 1) % 5
	if logic.phase != KickLogic.Phase.AIMING:
		logic.reset_kick()
		logic.post_center = float(run.post_shift_yards())
	logic.kick_distance = saved if _preview_step == 0 else shown_distance()
	logic.start_lateral_yards = run.spot_yards
	logic.sync_tee()
	if run.attempts != attempts or run.kick_number != kick_number or not is_equal_approx(run.distance_yards(), saved):
		run.attempts = attempts
		run.kick_number = kick_number
	consider_too_weak()
	refresh_view()


func camera_rig(distance: float, spot: float) -> Dictionary:
	# Up through 75 yards this is the pull-back the game already used, so a
	# Standard kick still frames the kicker and the posts the same way.
	# Farther kicks keep a real tee-to-posts gap. The camera eases its extra
	# step-back and narrows a little so 200, 500, and 1000 each look farther
	# than the last, and the uprights stay thick enough to see.
	# The look point stays on the tee's line. The posts are not pulled to center.
	var dist := KickLogic.visual_span(distance)
	var extra := 0.0
	if dist > 48.0:
		extra = (dist - 48.0) * 0.11
	if dist > 75.0:
		var at_75 := (75.0 - 48.0) * 0.11
		extra = at_75 + (dist - 75.0) * 0.035
	var back := 6.4 + extra
	var height := 3.05 + extra * 0.22
	var fov := 58.0
	var pole := 0.16
	var look_y := 1.05
	var look_z := maxf(dist - 14.0, 0.0)
	if dist > 75.0:
		# Ease the zoom so the uprights stay a goal, and keep looking near the
		# tee so the kicker does not fall out of the bottom of a long kick.
		var dist_to_posts := dist + back
		fov = clampf(58.0 - (dist - 75.0) * 0.028, 32.0, 58.0)
		var h_fov := 2.0 * atan(tan(deg_to_rad(fov) * 0.5) * KickConstants.WINDOW_WIDTH / KickConstants.WINDOW_HEIGHT)
		pole = maxf(0.16, 4.0 * h_fov * dist_to_posts / KickConstants.WINDOW_WIDTH)
		pole = minf(pole, KickConstants.POST_SEPARATION_YARDS * 0.28)
	return {
		"position": Vector3(spot - 0.05, height, dist + back),
		"look": Vector3(spot, look_y, look_z),
		"span": dist,
		"fov": fov,
		"pole": pole,
	}


func _sync_debug_loadout() -> void:
	var aim := logic.aim_degrees
	var phase = logic.phase
	run.prepare_kick_stats()
	logic.stats = run.stats
	logic.wind_speed = run.wind_speed
	logic.wind_direction = run.wind_direction
	logic.howling_wind = run.has_curse(Loadout.HOWLING)
	logic.heavy_ball = run.has_curse(Loadout.HEAVY)
	logic.shaky = run.has_curse(Loadout.SHAKY)
	logic.angle_scale = run.stats.angle_scale
	logic.practice_swing = run.practicing
	logic.aim_degrees = aim
	logic.phase = phase
	_copy_weather_onto_kick()
	logic.post_half_gap = run.post_half_gap()
	logic.post_center = float(run.post_shift_yards())
	consider_too_weak()
	refresh_view()


func apply_live_vitamins() -> void:
	var aim := logic.aim_degrees
	var phase = logic.phase
	run.prepare_kick_stats()
	logic.stats = run.stats
	logic.wind_speed = run.wind_speed
	logic.wind_direction = run.wind_direction
	_copy_weather_onto_kick()
	logic.aim_degrees = aim
	logic.phase = phase
	logic.post_half_gap = run.post_half_gap()
	logic.post_center = float(run.post_shift_yards())
	consider_too_weak()
	refresh_view()


func _copy_weather_onto_kick() -> void:
	var flags: Dictionary = run.weather_flags_now()
	logic.rain_faster = bool(flags["rain_faster"])
	logic.rain_scale = float(flags["rain_scale"])
	logic.snow_range = bool(flags["snow_range"])
	logic.snow_penalty = float(flags["snow_penalty"])
	logic.mud_power = bool(flags["mud_power"])
	logic.mud_span = float(flags["mud_span"])
	logic.thin_air_weather = run.weather == RunLogic.THIN_AIR


func _apply_conditions() -> void:
	run.prepare_kick_stats()
	logic.stats = run.stats
	_copy_weather_onto_kick()
	logic.post_half_gap = run.post_half_gap()
	logic.post_center = float(run.post_shift_yards())
	logic.hold_result = run.posts_move() and not run.practicing
	logic.heavy_ball = run.has_curse(Loadout.HEAVY)
	logic.howling_wind = run.has_curse(Loadout.HOWLING)
	logic.shaky = run.has_curse(Loadout.SHAKY)
	logic.angle_scale = run.stats.angle_scale
	logic.practice_swing = run.practicing


func set_wind(speed: float, direction: float) -> void:
	run.set_wind(speed, direction)
	logic.wind_speed = run.wind_speed
	logic.wind_direction = run.wind_direction
	_sync_beds()


func play_locked_kick(power_value: float) -> void:
	logic.press_space()
	if logic.windup_left > 0.0:
		logic.advance(logic.windup_left)
	if power_value >= KickConstants.METER_MAX - 0.001:
		logic.take_power_press(logic.seconds_to_power(power_value))
	else:
		logic.advance(logic.seconds_to_power(power_value))
		if logic.phase == KickLogic.Phase.POWER:
			logic.press_space()
	if logic.phase == KickLogic.Phase.ACCURACY:
		var wait := logic.seconds_until_error(0.0)
		if wait > 0.0:
			logic.advance(wait)
		if logic.phase == KickLogic.Phase.ACCURACY:
			logic.press_space()
	if logic.phase == KickLogic.Phase.FLIGHT:
		logic.advance(logic.flight_duration)


func script_good_kick() -> void:
	run.resolve_kick("GOOD", 0.0, false)
	_cash_time = 0.0


func offer_lift(index: int) -> float:
	var t := clampf(offer_hover_age / 0.08, 0.0, 1.0)
	if index == offer_hover:
		return -8.0 * t
	if index == offer_hover_from and offer_hover_from >= 0:
		return -8.0 * (1.0 - t)
	return 0.0


func set_offer_hover(index: int, snap: bool = false) -> void:
	if index == offer_hover and not snap:
		return
	if snap:
		offer_hover_from = -1
		offer_hover = index
		offer_hover_age = 0.08
		offer_primed = true
		return
	offer_hover_from = offer_hover
	offer_hover = index
	offer_hover_age = 0.0
	offer_primed = true


func clear_offer_hover() -> void:
	offer_hover = -1
	offer_hover_from = -1
	offer_hover_age = 0.08
	offer_primed = false


func refresh_view() -> void:
	_release_wind_gust()
	_place_world()
	if _hud != null:
		if selecting:
			_hud.layout_select_chrome()
		else:
			_hud.clear_tad_picker()
		_hud.queue_redraw()


func _process(delta: float) -> void:
	Sfx.tick(delta)
	if not _taking_pictures:
		if save_note != "":
			_note_time += delta
			var hold := 2.0
			if save_note == "FEEDBACK FORM NOT READY YET":
				hold = 2.5
			elif save_note == "INFO COPIED. PASTE IT IN THE FORM" or save_note == "INFO COPIED. FEEDBACK FORM NOT READY YET":
				hold = 3.0
			if _note_time >= hold:
				save_note = ""
				_note_time = 0.0
		if run.trophy_name != "":
			_trophy_time += delta
			if _trophy_time >= 2.0:
				run.trophy_name = ""
				_trophy_time = 0.0
		elif _trophy_time != 0.0:
			_trophy_time = 0.0
		if run.cash_popup != "":
			_cash_time += delta
			if _cash_time >= 1.6:
				run.cash_popup = ""
				_cash_time = 0.0
		if run.vitamin_note != "":
			_vitamin_time += delta
			if _vitamin_time >= 1.6:
				run.vitamin_note = ""
				_vitamin_time = 0.0
		if run.unlock_toast != _unlock_seen:
			_unlock_seen = run.unlock_toast
			_unlock_time = 0.0
		if run.unlock_toast != "" and not paused and not run.awaiting_shop:
			_unlock_time += delta
			if _unlock_time >= 4.0:
				run.unlock_toast = ""
				_unlock_seen = ""
				_unlock_time = 0.0
	if not help_open:
		tick_tad_card(delta)
	if run == null or (not run.awaiting_offer and not run.awaiting_rung):
		if offer_primed:
			clear_offer_hover()
	elif offer_hover_age < 0.08:
		offer_hover_age = minf(offer_hover_age + delta, 0.08)
		if _hud != null:
			_hud.queue_redraw()
	if not help_open and logic.phase == KickLogic.Phase.AIMING and not run.practicing and not selecting:
		_special_banner += delta
		_maybe_fire_sound()
	if OS.is_debug_build() and OS.get_environment("FX1_FRAMES") == "1" and _frame_watch > 0.0:
		_frame_peak = maxf(_frame_peak, delta)
		_frame_watch -= delta
		if _frame_watch <= 0.0:
			print("FX1 kick frame peak_ms ", snappedf(_frame_peak * 1000.0, 0.1), " weather ", run.weather)
	if _taking_pictures:
		return
	front.tick(delta)
	if selecting:
		tick_select_flip(delta)
	if front.screen == FrontEnd.Screen.TITLE or front.screen == FrontEnd.Screen.MAIN or front.screen == FrontEnd.Screen.OPTIONS or front.screen == FrontEnd.Screen.RECORDS or selecting:
		refresh_view()
		return
	if paused:
		refresh_view()
		return
	tick_sky(delta)
	_tick_end_screen(delta)
	if logic.phase == KickLogic.Phase.RESULT:
		result_age += delta
	else:
		result_age = 0.0
	var kick_delta := delta
	if cam_skipped and logic.phase == KickLogic.Phase.FLIGHT:
		kick_delta = delta * KickConstants.CAM_SKIP_SPEED
	Beds.duck_time_scale = KickConstants.CAM_SKIP_SPEED if cam_skipped and logic.phase == KickLogic.Phase.FLIGHT else 1.0
	if too_weak_age >= 0.0:
		too_weak_age += delta
		if too_weak_age >= RunLogic.TOO_WEAK_BEAT and not _too_weak_sounded:
			_too_weak_sounded = true
			Sfx.play_pool("shank")
		if too_weak_age >= RunLogic.TOO_WEAK_BEAT + RunLogic.TOO_WEAK_HOLD:
			_finish_too_weak()
			return
		refresh_view()
		return
	if logic.phase != KickLogic.Phase.AIMING:
		meter_time += delta
	_sway_time += delta
	_ribbon_time += delta
	logic.sway(_sway_time)
	_place_ribbons()
	if lights_show():
		glare_time += delta
	_pulse_floodlights()
	_tick_ring(delta)
	_step_kick_pose(delta)
	if _pose == "run":
		Sfx.approach()
	var phase_before := logic.phase
	var forward_before := logic.ball_forward_yards
	if logic.bank_shot and logic.phase == KickLogic.Phase.RESULT and _bank_time < 0.3:
		_bank_time += kick_delta
	if run.phase == RunLogic.Phase.PLAYING and logic.phase != KickLogic.Phase.RESULT:
		var direction := 0.0
		if Settings.held("aim_left"):
			direction -= 1.0
		if Settings.held("aim_right"):
			direction += 1.0
		if direction != 0.0:
			logic.aim(direction, delta)
		tick_kick_clock(delta)
		var forward_at := logic.ball_forward_yards
		if _power_press_queued and logic.phase == KickLogic.Phase.POWER and logic.windup_left <= 0.0000001:
			_power_press_queued = false
			logic.take_power_press(delta)
			tick_draw_bridge(forward_at, logic.ball_forward_yards, delta)
		else:
			_power_press_queued = false
			logic.advance(kick_delta)
			tick_draw_bridge(forward_at, logic.ball_forward_yards, kick_delta)
			tick_moving_posts(forward_at, logic.ball_forward_yards, kick_delta)
		_sync_kick_audio(phase_before, forward_before)
		var was_meter := phase_before == KickLogic.Phase.AIMING or phase_before == KickLogic.Phase.POWER or phase_before == KickLogic.Phase.ACCURACY
		if was_meter and logic.phase == KickLogic.Phase.FLIGHT:
			_on_kick_launched()
		if phase_before != KickLogic.Phase.RESULT and logic.phase == KickLogic.Phase.RESULT:
			_on_kick_result()
			_step_kick_pose(0.0)
		settle_kick()
		if logic.phase == KickLogic.Phase.POWER or logic.phase == KickLogic.Phase.ACCURACY:
			_approach_time += delta
	tick_trail(kick_delta)
	refresh_view()


func _notification(what: int) -> void:
	if what != NOTIFICATION_WM_CLOSE_REQUEST:
		return
	if _active_run() and not _taking_pictures:
		_write_quit_slot()
	get_tree().quit()


func _unhandled_input(event: InputEvent) -> void:
	if _taking_pictures:
		return
	if loading_active():
		get_viewport().set_input_as_handled()
		return
	if _fullscreen_hotkey(event):
		return
	if paused:
		_pause_input(event)
		return
	if _records_visible() and event is InputEventMouseButton:
		var page_click := event as InputEventMouseButton
		if page_click.pressed and page_click.button_index == MOUSE_BUTTON_LEFT and _hud != null:
			var page_turn := int(_hud.records_arrow_at(page_click.position))
			if page_turn != 0:
				step_records_page(page_turn)
				return
	if _active_run() and _is_back(event):
		_open_pause()
		return
	if _cam_skippable():
		var skip_cam := _is_confirm(event)
		if event is InputEventMouseButton:
			var cam_click := event as InputEventMouseButton
			skip_cam = cam_click.pressed and cam_click.button_index == MOUSE_BUTTON_LEFT
		if skip_cam:
			_skip_ball_cam()
			return
	if too_weak_age >= 0.0:
		var skip := _is_confirm(event)
		if event is InputEventMouseButton:
			var click := event as InputEventMouseButton
			skip = click.pressed and click.button_index == MOUSE_BUTTON_LEFT
		if skip:
			_finish_too_weak()
		return
	if _front_input(event):
		return
	if selecting:
		_select_input(event)
		return
	if _end_input(event):
		return
	if event is InputEventMouseMotion and (run.awaiting_offer or run.awaiting_rung):
		var motion := event as InputEventMouseMotion
		var hovered: int = _hud.card_index_at(motion.position)
		if run.awaiting_rung:
			var rung_names: Array = ["safe", "long", "bomb"]
			if hovered >= 0 and hovered < rung_names.size() and not run.rung_blocked(str(rung_names[hovered]), logic):
				run.rung_highlight = hovered
				set_offer_hover(hovered)
			return
		set_offer_hover(hovered)
		return
	if event is InputEventMouseButton:
		var mouse := event as InputEventMouseButton
		if mouse.pressed and mouse.button_index == MOUSE_BUTTON_LEFT:
			if run.awaiting_shop:
				_shop_click(mouse.position)
			elif run.awaiting_rung:
				_pick_rung(_hud.card_index_at(mouse.position))
			elif run.awaiting_offer:
				_choose_card(_hud.card_index_at(mouse.position))
		return
	if not event is InputEventKey:
		return
	var key := event as InputEventKey
	if not key.pressed or key.echo:
		return
	if Settings.pressed_event(event, "back") and showing_records:
		showing_records = false
		refresh_view()
		return
	if showing_records and _turn_records_page(event):
		return
	# R still returns to character select. It is not the offer-reroll action.
	if key.keycode == KEY_R and run.accepts_restart() and not run.awaiting_offer and not run.awaiting_mulligan and not showing_records:
		_cue("select")
		open_select()
		return
	if key.keycode == KEY_M and run.awaiting_mulligan:
		retake_with_mulligan()
		return
	if run.curse_prompt:
		if Settings.pressed_event(event, "back"):
			run.cancel_curse_prompt()
			_cue("curse")
			refresh_view()
		elif Settings.pressed_event(event, "choose_1"):
			if run.pick_curse_removal(0):
				_cue("curse")
				apply_live_vitamins()
		elif Settings.pressed_event(event, "choose_2"):
			if run.pick_curse_removal(1):
				_cue("curse")
				apply_live_vitamins()
		return
	if run.awaiting_shop:
		_shop_input(event)
		return
	if run.awaiting_rung and Settings.pressed_event(event, "choose_1"):
		_pick_rung(0)
		return
	if run.awaiting_rung and Settings.pressed_event(event, "choose_2"):
		_pick_rung(1)
		return
	if run.awaiting_rung and Settings.pressed_event(event, "choose_3"):
		_pick_rung(2)
		return
	if run.awaiting_rung and Settings.pressed_event(event, "skip"):
		_pick_rung(0)
		return
	if run.awaiting_rung and logic.phase == KickLogic.Phase.AIMING and Settings.pressed_event(event, "confirm"):
		_pick_rung(run.rung_highlight)
		return
	if run.awaiting_rung and Settings.pressed_event(event, "offer_reroll"):
		return
	if run.awaiting_offer and Settings.pressed_event(event, "choose_1"):
		_choose_card(0)
		return
	if run.awaiting_offer and Settings.pressed_event(event, "choose_2"):
		_choose_card(1)
		return
	if run.awaiting_offer and Settings.pressed_event(event, "choose_3"):
		_choose_card(2)
		return
	if run.awaiting_offer and Settings.pressed_event(event, "skip"):
		if run.skip_offer():
			_cue("offer")
			if run.open_bomb_offer():
				_remember_run()
				refresh_view()
				return
			_after_cards()
		return
	if run.awaiting_offer and Settings.pressed_event(event, "offer_reroll"):
		if run.reroll_offer():
			_cue("offer")
		refresh_view()
		return
	if _debug_keys_on() and key.shift_pressed and run.phase == RunLogic.Phase.PLAYING and not run.awaiting_offer and not run.awaiting_mulligan:
		var forced := _shift_weather(key.keycode)
		if forced != "":
			force_weather(forced)
			return
	if _debug_keys_on() and not key.shift_pressed and run.phase == RunLogic.Phase.PLAYING and not run.awaiting_offer and not run.awaiting_mulligan and not run.awaiting_shop:
		var boss := _boss_force_key(key.keycode)
		if boss != "":
			force_weather(boss)
			return
	if _debug_keys_on() and key.keycode == KEY_Y and run.phase == RunLogic.Phase.PLAYING and not run.awaiting_offer and not run.awaiting_mulligan and logic.phase == KickLogic.Phase.AIMING and not run.practicing:
		debug_too_weak(key.shift_pressed)
		return
	if _debug_keys_on() and key.keycode == KEY_V and run.phase == RunLogic.Phase.PLAYING and not run.awaiting_offer and not run.awaiting_mulligan and logic.phase == KickLogic.Phase.AIMING and not run.practicing:
		var note := run.debug_pk2(key.shift_pressed)
		if note != "":
			run.vitamin_note = note
			_vitamin_time = 0.0
		_sync_debug_loadout()
		return
	if _debug_keys_on() and key.keycode == KEY_B and run.phase == RunLogic.Phase.PLAYING and not run.awaiting_offer and not run.awaiting_mulligan and logic.phase == KickLogic.Phase.AIMING and not run.practicing:
		if run.arm_debug_ring():
			refresh_view()
		return
	if _debug_keys_on() and key.keycode == KEY_H and run.phase == RunLogic.Phase.PLAYING and not run.awaiting_offer and not run.awaiting_mulligan:
		cycle_spot()
		return
	if _debug_keys_on() and key.keycode == KEY_J and run.phase == RunLogic.Phase.PLAYING and not run.awaiting_offer and not run.awaiting_mulligan and logic.phase == KickLogic.Phase.AIMING:
		cycle_debug_distance()
		return
	if _debug_keys_on() and key.keycode == KEY_K and run.phase == RunLogic.Phase.PLAYING and not run.awaiting_offer and not run.awaiting_mulligan:
		run.cycle_range_fixture()
		_sync_debug_loadout()
		return
	if _debug_keys_on() and key.keycode == KEY_L and run.phase == RunLogic.Phase.PLAYING and not run.awaiting_offer and not run.awaiting_mulligan:
		if key.shift_pressed:
			run.bump_style_fixture()
		else:
			run.cycle_style_fixture()
		_sync_debug_loadout()
		return
	if _debug_keys_on() and key.keycode == KEY_W and run.phase == RunLogic.Phase.PLAYING and not run.awaiting_offer and not run.awaiting_mulligan:
		run.apply_debug_wind()
		logic.wind_speed = run.wind_speed
		logic.wind_direction = run.wind_direction
		consider_too_weak()
		refresh_view()
		return
	if Settings.pressed_event(event, "practice") and logic.phase == KickLogic.Phase.AIMING and not run.awaiting_offer and not run.awaiting_mulligan and not run.awaiting_rung:
		if run.start_practice():
			_apply_conditions()
			refresh_view()
		return
	if logic.phase == KickLogic.Phase.AIMING and not run.practicing and not run.awaiting_offer and not run.awaiting_mulligan:
		if Settings.pressed_event(event, "belt_z") and run.use_belt(0):
			_vitamin_time = 0.0
			_cue("belt")
			apply_live_vitamins()
			return
		if Settings.pressed_event(event, "belt_x") and run.use_belt(1):
			_vitamin_time = 0.0
			_cue("belt")
			apply_live_vitamins()
			return
		if _debug_keys_on() and key.keycode == KEY_C:
			run.add_debug_cash()
			_cash_time = 0.0
			consider_too_weak()
			refresh_view()
			return
	if not Settings.pressed_event(event, "confirm"):
		return
	_confirm_kick()


func _confirm_kick() -> void:
	if too_weak_age >= 0.0:
		return
	if run.awaiting_mulligan:
		run.accept_pending_miss()
		_cue("mulligan")
		_finish_resolved_kick()
		refresh_view()
		return
	if run.awaiting_offer:
		return
	if run.awaiting_rung and logic.phase == KickLogic.Phase.AIMING:
		if run.pick_rung(run.rung_highlight, logic):
			logic.kick_distance = run.distance_yards()
			logic.sync_tee()
			consider_too_weak()
		if run.awaiting_rung or too_weak_age >= 0.0:
			return
	if run.phase != RunLogic.Phase.PLAYING:
		return
	if logic.phase == KickLogic.Phase.RESULT:
		settle_kick()
		refresh_view()
		return
	if logic.phase == KickLogic.Phase.POWER and logic.windup_left <= 0.0000001:
		# Resolved in _process with this frame's delta, so a press on the
		# step that reaches MAX locks P=100 instead of shanking.
		_power_press_queued = true
		refresh_view()
		return
	# Input runs before _process. A Space #3 lock (and a practice swing) is
	# already FLIGHT by the time the frame samples the phase, so the contact
	# and airborne cues have to be read from the phase before the press.
	var phase_before := logic.phase
	var forward_before := logic.ball_forward_yards
	if phase_before == KickLogic.Phase.AIMING:
		if _twist_armed and run.clock_seconds() > 0.0 and not _clock_done:
			_log_clock("kicked")
		_clock_done = true
		dismiss_tad_card()
	logic.press_space()
	_sync_kick_audio(phase_before, forward_before)
	# Space #3 is already flight before _process samples the phase, so the
	# advance watcher never sees the change and the ball cam never arms.
	var was_meter := phase_before == KickLogic.Phase.AIMING or phase_before == KickLogic.Phase.POWER or phase_before == KickLogic.Phase.ACCURACY
	if was_meter and logic.phase == KickLogic.Phase.FLIGHT:
		_on_kick_launched()
	if logic.insured:
		run.consume_insurance()
	refresh_view()


func _debug_keys_on() -> bool:
	return OS.is_debug_build()


func _boss_force_key(code: Key) -> String:
	if code == KEY_N:
		return RunLogic.CLOCK
	if code == KEY_G:
		return RunLogic.MOVING
	return ""


func _twist_blocked() -> bool:
	if paused or selecting or showing_records:
		return true
	if run.awaiting_offer or run.awaiting_shop or run.awaiting_mulligan or run.awaiting_rung or run.curse_prompt:
		return true
	if front.screen != FrontEnd.Screen.PLAY:
		return true
	if run.phase != RunLogic.Phase.PLAYING:
		return true
	return false


func _arm_boss_twist() -> void:
	_twist_time = 0.0
	_clock_done = false
	_clock_opened = false
	_clock_logged = false
	clock_sounds = []
	_posts_judged = false
	_bridge_time = 0.0
	_bridge_judged = false
	_bridge_hold = -1.0
	Sfx.bridge_stop()
	_clock_ready = CLOCK_READY_DELAY_S
	_clock_held = false
	var clock := run.clock_seconds() > 0.0 and not run.practicing
	# Practice used to hold the posts still. TAD 10 keeps the sine through that swing.
	var moving := run.posts_move() and (not run.practicing or run.tad_active(5))
	_twist_armed = (clock or moving) and logic.phase == KickLogic.Phase.AIMING
	_apply_post_slide()


func clock_digit() -> int:
	if too_weak_age >= 0.0:
		return 0
	var seconds := run.clock_seconds()
	if seconds <= 0.0 or run.practicing or not _twist_armed or _clock_done:
		return 0
	if logic.phase != KickLogic.Phase.AIMING:
		return 0
	var left := seconds - _twist_time
	if left <= 0.001:
		return 0
	return ceili(left)


func tad_card_alpha() -> float:
	if tad_card_done or tad_card_age < 0.0:
		return 0.0
	if tad_card_fade < 0.0:
		return 1.0
	return clampf(1.0 - tad_card_fade / 0.3, 0.0, 1.0)


func _tad_card_context() -> bool:
	if tad_card_done:
		return false
	if not run.tad_active(1):
		return false
	if run.kick_number != 1 or not run.is_first_ball:
		return false
	if run.practicing or run.run_mode == "endless":
		return false
	if run.awaiting_offer or run.awaiting_rung or run.awaiting_shop or run.awaiting_mulligan:
		return false
	if logic.phase != KickLogic.Phase.AIMING:
		return false
	if selecting or showing_records or paused:
		return false
	return true


func _arm_tad_card() -> void:
	if tad_card_done or tad_card_age >= 0.0 or tad_card_fade >= 0.0:
		return
	if _tad_card_context():
		tad_card_age = 0.0


func tick_tad_card(delta: float) -> void:
	if tad_card_fade >= 0.0:
		tad_card_fade += delta
		if tad_card_fade >= 0.3:
			tad_card_done = true
			tad_card_age = -1.0
			tad_card_fade = -1.0
		return
	if not _tad_card_context():
		return
	if tad_card_age < 0.0:
		tad_card_age = 0.0
	else:
		tad_card_age += delta
	if tad_card_age >= 4.0:
		tad_card_fade = 0.0


func dismiss_tad_card() -> void:
	if tad_card_age >= 0.0 and tad_card_fade < 0.0:
		tad_card_fade = 0.0


func _clock_banner_hold() -> bool:
	if not special_banner_on():
		return false
	return SpecialKicks.banner_lines(run.special_for_kick()).size() >= 2


func tick_kick_clock(delta: float) -> void:
	# TOO WEAK holds whichever clock is up, Kick Clock or No Huddle.
	_clock_holding_beat = false
	if too_weak_age >= 0.0:
		return
	if run.practicing or not _twist_armed or _clock_done:
		return
	var seconds := run.clock_seconds()
	if seconds <= 0.0 or logic.phase != KickLogic.Phase.AIMING:
		return
	# A choice screen freezes the ready beat. Closing one starts it over,
	# so time spent choosing does not eat the 0.75 s.
	if _twist_blocked():
		_clock_held = true
		return
	if _clock_held:
		_clock_ready = CLOCK_READY_DELAY_S
		_clock_held = false
	# The banner and the ready beat run together. The clock starts when the
	# later one ends, so a 1.6 s banner is not followed by another 0.75 s.
	if _clock_banner_hold():
		_clock_ready = maxf(0.0, _clock_ready - delta)
		_clock_holding_beat = true
		return
	if _clock_ready > 0.0:
		_clock_ready -= delta
		if _clock_ready > 0.0:
			_clock_holding_beat = true
			return
		delta = -_clock_ready
		_clock_ready = 0.0
		if delta <= 0.0000001:
			_clock_holding_beat = true
			return
	var prev := seconds - _twist_time
	if delta + 0.0000001 >= prev:
		_twist_time = seconds
		_emit_clock("buzzer")
		_log_clock("timeout")
		_clock_done = true
		_confirm_kick()
		return
	_twist_time += delta
	var now := seconds - _twist_time
	var mark := _latest_clock_mark(prev, now)
	if mark != "":
		_emit_clock(mark)


func _clock_crossed(prev: float, now: float, mark: float) -> bool:
	return prev > mark + 0.0001 and now <= mark + 0.0001


func _latest_clock_mark(prev: float, now: float) -> String:
	var best_left := 999.0
	var best := ""
	if not _clock_opened:
		_clock_opened = true
		var start_digit := int(ceili(prev))
		if start_digit >= 1 and start_digit <= 5:
			best_left = prev
			best = "count%d" % start_digit
	var whole := mini(4, int(floor(prev - 0.0001)))
	while whole >= 1:
		if _clock_crossed(prev, now, float(whole)):
			if float(whole) < best_left:
				best_left = float(whole)
				best = "count%d" % whole
		whole -= 1
	return best


func _emit_clock(kind: String) -> void:
	clock_sounds.append(kind)
	var pool := ""
	if kind == "buzzer":
		pool = "clock_buzzer"
	elif kind.begins_with("count") and kind.length() == 6:
		pool = "clock_count_%s" % kind.substr(5)
	if pool != "":
		Sfx.play_pool(pool)


func _log_clock(ending: String) -> void:
	if not OS.is_debug_build() or _clock_logged:
		return
	_clock_logged = true
	var left := run.clock_seconds() - _twist_time
	print("KICK CLOCK end=%s left=%.2f sounds=%s" % [ending, left, ",".join(clock_sounds)])


func tunnel_vision_on() -> bool:
	if run == null or run.weather != RunLogic.TUNNEL_VISION:
		return false
	if run.practicing or logic.practice_swing:
		return false
	if run.awaiting_offer or run.awaiting_shop or run.awaiting_rung:
		return false
	if run.phase != RunLogic.Phase.PLAYING:
		return false
	if front != null and front.screen != FrontEnd.Screen.PLAY:
		return false
	return true


func tunnel_screen_size() -> Vector2:
	return Vector2(KickConstants.WINDOW_WIDTH, KickConstants.WINDOW_HEIGHT)


func _project_screen(point: Vector3) -> Variant:
	if _camera == null or _camera.is_position_behind(point):
		return null
	return _camera.unproject_position(point)


func _ribbon_attachment(body: MeshInstance3D) -> Vector3:
	var mesh := body.mesh as BoxMesh
	var half_y := 0.5
	if mesh != null:
		half_y = mesh.size.y * 0.5
	return body.global_transform * Vector3(0.0, -half_y, 0.0)


func _box_corners(body: MeshInstance3D, top_only: bool) -> Array[Vector3]:
	var found: Array[Vector3] = []
	if body == null:
		return found
	var mesh := body.mesh as BoxMesh
	var half := Vector3(0.08, 0.08, 0.08)
	if mesh != null:
		half = mesh.size * 0.5
	var y_values: Array[float] = []
	y_values.append(half.y)
	if not top_only:
		y_values.append(-half.y)
	for y in y_values:
		for x in [-half.x, half.x]:
			for z in [-half.z, half.z]:
				found.append(body.global_transform * Vector3(x, y, z))
	return found


func tunnel_fade_center() -> Vector2:
	var fallback := tunnel_screen_size() * 0.5
	if _ribbon_l == null or _ribbon_r == null:
		return fallback
	var mid := (_ribbon_attachment(_ribbon_l) + _ribbon_attachment(_ribbon_r)) * 0.5
	var projected: Variant = _project_screen(mid)
	if projected == null:
		return fallback
	return projected


func tunnel_guard_points() -> Array[Vector3]:
	var points: Array[Vector3] = []
	points.append_array(_box_corners(_ribbon_l, false))
	points.append_array(_box_corners(_ribbon_r, false))
	points.append_array(_box_corners(_post_l, true))
	points.append_array(_box_corners(_post_r, true))
	points.append_array(_box_corners(_crossbar, false))
	return points


func tunnel_clear_radius() -> float:
	var center := tunnel_fade_center()
	var farthest := 0.0
	for point in tunnel_guard_points():
		var projected: Variant = _project_screen(point)
		if projected == null:
			continue
		farthest = maxf(farthest, center.distance_to(projected))
	return farthest + TUNNEL_CLEAR_MARGIN_PX


func tunnel_farthest_corner() -> Vector2:
	var center := tunnel_fade_center()
	var size := tunnel_screen_size()
	var corners: Array[Vector2] = [Vector2(0, 0), Vector2(size.x, 0), Vector2(0, size.y), Vector2(size.x, size.y)]
	var best: Vector2 = corners[0]
	var best_d := -1.0
	for corner in corners:
		var dist := center.distance_to(corner)
		if dist > best_d:
			best_d = dist
			best = corner
	return best


func tunnel_fade_alpha(at: Vector2) -> float:
	if not tunnel_vision_on():
		return 0.0
	var center := tunnel_fade_center()
	var clear_r := tunnel_clear_radius()
	var dist := center.distance_to(at)
	if dist <= clear_r:
		return 0.0
	var far := center.distance_to(tunnel_farthest_corner())
	var span := maxf(far - clear_r, 0.001)
	return TUNNEL_EDGE_ALPHA * clampf((dist - clear_r) / span, 0.0, 1.0)


func _draw_bridge_on() -> bool:
	return run.weather == RunLogic.DRAW_BRIDGE and not run.practicing and not logic.practice_swing


func tick_draw_bridge(before: float, after: float, delta: float) -> void:
	if not _draw_bridge_on():
		Sfx.bridge_stop()
		if _bridge != null:
			_bridge.visible = false
		return
	if _twist_blocked() or _shot_cam_hold:
		Sfx.bridge_stop()
		_pose_bridge()
		return
	var phase := logic.phase
	if phase == KickLogic.Phase.FLIGHT or phase == KickLogic.Phase.RESULT:
		_note_wall(before, after, delta)
	if phase == KickLogic.Phase.RESULT:
		Sfx.bridge_stop()
		if _bridge_hold >= 0.0:
			_bridge_time = _bridge_hold
		_pose_bridge()
		return
	if phase == KickLogic.Phase.AIMING or phase == KickLogic.Phase.POWER or phase == KickLogic.Phase.ACCURACY or phase == KickLogic.Phase.FLIGHT:
		var was := _bridge_time
		_bridge_time += delta
		if RunLogic.draw_bridge_starts_moving(was, _bridge_time):
			Sfx.bridge_slide()
	_pose_bridge()


func _note_wall(before: float, after: float, delta: float) -> void:
	if _bridge_judged or logic.practice_swing:
		return
	var plane := logic.wall_plane_forward()
	if logic.kick_distance <= 0.0 or before >= plane or after < plane:
		return
	var frac := 0.0
	if after > before:
		frac = clampf((plane - before) / (after - before), 0.0, 1.0)
	var at := _bridge_time + delta * frac
	_bridge_judged = true
	_bridge_hold = at
	var slide := 0.0
	if run.posts_move() and not (run.practicing and not run.tad_active(5)):
		slide = RunLogic.post_slide(_twist_time + delta * frac)
	if logic.hits_draw_bridge(at, slide):
		if logic.apply_wall_hit():
			run.refund_insurance()


func _pose_bridge() -> void:
	if _bridge == null:
		return
	if not _draw_bridge_on():
		_bridge.visible = false
		return
	var top := RunLogic.draw_bridge_top(_bridge_time)
	if top <= 0.001:
		_bridge.visible = false
		return
	var half := logic.post_half_gap
	if half <= 0.0:
		half = run.post_half_gap()
	var mesh := _bridge.mesh as BoxMesh
	var height := RunLogic.DRAW_BRIDGE_HEIGHT
	var width := 2.0 * (half + KickConstants.DOINK_BAND_YARDS)
	mesh.size = Vector3(width, height, RunLogic.DRAW_BRIDGE_DEPTH)
	var center := 0.0
	if _post_l != null and _post_r != null:
		center = (_post_l.position.x + _post_r.position.x) * 0.5
	# The painting stays 16 yards tall. Its top sits on draw_bridge_top, so the rest sinks under the field.
	_bridge.position = Vector3(center, top - height * 0.5, RunLogic.DRAW_BRIDGE_FRONT_YARDS)
	var paint := _bridge.material_override as ShaderMaterial
	if paint != null:
		paint.set_shader_parameter("wall_width", width)
		paint.set_shader_parameter("wall_height", height)
	_bridge.visible = true


func _bridge_material() -> ShaderMaterial:
	var shader := Shader.new()
	shader.code = "shader_type spatial;\nrender_mode unshaded, cull_back;\nuniform sampler2D wall_tex : source_color, filter_nearest, repeat_disable;\nuniform vec3 side_stone = vec3(0.443137, 0.427451, 0.400000);\nuniform float field_y = 0.03;\nuniform float wall_width = 6.46;\nuniform float wall_height = 16.0;\nvarying vec3 obj_normal;\nvarying vec3 local_pos;\nvarying float world_y;\nvoid vertex() {\n\tobj_normal = NORMAL;\n\tlocal_pos = VERTEX;\n\tworld_y = (MODEL_MATRIX * vec4(VERTEX, 1.0)).y;\n}\nvoid fragment() {\n\tif (world_y < field_y) {\n\t\tdiscard;\n\t}\n\tvec3 n = normalize(obj_normal);\n\tfloat u = local_pos.x / wall_width + 0.5;\n\tfloat v = 0.5 - local_pos.y / wall_height;\n\tif (abs(n.z) > 0.5) {\n\t\tvec4 tex = texture(wall_tex, vec2(u, v));\n\t\tif (tex.a < 0.5) {\n\t\t\tdiscard;\n\t\t}\n\t\tALBEDO = tex.rgb;\n\t} else {\n\t\tif (n.y > 0.5) {\n\t\t\tvec4 cap = texture(wall_tex, vec2(u, 0.0));\n\t\t\tif (cap.a < 0.5) {\n\t\t\t\tdiscard;\n\t\t\t}\n\t\t}\n\t\tALBEDO = side_stone;\n\t}\n}\n"
	var mat := ShaderMaterial.new()
	mat.shader = shader
	var tex := load(DRAW_BRIDGE_WALL) as Texture2D
	mat.set_shader_parameter("wall_tex", tex)
	mat.set_shader_parameter("side_stone", Vector3(DRAW_BRIDGE_SIDE.r, DRAW_BRIDGE_SIDE.g, DRAW_BRIDGE_SIDE.b))
	mat.set_shader_parameter("field_y", DRAW_BRIDGE_FIELD_Y)
	return mat


func tick_moving_posts(before: float, after: float, delta: float) -> void:
	if run.practicing and not run.tad_active(5):
		_apply_post_slide()
		return
	if _twist_blocked() or not run.posts_move() or not _twist_armed:
		return
	# The posts share _twist_time with the clock. While the ready beat is
	# holding that clock, leave the posts where they are so the digit stays put.
	if logic.phase == KickLogic.Phase.AIMING and run.clock_seconds() > 0.0 and (_clock_ready > 0.0 or _clock_holding_beat):
		return
	var live := logic.phase == KickLogic.Phase.AIMING or logic.phase == KickLogic.Phase.POWER or logic.phase == KickLogic.Phase.ACCURACY or logic.phase == KickLogic.Phase.FLIGHT or logic.phase == KickLogic.Phase.RESULT
	if not live:
		return
	# Sample before a result snaps the uprights home. The crossing can land
	# in the same frame that ends the flight.
	note_goal_line(before, after, delta)
	if logic.phase == KickLogic.Phase.RESULT:
		_twist_armed = false
		_apply_post_slide()
		return
	_twist_time += delta
	_apply_post_slide()


func note_goal_line(before: float, after: float, frame_delta: float) -> void:
	if _posts_judged or not run.posts_move() or run.practicing:
		return
	if logic.kick_distance <= 0.0 or before >= logic.kick_distance or after < logic.kick_distance:
		return
	var frac := 0.0
	if after > before:
		frac = clampf((logic.kick_distance - before) / (after - before), 0.0, 1.0)
	var saved := _twist_time
	_twist_time = saved + frame_delta * frac
	_place_posts(RunLogic.post_slide(_twist_time))
	score_posts_now()
	_posts_judged = true
	_twist_time = saved


func score_posts_now() -> void:
	if _post_l == null or _post_r == null:
		return
	var center := (_post_l.position.x + _post_r.position.x) * 0.5
	var half := absf(_post_r.position.x - _post_l.position.x) * 0.5
	logic.score_at_posts(center, half)


func _posts_sliding() -> bool:
	if not run.posts_move() or not _twist_armed:
		return false
	if run.practicing and not run.tad_active(5):
		return false
	return logic.phase == KickLogic.Phase.AIMING or logic.phase == KickLogic.Phase.POWER or logic.phase == KickLogic.Phase.ACCURACY or logic.phase == KickLogic.Phase.FLIGHT


func _apply_post_slide() -> void:
	var slide := RunLogic.post_slide(_twist_time) if _posts_sliding() else 0.0
	_place_posts(slide)


func _place_posts(slide: float) -> void:
	var at := slide + float(run.post_shift_yards())
	var half := run.post_width() * 0.5
	if _post_l != null:
		_post_l.position.x = -half + at
	if _post_r != null:
		_post_r.position.x = half + at
	if _crossbar != null:
		_crossbar.position.x = at
	if _goal_stem != null:
		_goal_stem.position.x = at


func end_screen_up() -> bool:
	if front == null or front.screen != FrontEnd.Screen.PLAY:
		return false
	if paused or selecting or showing_records:
		return false
	if run == null:
		return false
	if run.awaiting_offer or run.awaiting_mulligan or run.awaiting_rung:
		return false
	if too_weak_age >= 0.0:
		return false
	return run.phase == RunLogic.Phase.GAME_OVER or run.phase == RunLogic.Phase.WIN or run.phase == RunLogic.Phase.FAR


func end_input_ready() -> bool:
	return end_age >= KickConstants.END_INPUT_BLOCK_SEC


func _tick_end_screen(delta: float) -> void:
	if end_screen_up():
		if end_age < 0.0:
			end_age = 0.0
			end_choice = 0
		end_age += delta
	elif run.phase == RunLogic.Phase.PLAYING:
		end_age = -1.0


func _end_move(event: InputEvent) -> int:
	if Settings.pressed_event(event, "menu_left") or Settings.pressed_event(event, "menu_up") or Settings.pressed_event(event, "aim_left"):
		return 0
	if Settings.pressed_event(event, "menu_right") or Settings.pressed_event(event, "menu_down") or Settings.pressed_event(event, "aim_right"):
		return 1
	return -1


func _end_action(event: InputEvent) -> bool:
	if _end_move(event) >= 0 or _is_confirm(event) or _is_back(event):
		return true
	if not event is InputEventKey:
		return false
	var key := event as InputEventKey
	if not key.pressed or key.echo:
		return false
	return key.keycode == KEY_R or Settings.pressed_event(event, "trophy")


func _press_end_choice() -> void:
	if end_choice == 0:
		play_again()
	else:
		_cue("menu")
		_return_to_main_menu()


func _end_input(event: InputEvent) -> bool:
	if not end_screen_up():
		return false
	if event is InputEventMouseMotion:
		var motion := event as InputEventMouseMotion
		var hovered := -1
		if _hud != null:
			hovered = _hud.end_button_at(motion.position)
		if hovered >= 0 and hovered != end_choice:
			end_choice = hovered
			refresh_view()
		return true
	var click := false
	if event is InputEventMouseButton:
		var mouse := event as InputEventMouseButton
		click = mouse.pressed and mouse.button_index == MOUSE_BUTTON_LEFT
		if not click:
			return true
	if not end_input_ready():
		if click or _end_action(event):
			return true
		return false
	if click:
		var point := (event as InputEventMouseButton).position
		if _hud != null and not paused and _hud.feedback_hit(point):
			_open_feedback("END SCREEN")
			return true
		var at := -1
		if _hud != null:
			at = _hud.end_button_at(point)
		if at >= 0:
			end_choice = at
			_press_end_choice()
		return true
	if not event is InputEventKey:
		return false
	var move := _end_move(event)
	if move >= 0:
		end_choice = move
		refresh_view()
		return true
	if _is_confirm(event):
		_press_end_choice()
		return true
	if _is_back(event):
		_cue("menu")
		_return_to_main_menu()
		return true
	var key := event as InputEventKey
	if not key.pressed or key.echo:
		return false
	if key.keycode == KEY_R:
		_cue("select")
		open_select()
		return true
	if Settings.pressed_event(event, "trophy"):
		if run.phase == RunLogic.Phase.GAME_OVER or run.phase == RunLogic.Phase.WIN:
			showing_records = true
			records_page = 0
			if run.board_rank > 0 and _hud != null:
				records_page = _hud.high_score_page()
			front.records_return = FrontEnd.Screen.PLAY
			_cue("records")
			refresh_view()
		return true
	return false


func _active_run() -> bool:
	if paused or selecting or showing_records:
		return false
	if front.screen != FrontEnd.Screen.PLAY:
		return false
	return run.phase == RunLogic.Phase.PLAYING


func _is_back(event: InputEvent) -> bool:
	return event is InputEventKey and (event as InputEventKey).pressed and not (event as InputEventKey).echo and Settings.pressed_event(event, "back")


func _is_confirm(event: InputEvent) -> bool:
	if not event is InputEventKey:
		return false
	var key := event as InputEventKey
	if not key.pressed or key.echo:
		return false
	return Settings.pressed_event(event, "confirm") or key.keycode == KEY_ENTER or key.keycode == KEY_KP_ENTER


func _fullscreen_hotkey(event: InputEvent) -> bool:
	if not event is InputEventKey:
		return false
	var key := event as InputEventKey
	if not key.pressed or key.echo:
		return false
	if front != null and front.rebinding != "":
		return false
	var alt_enter := key.alt_pressed and (key.keycode == KEY_ENTER or key.keycode == KEY_KP_ENTER)
	if key.keycode != KEY_F11 and not alt_enter:
		return false
	Settings.toggle_fullscreen()
	get_viewport().set_input_as_handled()
	refresh_view()
	return true


func feedback_info_text(where: String) -> String:
	var lines: PackedStringArray = []
	lines.append("Overtime 2000 " + KickConstants.BUILD_LABEL)
	lines.append("System: " + OS.get_name() + " " + OS.get_version())
	var screen_mode := "FULLSCREEN" if Settings.fullscreen else "WINDOWED"
	var window_size := DisplayServer.window_get_size()
	lines.append("Screen: " + screen_mode + " " + str(window_size.x) + "x" + str(window_size.y))
	lines.append("Where: " + where)
	if where == "PAUSED" or where == "END SCREEN":
		var mode_name := str(run.run_mode).to_upper()
		var kicker_name := str(Kickers.get_def(run.kicker_id).get("name", run.kicker_id))
		lines.append("Mode: " + mode_name)
		lines.append("Kicker: " + kicker_name)
		lines.append("Kick: " + str(run.kick_number))
		lines.append("Distance: " + str(int(round(run.distance_yards()))))
		lines.append("Score: " + str(run.score))
	return "\n".join(lines)


func _open_feedback(where: String) -> void:
	_cue("menu")
	var info := feedback_info_text(where)
	if not Settings.headless_run():
		DisplayServer.clipboard_set(info)
	var url := KickConstants.FEEDBACK_FORM_URL
	var form_ready := url.begins_with("https://") or url.begins_with("http://")
	if form_ready and not Settings.headless_run():
		OS.shell_open(url)
	if form_ready:
		save_note = "INFO COPIED. PASTE IT IN THE FORM"
	else:
		save_note = "INFO COPIED. FEEDBACK FORM NOT READY YET"
	_note_time = 0.0
	refresh_view()


func _open_logs() -> void:
	_cue("menu")
	if Settings.headless_run():
		return
	var logs_path := ProjectSettings.globalize_path("user://logs")
	if not DirAccess.dir_exists_absolute(logs_path):
		logs_path = ProjectSettings.globalize_path("user://")
	OS.shell_open(logs_path)


func _quit_to_desktop() -> void:
	_cue("menu")
	if _active_run() and not _taking_pictures:
		_write_quit_slot()
	if hold_desktop_quit:
		return
	get_tree().quit()


func _open_pause() -> void:
	paused = true
	_cue("menu")
	Sfx.bridge_hold(true)
	pause_index = 0
	pause_settings = false
	refresh_view()


func _resume_pause() -> void:
	paused = false
	_cue("menu")
	Sfx.bridge_hold(false)
	help_open = false
	pause_settings = false
	refresh_view()


func _remember_run() -> void:
	if run.kicker_id == "" or run.phase != RunLogic.Phase.PLAYING:
		return
	_checkpoint = run.export_resume()
	if _taking_pictures:
		return
	SaveData.write_run_slot(run.run_mode, _checkpoint)


func _resume_payload() -> Dictionary:
	if run.awaiting_shop or run.awaiting_offer or run.kick_resolved:
		return run.export_resume()
	if logic.phase != KickLogic.Phase.AIMING and not _checkpoint.is_empty():
		return _checkpoint.duplicate(true)
	return run.export_resume()


func _write_quit_slot() -> void:
	if run.kicker_id == "" or (run.run_mode != "standard" and run.run_mode != "endless"):
		return
	SaveData.write_run_slot(run.run_mode, _resume_payload())


func _save_and_quit() -> void:
	help_open = false
	_cue("menu")
	_write_quit_slot()
	_return_to_main_menu()


func _continue_mode(mode: String) -> void:
	var data := SaveData.run_slot(mode)
	if str(data.get("kicker_id", "")) == "":
		return
	_load_then("continue", str(data.get("run_mode", mode)), _continue_now.bind(data))


func _continue_now(data: Dictionary) -> void:
	run.import_resume(data)
	Sfx.bridge_stop()
	paused = false
	selecting = false
	showing_records = false
	front.gate = ""
	front.came_from_gate = false
	front.screen = FrontEnd.Screen.PLAY
	front.run_mode = run.run_mode
	_preview_step = 0
	_tint_ball()
	load_current_kick()


func _add_loading_veil() -> void:
	var layer := CanvasLayer.new()
	layer.name = "LoadingLayer"
	layer.layer = LOADING_LAYER
	add_child(layer)
	_veil = LoadingVeil.new()
	layer.add_child(_veil)


func loading_active() -> bool:
	return _veil != null and _veil.blocking()


func loading_skips_wait() -> bool:
	return loading_instant or _taking_pictures or not is_inside_tree()


static func loading_status(kind: String, mode: String) -> String:
	if kind == "continue":
		return "RESUMING RUN..."
	if mode == "endless":
		return "ENTERING ENDLESS..."
	return "BUILDING STADIUM..."


func loading_tips() -> Array:
	return [
		"TIP  PRESS %s ON CHARACTER SELECT FOR THE TROPHY ROOM" % _loading_key("trophy"),
		"TIP  PRESS %s DURING A RUN TO PAUSE" % _loading_key("back"),
		"TIP  SKIP TAKES NOTHING. REROLLS BRING NEW OFFERS",
	]


func _loading_key(action_id: String) -> String:
	var upper := Settings.key_label(action_id).to_upper()
	var kept := ""
	for i in upper.length():
		var ch := upper.substr(i, 1)
		if BitmapFonts.ui_allows(ch):
			kept += ch
	return kept


func loading_tip(index: int) -> String:
	var tips := loading_tips()
	return str(tips[posmod(index, tips.size())])


func _load_then(kind: String, mode: String, work: Callable) -> void:
	if loading_active():
		return
	var status := loading_status(kind, mode)
	var shown_tip := loading_tip(_loading_count)
	_loading_count += 1
	loading_log.append(status)
	if _veil != null:
		_veil.open(status, shown_tip)
	if loading_skips_wait():
		work.call()
		loading_log.append(LOADING_READY_STATUS)
		if _veil != null:
			_veil.set_status(LOADING_READY_STATUS)
			_veil.close(true)
		_after_loading_card(kind)
		return
	var started := Time.get_ticks_msec()
	await get_tree().process_frame
	await get_tree().process_frame
	work.call()
	loading_log.append(LOADING_READY_STATUS)
	if _veil != null:
		_veil.set_status(LOADING_READY_STATUS)
	await get_tree().process_frame
	var hold_ms := int(LOADING_MIN_SEC * 1000.0)
	while Time.get_ticks_msec() - started < hold_ms:
		await get_tree().process_frame
	if _veil != null:
		_veil.close(false)
	_after_loading_card(kind)


func _after_loading_card(kind: String) -> void:
	if kind == "start":
		_maybe_first_run_help(true)


func _first_run_help_allowed() -> bool:
	if _taking_pictures:
		return false
	if first_run_help_live:
		return true
	if DisplayServer.get_name() == "headless" or OS.has_feature("headless"):
		return false
	return true


func _maybe_first_run_help(is_new_run: bool) -> void:
	if not is_new_run:
		return
	if Settings.help_seen:
		return
	if not _first_run_help_allowed():
		return
	_first_run_help_open = true
	_open_pause()
	_open_help()


func _leave_character_select() -> void:
	selecting = false
	if front.came_from_gate:
		front.came_from_gate = false
		front.screen = FrontEnd.Screen.MAIN
		front.gate = "choose"
		front.gate_index = 0
	else:
		front.back_select()
	_cue("select")
	refresh_view()


func _start_new_run() -> void:
	_cue("menu")
	front.gate = ""
	front.came_from_gate = true
	selecting = true
	highlight = Kickers.slot_for(Kickers.WALK_ON)
	showing_records = false
	front.screen = FrontEnd.Screen.SELECT
	refresh_view()


func _keep_saved_run() -> void:
	_cue("menu")
	front.gate = "choose"
	front.gate_index = 0
	refresh_view()


func _pause_input(event: InputEvent) -> void:
	if pause_settings:
		_pause_settings_input(event)
		return
	if help_open:
		_help_input(event)
		return
	if _is_back(event):
		_resume_pause()
		return
	if event is InputEventMouseButton:
		var mouse := event as InputEventMouseButton
		if mouse.pressed and mouse.button_index == MOUSE_BUTTON_LEFT:
			if _hud != null and _hud.feedback_hit(mouse.position):
				_open_feedback("PAUSED")
				return
			if _hud != null and _hud.logs_hit(mouse.position):
				_open_logs()
				return
			var hit: int = _hud.pause_hit(mouse.position)
			if hit >= 0:
				pause_index = hit
				_activate_pause()
		return
	if not event is InputEventKey:
		return
	var key := event as InputEventKey
	if not key.pressed or key.echo:
		return
	if Settings.pressed_event(event, "menu_up") or Settings.pressed_event(event, "menu_left"):
		pause_index = maxi(0, pause_index - 1)
	elif Settings.pressed_event(event, "menu_down") or Settings.pressed_event(event, "menu_right"):
		pause_index = mini(PAUSE_BUTTON_COUNT - 1, pause_index + 1)
	elif _is_confirm(event):
		_activate_pause()
	refresh_view()


func _activate_pause() -> void:
	if pause_index == 0:
		_resume_pause()
	elif pause_index == 1:
		_cue("menu")
		_open_help()
	elif pause_index == PAUSE_SETTINGS_INDEX:
		_open_pause_settings()
	else:
		_save_and_quit()


func _open_pause_settings() -> void:
	pause_settings = true
	help_open = false
	front.focus = 0
	front.rebinding = ""
	front.dragging = ""
	front.notice = ""
	_cue("options")
	refresh_view()


func _close_pause_settings() -> void:
	pause_settings = false
	help_open = false
	front.rebinding = ""
	front.dragging = ""
	pause_index = PAUSE_SETTINGS_INDEX
	_cue("options")
	refresh_view()


func _pause_settings_input(event: InputEvent) -> void:
	if help_open:
		_help_input(event)
		return
	if event is InputEventMouseMotion:
		_options_hover(event.position)
		if front.dragging != "":
			_drag_slider(event.position)
		refresh_view()
		return
	if event is InputEventMouseButton:
		var mouse := event as InputEventMouseButton
		if mouse.button_index != MOUSE_BUTTON_LEFT:
			return
		if mouse.pressed:
			var index := _options_index_at(mouse.position)
			if index >= 0 and front.focus_kind(index) == "back":
				_close_pause_settings()
				return
			_options_click(mouse.position)
		elif front.dragging != "":
			Settings.play_preview(front.dragging)
			front.dragging = ""
			_cue("options")
		refresh_view()
		return
	if not _is_key(event):
		return
	var key := event as InputEventKey
	if front.rebinding != "":
		_options_key(event, key)
		return
	if _is_back(event):
		_close_pause_settings()
		return
	if _is_confirm(event) and front.focus_kind(front.focus) == "back":
		_close_pause_settings()
		return
	_options_key(event, key)


func _open_help() -> void:
	help_open = true
	help_page = 0
	refresh_view()


func _close_help() -> void:
	if help_open:
		_cue("options")
	help_open = false
	if _first_run_help_open:
		_first_run_help_open = false
		Settings.help_seen = true
		Settings.save_file()
	if front.screen == FrontEnd.Screen.OPTIONS or pause_settings:
		front.focus = front.focus_index("help")
	else:
		pause_index = 1
	refresh_view()


func _turn_help_page(step: int) -> void:
	var next := clampi(help_page + step, 0, HowToPlay.page_count() - 1)
	if next != help_page:
		help_page = next
		_cue("options")


func _help_input(event: InputEvent) -> void:
	if _is_back(event):
		_close_help()
		return
	var last := HowToPlay.page_count() - 1
	if event is InputEventMouseButton:
		var mouse := event as InputEventMouseButton
		if mouse.pressed and mouse.button_index == MOUSE_BUTTON_LEFT:
			var hit: int = _hud.help_hit(mouse.position)
			if hit == 0:
				_turn_help_page(-1)
			elif hit == 1:
				_close_help()
				return
			elif hit == 2:
				_turn_help_page(1)
			refresh_view()
		return
	if not event is InputEventKey:
		return
	var key := event as InputEventKey
	if not key.pressed or key.echo:
		return
	if Settings.pressed_event(event, "menu_left") or Settings.pressed_event(event, "aim_left"):
		_turn_help_page(-1)
	elif Settings.pressed_event(event, "menu_right") or Settings.pressed_event(event, "aim_right"):
		_turn_help_page(1)
	elif _is_confirm(event):
		if help_page >= last:
			_close_help()
			return
		_turn_help_page(1)
	refresh_view()


func _gate_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mouse := event as InputEventMouseButton
		if mouse.pressed and mouse.button_index == MOUSE_BUTTON_LEFT:
			var hit: int = _hud.gate_hit(mouse.position, front.gate)
			if hit >= 0:
				front.gate_index = hit
				_activate_gate()
		return
	if not _is_key(event):
		return
	if _is_back(event):
		if front.gate == "confirm":
			_keep_saved_run()
		else:
			front.gate = ""
			_cue("menu")
			refresh_view()
		return
	if Settings.pressed_event(event, "menu_up") or Settings.pressed_event(event, "menu_left"):
		front.gate_index = 0
	elif Settings.pressed_event(event, "menu_down") or Settings.pressed_event(event, "menu_right"):
		front.gate_index = 1
	elif _is_confirm(event):
		_activate_gate()
		return
	refresh_view()


func _activate_gate() -> void:
	if front.gate == "choose":
		if front.gate_index == 0:
			if str(SaveData.run_slot(front.run_mode).get("kicker_id", "")) != "":
				_cue("menu")
			_continue_mode(front.run_mode)
		else:
			front.gate = "confirm"
			front.gate_index = 0
			_cue("menu")
			refresh_view()
		return
	if front.gate_index == 0:
		_start_new_run()
	else:
		_keep_saved_run()


func _is_key(event: InputEvent) -> bool:
	return event is InputEventKey and (event as InputEventKey).pressed and not (event as InputEventKey).echo


func _return_to_main_menu() -> void:
	Sfx.bridge_stop()
	selecting = false
	showing_records = false
	paused = false
	pause_settings = false
	end_age = -1.0
	front.screen = FrontEnd.Screen.MAIN
	front.menu_index = 0
	front.gate = ""
	front.came_from_gate = false
	front.lock_message = ""
	refresh_view()


func _front_input(event: InputEvent) -> bool:
	var mode := front.screen
	if mode == FrontEnd.Screen.OPTIONS and help_open:
		_help_input(event)
		return true
	if mode != FrontEnd.Screen.TITLE and mode != FrontEnd.Screen.MAIN and mode != FrontEnd.Screen.OPTIONS and mode != FrontEnd.Screen.RECORDS:
		return false
	if mode == FrontEnd.Screen.MAIN and front.gate != "":
		_gate_input(event)
		return true
	if event is InputEventMouseMotion and mode == FrontEnd.Screen.MAIN:
		var tile := MenuLayout.tile_at(event.position, _hud._menu_window())
		if tile >= 0:
			front.hover_menu(tile)
			refresh_view()
		return true
	if event is InputEventMouseMotion and mode == FrontEnd.Screen.OPTIONS:
		_options_hover(event.position)
		if front.dragging != "":
			_drag_slider(event.position)
		return true
	if event is InputEventMouseButton:
		var mouse := event as InputEventMouseButton
		if mouse.button_index != MOUSE_BUTTON_LEFT:
			return true
		if mode == FrontEnd.Screen.TITLE and mouse.pressed:
			front.confirm_title()
			_cue("menu")
			refresh_view()
		elif mode == FrontEnd.Screen.MAIN and mouse.pressed:
			if front.gate == "" and _hud != null:
				if _hud.quit_desktop_hit(mouse.position):
					_quit_to_desktop()
					return true
				if _hud.feedback_hit(mouse.position):
					_open_feedback("MAIN MENU")
					return true
				if _hud.logs_hit(mouse.position):
					_open_logs()
					return true
			var tile := MenuLayout.tile_at(mouse.position, _hud._menu_window())
			if tile == front.menu_index and tile >= 0:
				_apply_menu_choice(front.confirm_menu())
				_cue("menu")
			elif tile >= 0:
				front.hover_menu(tile)
			refresh_view()
		elif mode == FrontEnd.Screen.OPTIONS:
			if mouse.pressed:
				_options_click(mouse.position)
			elif front.dragging != "":
				Settings.play_preview(front.dragging)
				front.dragging = ""
				_cue("options")
			refresh_view()
		return true
	if not event is InputEventKey:
		return true
	var key := event as InputEventKey
	if not key.pressed or key.echo:
		return true
	if mode == FrontEnd.Screen.TITLE:
		if Settings.pressed_event(event, "confirm") or key.keycode == KEY_ENTER or key.keycode == KEY_KP_ENTER:
			front.confirm_title()
			_cue("menu")
			refresh_view()
		return true
	if mode == FrontEnd.Screen.MAIN:
		if Settings.pressed_event(event, "menu_left") or Settings.pressed_event(event, "menu_up"):
			front.move_menu(-1)
		elif Settings.pressed_event(event, "menu_right") or Settings.pressed_event(event, "menu_down"):
			front.move_menu(1)
		elif Settings.pressed_event(event, "back"):
			front.back_main()
			_cue("menu")
		elif Settings.pressed_event(event, "confirm") or key.keycode == KEY_ENTER or key.keycode == KEY_KP_ENTER:
			_apply_menu_choice(front.confirm_menu())
			_cue("menu")
		refresh_view()
		return true
	if mode == FrontEnd.Screen.RECORDS:
		if _turn_records_page(event):
			return true
		if Settings.pressed_event(event, "back"):
			front.back_records()
			selecting = front.screen == FrontEnd.Screen.SELECT
			_cue("records")
			refresh_view()
		return true
	return _options_key(event, key)


func _records_visible() -> bool:
	return showing_records or (front != null and front.screen == FrontEnd.Screen.RECORDS)


func step_records_page(step: int) -> void:
	var pages := 1
	if _hud != null:
		pages = _hud.records_page_count()
	var next := clampi(records_page + step, 0, pages - 1)
	if next != records_page:
		records_page = next
		_cue("menu")
	refresh_view()


func _turn_records_page(event: InputEvent) -> bool:
	if not _records_visible():
		return false
	var step := 0
	if Settings.pressed_event(event, "menu_left") or Settings.pressed_event(event, "menu_up") or Settings.pressed_event(event, "aim_left"):
		step = -1
	elif Settings.pressed_event(event, "menu_right") or Settings.pressed_event(event, "menu_down") or Settings.pressed_event(event, "aim_right"):
		step = 1
	if step == 0:
		return false
	step_records_page(step)
	return true


func _apply_menu_choice(choice: String) -> void:
	if choice == "records":
		records_page = 0
		return
	if choice == "select":
		if SaveData.has_run_slot(front.run_mode):
			front.screen = FrontEnd.Screen.MAIN
			front.gate = "choose"
			front.gate_index = 0
			selecting = false
			showing_records = false
			return
		front.screen = FrontEnd.Screen.SELECT
		selecting = true
		highlight = Kickers.slot_for(Kickers.WALK_ON)
		showing_records = false


func _options_key(event: InputEvent, key: InputEventKey) -> bool:
	if front.rebinding != "":
		if key.keycode == KEY_ESCAPE:
			front.cancel_rebind()
		else:
			front.finish_rebind(int(key.keycode))
		_cue("options")
		refresh_view()
		return true
	if front.focus_kind(front.focus) == "slider" and (Settings.pressed_event(event, "menu_left") or Settings.pressed_event(event, "menu_right")):
		var step := -1 if Settings.pressed_event(event, "menu_left") else 1
		if front.nudge_slider(step):
			Settings.play_preview(front.slider_id(front.focus))
			_cue("options")
		refresh_view()
		return true
	if Settings.pressed_event(event, "menu_left"):
		front.move_focus(Vector2(-1, 0))
	elif Settings.pressed_event(event, "menu_right"):
		front.move_focus(Vector2(1, 0))
	elif Settings.pressed_event(event, "menu_up"):
		front.move_focus(Vector2(0, -1))
	elif Settings.pressed_event(event, "menu_down"):
		front.move_focus(Vector2(0, 1))
	elif Settings.pressed_event(event, "back"):
		front.back_options()
		_cue("options")
	elif Settings.pressed_event(event, "confirm") or key.keycode == KEY_ENTER or key.keycode == KEY_KP_ENTER:
		var result := front.activate_focus()
		if result == "help":
			_open_help()
		if result == "rebind" or result == "reset" or result == "back" or result == "toggle" or result == "help":
			_cue("options")
	refresh_view()
	return true


func _options_hover(point: Vector2) -> void:
	var index := _options_index_at(point)
	if index >= 0 and front.rebinding == "":
		front.focus = index


func _options_click(point: Vector2) -> void:
	if _hud != null and _hud.fullscreen_hit(point):
		Settings.toggle_fullscreen()
		_cue("options")
		refresh_view()
		return
	var index := _options_index_at(point)
	if index < 0:
		return
	front.focus = index
	var kind := front.focus_kind(index)
	if kind == "slider":
		front.dragging = front.slider_id(index)
		_drag_slider(point)
	elif kind == "toggle":
		front.activate_focus()
		_cue("options")
	elif kind == "bind":
		front.begin_rebind()
		_cue("options")
	elif kind == "reset":
		Settings.reset_controls()
		_cue("options")
	elif kind == "back":
		front.back_options()
		_cue("options")
	elif kind == "help":
		_open_help()
		_cue("options")


func _drag_slider(point: Vector2) -> void:
	var which := front.dragging
	var index := 0
	if which == "crowd":
		index = 1
	elif which == "sfx":
		index = 2
	var norm: Vector2 = MenuLayout.screen_to_norm(point, _hud._menu_window())
	Settings.set_volume(which, MenuLayout.slider_value_at(index, norm))


func _options_index_at(point: Vector2) -> int:
	var window: Vector2 = _hud._menu_window()
	var norm: Vector2 = MenuLayout.screen_to_norm(point, window)
	for index in 3:
		if MenuLayout.contains_norm(MenuLayout.SLIDERS[index], norm):
			return index
	if MenuLayout.contains_norm(MenuLayout.BALL_CAM, norm):
		return 3
	for index in Settings.ACTION_ROWS.size():
		var row: Dictionary = Settings.ACTION_ROWS[index]
		if MenuLayout.contains_norm(MenuLayout.bind_rect(int(row["column"]), int(row["row"])), norm):
			return 4 + index
	if MenuLayout.contains_norm(MenuLayout.RESET_BUTTON, norm):
		return front.focus_index("reset")
	if MenuLayout.contains_norm(MenuLayout.BACK_BUTTON, norm):
		return front.focus_index("back")
	if MenuLayout.contains_norm(MenuLayout.HOW_TO_PLAY_BUTTON, norm):
		return front.focus_index("help")
	return -1


func _shop_click(point: Vector2) -> void:
	if paused or _hud == null:
		return
	var hit := str(_hud.shop_hit(point))
	var bought := false
	if hit == "shelf0":
		bought = run.buy_shelf(0)
	elif hit == "shelf1":
		bought = run.buy_shelf(1)
	elif hit == "shelf2":
		bought = run.buy_shelf(2)
	elif hit == "b12":
		bought = run.buy_b12()
	elif hit == "belt0":
		bought = run.sell_belt(0)
	elif hit == "belt1":
		bought = run.sell_belt(1)
	elif hit == "reroll":
		bought = run.reroll_shop()
	else:
		return
	if bought:
		_cue("shop")
	refresh_view()


func _shop_input(event: InputEvent) -> void:
	var key := event as InputEventKey
	if Settings.pressed_event(event, "choose_1"):
		if run.buy_shelf(0):
			_cue("shop")
	elif Settings.pressed_event(event, "choose_2"):
		if run.buy_shelf(1):
			_cue("shop")
	elif Settings.pressed_event(event, "choose_3"):
		if run.buy_shelf(2):
			_cue("shop")
	elif Settings.pressed_event(event, "buy_b12"):
		if run.buy_b12():
			_cue("shop")
	elif Settings.pressed_event(event, "belt_z"):
		if run.sell_belt(0):
			_cue("shop")
	elif Settings.pressed_event(event, "belt_x"):
		if run.sell_belt(1):
			_cue("shop")
	elif Settings.pressed_event(event, "shop_reroll"):
		if run.reroll_shop():
			_cue("shop")
	elif _debug_keys_on() and key != null and key.keycode == KEY_C:
		run.add_debug_cash()
		_cash_time = 0.0
	elif Settings.pressed_event(event, "confirm") or (key != null and (key.keycode == KEY_ENTER or key.keycode == KEY_KP_ENTER)):
		_cue("shop")
		_leave_shop()
		return
	else:
		return
	refresh_view()


func _shift_weather(code: Key) -> String:
	if code == KEY_0 or code == KEY_KP_0:
		return RunLogic.CLEAR
	if code == KEY_1 or code == KEY_KP_1:
		return RunLogic.RAIN
	if code == KEY_2 or code == KEY_KP_2:
		return RunLogic.SNOW
	if code == KEY_3 or code == KEY_KP_3:
		return RunLogic.MUD
	if code == KEY_4 or code == KEY_KP_4:
		return RunLogic.THIN_AIR
	if code == KEY_5 or code == KEY_KP_5:
		return RunLogic.ICED
	if code == KEY_6 or code == KEY_KP_6:
		return RunLogic.SQUEEZE
	if code == KEY_7 or code == KEY_KP_7:
		return RunLogic.MONSOON
	if code == KEY_8 or code == KEY_KP_8:
		return RunLogic.BIG_GAME
	if code == KEY_9 or code == KEY_KP_9:
		return RunLogic.LIGHTS
	return ""


func _style_world() -> void:
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.64, 0.8, 0.95)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.72, 0.8, 0.9)
	env.ambient_light_energy = AMBIENT_ENERGY
	$WorldEnvironment.environment = env
	var sun := $Sun as DirectionalLight3D
	sun.rotation_degrees = Vector3(-52, -38, 0)
	sun.light_color = Color(1.0, 0.96, 0.88)
	sun.light_energy = SUN_ENERGY
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 160.0
	_camera.fov = 58.0


func _build_field() -> void:
	_build_stadium()
	_build_sky()
	_build_weather()
	_build_blimp()
	_build_plane()
	_ensure_field(35.0)
	_apply_lights_look()


func tick_sky(delta: float) -> void:
	if skyflyer == null:
		return
	skyflyer.tick(delta)
	skyflyer.tick_plane(delta, skyflyer.flying)
	var rig := camera_rig(logic.kick_distance, logic.start_lateral_yards)
	_place_blimp(rig)
	_place_plane(rig)


func _build_blimp() -> void:
	if _world == null or _world.get_node_or_null("Blimp") != null:
		return
	var tex := load(SkyFlyer.BLIMP_SHEET_PATH) as Texture2D
	var sprite := Sprite3D.new()
	sprite.name = "Blimp"
	sprite.texture = tex
	sprite.hframes = SkyFlyer.BLIMP_HFRAMES
	sprite.vframes = SkyFlyer.BLIMP_VFRAMES
	sprite.frame = 0
	sprite.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	sprite.transparent = true
	sprite.shaded = false
	sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
	sprite.alpha_scissor_threshold = 0.45
	sprite.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	sprite.centered = true
	sprite.double_sided = true
	sprite.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	sprite.visible = false
	_world.add_child(sprite)
	_blimp = sprite


func _blimp_screen_live() -> bool:
	if selecting or front == null:
		return false
	var screen = front.screen
	if screen == FrontEnd.Screen.TITLE or screen == FrontEnd.Screen.MAIN or screen == FrontEnd.Screen.OPTIONS or screen == FrontEnd.Screen.RECORDS:
		return false
	return true


func _place_blimp(rig: Dictionary) -> void:
	if _blimp == null or _camera == null or skyflyer == null:
		return
	var el := SkyFlyer.elevation_deg(rig["position"], rig["look"], float(rig["fov"]), SkyFlyer.BLIMP_BAND)
	var aim := SkyFlyer.direction(skyflyer.az_deg, el)
	var radius := _camera.far * SkyFlyer.BLIMP_RADIUS_FRAC
	_blimp.global_position = _camera.global_position + aim * radius
	_blimp.pixel_size = 2.0 * radius * tan(deg_to_rad(SkyFlyer.BLIMP_ANGULAR_WIDTH_DEG) * 0.5) / float(SkyFlyer.BLIMP_FRAME_W)
	_blimp.frame = skyflyer.frame()
	var sky: Color = lights_look["sky"]
	_blimp.modulate = sky
	var show := skyflyer.flying and str(weather_state.get("kind", "")) == "none" and _blimp_screen_live()
	if not SkyFlyer.BLIMP_ON_BOSS and run != null and run.is_boss():
		show = false
	_blimp.visible = show


func _build_plane() -> void:
	if _world == null or _world.get_node_or_null("BannerPlane") != null:
		return
	var tex := load(SkyFlyer.PLANE_SHEET_PATHS[0]) as Texture2D
	var sprite := Sprite3D.new()
	sprite.name = "BannerPlane"
	sprite.texture = tex
	sprite.hframes = SkyFlyer.PLANE_HFRAMES
	sprite.vframes = SkyFlyer.PLANE_VFRAMES
	sprite.frame = 0
	sprite.flip_h = false
	sprite.scale = Vector3.ONE
	sprite.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	sprite.transparent = true
	sprite.shaded = false
	sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
	sprite.alpha_scissor_threshold = 0.45
	sprite.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	sprite.centered = true
	sprite.double_sided = true
	sprite.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	sprite.visible = false
	_world.add_child(sprite)
	_plane = sprite


func _place_plane(rig: Dictionary) -> void:
	if _plane == null or _camera == null or skyflyer == null:
		return
	var el := SkyFlyer.elevation_deg(rig["position"], rig["look"], float(rig["fov"]), SkyFlyer.PLANE_BAND)
	var aim := SkyFlyer.direction(skyflyer.plane_az_deg, el)
	var radius := _camera.far * SkyFlyer.PLANE_RADIUS_FRAC
	_plane.global_position = _camera.global_position + aim * radius
	_plane.pixel_size = 2.0 * radius * tan(deg_to_rad(SkyFlyer.PLANE_ANGULAR_WIDTH_DEG) * 0.5) / float(SkyFlyer.PLANE_FRAME_W)
	_plane.frame = skyflyer.plane_frame()
	_plane.flip_h = false
	if _plane.scale.x < 0.0:
		_plane.scale.x = absf(_plane.scale.x)
	var sheet := str(SkyFlyer.PLANE_SHEET_PATHS[skyflyer.banner_id])
	var current := ""
	if _plane.texture != null:
		current = str(_plane.texture.resource_path)
	if current != sheet:
		_plane.texture = load(sheet)
	var sky: Color = lights_look["sky"]
	_plane.modulate = sky
	var show := skyflyer.plane_flying and str(weather_state.get("kind", "")) == "none" and _blimp_screen_live()
	if not SkyFlyer.PLANE_ON_BOSS and run != null and run.is_boss():
		show = false
	if _blimp != null and _blimp.visible:
		show = false
	_plane.visible = show


func field_span_yards() -> float:
	return _field_distance


func _ensure_field(distance: float) -> void:
	var span := maxf(KickLogic.visual_span(distance), 1.0)
	if _marks != null and is_equal_approx(_field_distance, span):
		return
	_field_distance = span
	if _marks != null:
		_world.remove_child(_marks)
		_marks.free()
	_marks = Node3D.new()
	_marks.name = "Markings"
	_world.add_child(_marks)
	var cover := ground_cover(span)
	var far_z: float = cover["max_z"]
	var near_z := PLAY_Z
	var length := far_z - near_z
	var mid_z := (far_z + near_z) * 0.5
	_paint_box(_marks, Vector3(54, 0.4, length), Vector3(0, -0.2, mid_z), Color(0.18, 0.32, 0.16))
	_paint_grass(PLAY_HALF, near_z, far_z)
	_paint_ground_skirt(cover)
	var paint := SurfaceTool.new()
	paint.begin(Mesh.PRIMITIVE_TRIANGLES)
	var white := Color(0.93, 0.95, 0.92)
	var yard := 0.0
	while yard <= span + 0.01:
		var rank := yard_line_rank(span, yard)
		if rank > 0:
			var thick := _yard_line_thickness(span, yard, rank)
			var ink := white
			ink.a = _yard_line_alpha(span, yard, rank)
			_add_flat(paint, 25.0, yard - thick * 0.5, thick, 0.05, ink)
		yard += 5.0
	_add_flat_at(paint, -25.0, near_z, 0.16, far_z - near_z, 0.05, white)
	_add_flat_at(paint, 25.0, near_z, 0.16, far_z - near_z, 0.05, white)
	var half := hash_row_half()
	var tick := 0.0
	while tick <= span + 0.01:
		var spacing := hash_tick_spacing(span, tick)
		if spacing > 0:
			var tick_length := 0.9 if spacing <= 5 else 1.15
			var thick := _hash_thickness(span, tick)
			_add_dash_sized(paint, -half, tick, tick_length, thick, white)
			_add_dash_sized(paint, half, tick, tick_length, thick, white)
			if _center_tick(span, tick, spacing):
				var dim := white
				dim.a = 0.55
				_add_dash_sized(paint, 0.0, tick, 0.42, thick * 0.7, dim)
		tick += 1.0
	_mesh_node(_marks, "Lines", paint.commit(), _vertex_mat())
	_layout_stands(span)
	var hash_left := MeshInstance3D.new()
	hash_left.name = "HashLeft"
	hash_left.position = Vector3(-half, 0.0, 0.0)
	_marks.add_child(hash_left)
	var hash_right := MeshInstance3D.new()
	hash_right.name = "HashRight"
	hash_right.position = Vector3(half, 0.0, 0.0)
	_marks.add_child(hash_right)
	for item in _yard_plan(span):
		var number := int(item["yard"])
		var scale := float(item["scale"])
		_yard_sign(-YARD_NUMBER_X, float(number), str(number), scale)
		_yard_sign(YARD_NUMBER_X, float(number), str(number), scale)


func _mesh_node(parent: Node3D, node_name: String, mesh: Mesh, material: Material) -> void:
	var body := MeshInstance3D.new()
	body.name = node_name
	body.mesh = mesh
	body.material_override = material
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(body)


func _vertex_mat() -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.vertex_color_use_as_albedo = true
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	mat.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	return mat


func _add_flat(tool: SurfaceTool, half_width: float, z: float, depth: float, y: float, color: Color) -> void:
	_add_quad(tool, Vector3(0.0, y, z + depth * 0.5), half_width, depth * 0.5, color)


func _add_flat_at(tool: SurfaceTool, x: float, z0: float, width: float, depth: float, y: float, color: Color) -> void:
	_add_quad(tool, Vector3(x, y, z0 + depth * 0.5), width * 0.5, depth * 0.5, color)


func _add_dash(tool: SurfaceTool, x: float, z: float, length: float, color: Color) -> void:
	_add_dash_sized(tool, x, z, length, 0.08, color)


func _add_dash_sized(tool: SurfaceTool, x: float, z: float, length: float, thick: float, color: Color) -> void:
	_add_quad(tool, Vector3(x, 0.07, z), length * 0.5, thick * 0.5, color)


func _add_quad(tool: SurfaceTool, center: Vector3, half_x: float, half_z: float, color: Color) -> void:
	var corners := [
		center + Vector3(-half_x, 0.0, -half_z),
		center + Vector3(half_x, 0.0, -half_z),
		center + Vector3(half_x, 0.0, half_z),
		center + Vector3(-half_x, 0.0, half_z),
	]
	var order := [0, 1, 2, 0, 2, 3]
	for index in order:
		tool.set_normal(Vector3.UP)
		tool.set_color(color)
		tool.add_vertex(corners[index])


func _paint_box(parent: Node3D, size: Vector3, pos: Vector3, color: Color) -> void:
	var body := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	body.mesh = mesh
	body.position = pos
	body.material_override = _mat(color, 0.92)
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(body)


func _paint_grass(half_x: float, z0: float, z1: float) -> void:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	var y := 0.03
	var corners := [
		Vector3(-half_x, y, z0),
		Vector3(half_x, y, z0),
		Vector3(half_x, y, z1),
		Vector3(-half_x, y, z1),
	]
	var uvs := [
		Vector2(-half_x / GRASS_TILE_YARDS, z0 / GRASS_TILE_YARDS),
		Vector2(half_x / GRASS_TILE_YARDS, z0 / GRASS_TILE_YARDS),
		Vector2(half_x / GRASS_TILE_YARDS, z1 / GRASS_TILE_YARDS),
		Vector2(-half_x / GRASS_TILE_YARDS, z1 / GRASS_TILE_YARDS),
	]
	for index in [0, 1, 2, 0, 2, 3]:
		tool.set_normal(Vector3.UP)
		tool.set_uv(uvs[index])
		tool.add_vertex(corners[index])
	var body := MeshInstance3D.new()
	body.name = "Grass"
	body.mesh = tool.commit()
	body.material_override = _grass_material()
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_marks.add_child(body)
	grass_bounds = {"min_z": z0, "max_z": z1, "half_x": half_x, "tile": GRASS_TILE_YARDS}


func ground_texture_path(weather: String, mode: String = "standard") -> String:
	# Snow and the Iced boss win in both modes. Endless otherwise uses the cobbles.
	if weather == RunLogic.SNOW or weather == RunLogic.ICED:
		if ResourceLoader.exists(SNOW_GROUND_PATH):
			return SNOW_GROUND_PATH
	if mode == "endless" and ResourceLoader.exists(CASTLE_FLOOR_PATH):
		return CASTLE_FLOOR_PATH
	return GRASS_PATH


func _load_ground_texture(weather: String) -> Texture2D:
	var path := ground_texture_path(weather, run.run_mode)
	var texture := load(path) as Texture2D
	if texture == null and path != GRASS_PATH:
		texture = load(GRASS_PATH) as Texture2D
	return texture


func _apply_ground_texture(weather: String) -> void:
	var texture := _load_ground_texture(weather)
	if texture == null:
		return
	if _marks != null:
		var grass := _marks.get_node_or_null("Grass") as MeshInstance3D
		if grass != null:
			var paint := grass.material_override as StandardMaterial3D
			if paint != null:
				paint.albedo_texture = texture
				paint.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	if _skirt_mat != null:
		_skirt_mat.set_shader_parameter("grass_tex", texture)


func _apply_field_look() -> void:
	# Span often stays the same between runs, so swap the built field in place.
	_apply_ground_texture(run.weather)
	for paint in _stand_mats:
		var tint = paint.get_shader_parameter("dusk_tint")
		_apply_stand_look(paint)
		if tint != null:
			paint.set_shader_parameter("dusk_tint", tint)
	_apply_deck_look()


func _grass_material() -> StandardMaterial3D:
	var paint := _mat(Color.WHITE, 1.0)
	paint.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	paint.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	paint.texture_repeat = true
	var texture := _load_ground_texture(run.weather)
	if texture != null:
		paint.albedo_texture = texture
	return paint


func ground_cover(span: float) -> Dictionary:
	# The playable strip is 54 yards wide and stops 8 yards past the posts.
	# Past 75 yards the camera's view is much wider than that, and it sees
	# ground behind the posts, so the cover has to reach the frustum and then fade.
	var rig := camera_rig(span, 0.0)
	var cam: Vector3 = rig["position"]
	var fov := float(rig["fov"])
	var aspect := KickConstants.WINDOW_WIDTH / KickConstants.WINDOW_HEIGHT
	var h_half := atan(tan(deg_to_rad(fov) * 0.5) * aspect)
	var past := maxf(80.0, span * 0.25)
	var min_z := PLAY_Z - past
	var dist := cam.z - min_z
	var half := dist * tan(h_half) * 1.25 + 16.0
	return {
		"half_x": maxf(half, PLAY_HALF + 40.0),
		"min_z": min_z,
		"max_z": cam.z + 8.0,
		"play_half": PLAY_HALF,
		"play_z": PLAY_Z,
	}


func ground_fade(x: float, z: float, span: float) -> float:
	var cover := ground_cover(span)
	var half: float = cover["half_x"]
	var min_z: float = cover["min_z"]
	var fade_x := 0.0
	if half > PLAY_HALF + 0.01:
		fade_x = smoothstep(PLAY_HALF, half, absf(x))
	var fade_z := 0.0
	if z < PLAY_Z and min_z < PLAY_Z - 0.01:
		var t := clampf((PLAY_Z - z) / (PLAY_Z - min_z), 0.0, 1.0)
		fade_z = t * t * (3.0 - 2.0 * t)
	return clampf(maxf(fade_x, fade_z), 0.0, 1.0)


func ground_luma(x: float, z: float, span: float, dusk: bool) -> float:
	var fade := ground_fade(x, z, span)
	var edge := DUSK_SKY if dusk else CLEAR_EDGE
	var edge_l := edge.r * 0.2126 + edge.g * 0.7152 + edge.b * 0.0722
	return lerpf(0.36, edge_l, fade)


func _paint_ground_skirt(cover: Dictionary) -> void:
	var half: float = cover["half_x"]
	var min_z: float = cover["min_z"]
	var max_z: float = cover["max_z"]
	var y := 0.025
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	_add_skirt_quad(tool, PLAY_HALF, half, min_z, max_z, y)
	_add_skirt_quad(tool, -half, -PLAY_HALF, min_z, max_z, y)
	_add_skirt_quad(tool, -PLAY_HALF, PLAY_HALF, min_z, PLAY_Z, y)
	var body := MeshInstance3D.new()
	body.name = "GrassSkirt"
	body.mesh = tool.commit()
	_ensure_skirt_material(cover)
	body.material_override = _skirt_mat
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_marks.add_child(body)
	grass_bounds["min_z"] = min_z
	grass_bounds["half_x"] = half
	grass_bounds["max_z"] = max_z


func _add_skirt_quad(tool: SurfaceTool, x0: float, x1: float, z0: float, z1: float, y: float) -> void:
	var corners := [
		Vector3(x0, y, z0),
		Vector3(x1, y, z0),
		Vector3(x1, y, z1),
		Vector3(x0, y, z1),
	]
	for index in [0, 1, 2, 0, 2, 3]:
		tool.set_normal(Vector3.UP)
		tool.add_vertex(corners[index])


func _ensure_skirt_material(cover: Dictionary) -> void:
	if _skirt_mat == null:
		var shader := Shader.new()
		shader.code = "shader_type spatial;\nrender_mode unshaded, cull_disabled;\nuniform sampler2D grass_tex : source_color, filter_nearest, repeat_enable;\nuniform vec3 edge_color = vec3(0.64, 0.80, 0.95);\nuniform float play_half = 27.0;\nuniform float cover_half = 80.0;\nuniform float play_z = -8.0;\nuniform float cover_z = -80.0;\nuniform float tile = 12.0;\nvarying vec3 world_pos;\nvoid vertex() {\n\tworld_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;\n}\nvoid fragment() {\n\tvec3 grass = texture(grass_tex, world_pos.xz / tile).rgb;\n\tfloat fade_x = smoothstep(play_half, cover_half, abs(world_pos.x));\n\tfloat fade_z = 0.0;\n\tif (world_pos.z < play_z) {\n\t\tfloat t = clamp((play_z - world_pos.z) / max(play_z - cover_z, 0.001), 0.0, 1.0);\n\t\tfade_z = t * t * (3.0 - 2.0 * t);\n\t}\n\tfloat fade = max(fade_x, fade_z);\n\tALBEDO = mix(grass, edge_color, fade);\n}\n"
		_skirt_mat = ShaderMaterial.new()
		_skirt_mat.shader = shader
		_skirt_mat.set_shader_parameter("tile", GRASS_TILE_YARDS)
	var texture := _load_ground_texture(run.weather)
	if texture != null:
		_skirt_mat.set_shader_parameter("grass_tex", texture)
	var edge := _skirt_edge_color()
	_skirt_mat.set_shader_parameter("edge_color", Vector3(edge.r, edge.g, edge.b))
	_skirt_mat.set_shader_parameter("play_half", PLAY_HALF)
	_skirt_mat.set_shader_parameter("cover_half", float(cover["half_x"]))
	_skirt_mat.set_shader_parameter("play_z", PLAY_Z)
	_skirt_mat.set_shader_parameter("cover_z", float(cover["min_z"]))


func _skirt_edge_color() -> Color:
	if run.run_mode == "endless":
		return NIGHT_EDGE.srgb_to_linear()
	if lights_show():
		return DUSK_SKY
	return CLEAR_EDGE


func sky_path_for(weather: String, mode: String = "standard") -> String:
	if mode == "endless" and ResourceLoader.exists(SKY_NIGHT_PATH):
		return SKY_NIGHT_PATH
	if weather == RunLogic.RAIN or weather == RunLogic.SNOW or weather == RunLogic.MONSOON or weather == RunLogic.ICED:
		return SKY_OVERCAST_PATH
	return SKY_CLEAR_PATH


func _build_sky() -> void:
	# The paintings wrap the horizon. A sky shader samples them by direction,
	# so the view stays inside the painting at 35 yards and at 1000.
	var shader := Shader.new()
	shader.code = "shader_type sky;\nuniform sampler2D sky_tex : source_color, filter_nearest, repeat_enable;\nuniform vec3 dusk_tint = vec3(1.0);\nuniform float horizon_elev = 0.05;\nuniform float zenith_elev = 0.45;\nvoid sky() {\n\tvec3 dir = EYEDIR;\n\tfloat u = atan(dir.x, dir.z) / 6.28318530718 + 0.5;\n\tfloat elev = asin(clamp(dir.y, -1.0, 1.0));\n\tfloat t = clamp((elev - horizon_elev) / max(zenith_elev - horizon_elev, 0.001), 0.0, 1.0);\n\tCOLOR = texture(sky_tex, vec2(u, 1.0 - t)).rgb * dusk_tint;\n}\n"
	_sky_mat = ShaderMaterial.new()
	_sky_mat.shader = shader
	var sky := Sky.new()
	sky.sky_material = _sky_mat
	var env := $WorldEnvironment.environment as Environment
	env.background_mode = Environment.BG_SKY
	env.sky = sky
	_apply_sky("")


func _apply_sky(weather: String) -> void:
	var mode := "standard"
	if run != null:
		mode = run.run_mode
	var path := sky_path_for(weather, mode)
	sky_texture_path = path
	if _sky_mat == null:
		return
	var texture := load(path) as Texture2D
	if texture != null:
		_sky_mat.set_shader_parameter("sky_tex", texture)


func _frame_sky(rig: Dictionary) -> void:
	if _sky_mat == null:
		return
	var cam: Vector3 = rig["position"]
	var look: Vector3 = rig["look"]
	var ahead := look - cam
	var look_elev := atan2(ahead.y, Vector2(ahead.x, ahead.z).length())
	var top_elev := look_elev + deg_to_rad(float(rig["fov"])) * 0.5
	var roof := Vector3(0.0, STAND_HEIGHT, STAND_BOWL_Z - 2.0 * STAND_TIER_STEP) - cam
	var roof_elev := atan2(roof.y, Vector2(roof.x, roof.z).length())
	# Pale horizon just above the far stand roof. Deep blue at the top of the frame.
	var horizon := roof_elev - 0.015
	var zenith := maxf(top_elev + 0.02, horizon + 0.12)
	_sky_mat.set_shader_parameter("horizon_elev", horizon)
	_sky_mat.set_shader_parameter("zenith_elev", zenith)


func _build_weather() -> void:
	# One volume in front of the camera. It is not a field of drops.
	_weather_anchor = Node3D.new()
	_weather_anchor.name = "Weather"
	_world.add_child(_weather_anchor)
	_rain = _make_precip("Rain", _streak_texture(), Vector2(0.1, 0.86), true, MONSOON_PARTICLES, 0.85)
	_snow = _make_precip("Snow", _flake_texture(), Vector2(0.32, 0.32), false, SNOW_PARTICLES, 3.6)
	_weather_anchor.add_child(_rain)
	_weather_anchor.add_child(_snow)
	_apply_weather("")
	_prime_precip()


func _make_precip(node_name: String, texture: Texture2D, size: Vector2, align_fall: bool, amount: int, life: float) -> GPUParticles3D:
	var particles := GPUParticles3D.new()
	particles.name = node_name
	particles.emitting = false
	particles.visible = false
	# Allocate the final buffer once. Later weather only changes amount_ratio.
	particles.amount = amount
	particles.lifetime = life
	particles.amount_ratio = 1.0
	# 1.5s fills the first frame without simulating the old 4s burst.
	particles.preprocess = 1.5
	particles.explosiveness = 0.0
	particles.local_coords = true
	particles.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	particles.visibility_aabb = AABB(Vector3(-16, -12, -12), Vector3(32, 24, 24))
	var process := ParticleProcessMaterial.new()
	process.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
	process.emission_box_extents = Vector3(12.0, 7.5, 6.5)
	process.direction = Vector3.DOWN
	process.spread = 8.0
	process.gravity = Vector3(0, -RAIN_FALL, 0)
	process.initial_velocity_min = RAIN_FALL
	process.initial_velocity_max = RAIN_FALL
	process.set_particle_flag(ParticleProcessMaterial.PARTICLE_FLAG_ALIGN_Y_TO_VELOCITY, align_fall)
	if not align_fall:
		process.turbulence_enabled = true
		process.turbulence_noise_strength = 0.4
		process.turbulence_noise_scale = 1.6
		process.turbulence_influence_min = 0.04
		process.turbulence_influence_max = 0.12
		process.scale_min = 0.75
		process.scale_max = 1.25
	particles.process_material = process
	var quad := QuadMesh.new()
	quad.size = size
	var paint := StandardMaterial3D.new()
	paint.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	paint.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	paint.blend_mode = BaseMaterial3D.BLEND_MODE_MIX
	paint.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES if align_fall else BaseMaterial3D.BILLBOARD_ENABLED
	paint.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	paint.albedo_texture = texture
	paint.vertex_color_use_as_albedo = true
	paint.cull_mode = BaseMaterial3D.CULL_DISABLED
	quad.material = paint
	particles.draw_pass_1 = quad
	return particles


func _streak_texture() -> Texture2D:
	var image := Image.create(3, 12, false, Image.FORMAT_RGBA8)
	image.fill(Color(0, 0, 0, 0))
	for y in 12:
		var alpha := 0.0
		if y >= 2 and y <= 9:
			alpha = 0.9
		elif y == 1 or y == 10:
			alpha = 0.45
		image.set_pixel(1, y, Color(0.86, 0.92, 1.0, alpha))
	return ImageTexture.create_from_image(image)


func _flake_texture() -> Texture2D:
	var image := Image.create(7, 7, false, Image.FORMAT_RGBA8)
	image.fill(Color(0, 0, 0, 0))
	var mid := 3.0
	for y in 7:
		for x in 7:
			var dist := Vector2(float(x) - mid, float(y) - mid).length()
			var alpha := 0.0
			if dist <= 1.2:
				alpha = 0.82
			elif dist <= 2.15:
				alpha = 0.5
			elif dist <= 2.8:
				alpha = 0.22
			if alpha > 0.0:
				image.set_pixel(x, y, Color(0.96, 0.97, 1.0, alpha))
	return ImageTexture.create_from_image(image)


func _weather_kind(weather: String) -> String:
	if weather == RunLogic.RAIN or weather == RunLogic.MONSOON:
		return "rain"
	if weather == RunLogic.SNOW or weather == RunLogic.ICED:
		return "snow"
	return "none"


func _apply_weather(weather: String) -> void:
	var kind := _weather_kind(weather)
	var amount := 0
	var fall := 0.0
	if weather == RunLogic.MONSOON:
		amount = MONSOON_PARTICLES
		fall = MONSOON_FALL
	elif weather == RunLogic.RAIN:
		amount = RAIN_PARTICLES
		fall = RAIN_FALL
	elif kind == "snow":
		amount = SNOW_PARTICLES
		fall = SNOW_FALL
	var dim := OVERCAST_DIM if kind != "none" else 1.0
	weather_state = {"kind": kind, "amount": amount, "fall": fall, "dim": dim}
	var rain_life := 0.55 if weather == RunLogic.MONSOON else 0.85
	var rain_ratio := 1.0
	if weather == RunLogic.RAIN and MONSOON_PARTICLES > 0:
		rain_ratio = float(RAIN_PARTICLES) / float(MONSOON_PARTICLES)
	_tune_precip(_rain, kind == "rain", fall, rain_life, rain_ratio)
	_tune_precip(_snow, kind == "snow", fall, 3.6, 1.0)
	var env := $WorldEnvironment.environment as Environment
	if env != null:
		env.ambient_light_energy = AMBIENT_ENERGY * dim
	var sun := $Sun as DirectionalLight3D
	if sun != null:
		sun.light_energy = SUN_ENERGY * dim
	_sync_beds()


func _tune_precip(particles: GPUParticles3D, active: bool, fall: float, life: float, ratio: float) -> void:
	if particles == null:
		return
	particles.visible = active
	particles.emitting = active
	if not active:
		return
	if not is_equal_approx(particles.lifetime, life):
		particles.lifetime = life
	particles.amount_ratio = ratio
	var process := particles.process_material as ParticleProcessMaterial
	if process == null:
		return
	process.initial_velocity_min = fall * 0.85
	process.initial_velocity_max = fall * 1.15
	process.gravity = Vector3(0, -fall, 0)
	process.color = Color(1, 1, 1, 0.84 if particles == _snow else 0.72)


func special_banner_on() -> bool:
	if selecting or run.practicing or logic.phase != KickLogic.Phase.AIMING:
		return false
	if run.special_for_kick() == "":
		return false
	return _special_banner < 1.6


func _maybe_fire_sound() -> void:
	if _fire_sound_played or not special_banner_on():
		return
	_fire_sound_played = true
	if not ResourceLoader.exists(FIRE_WHOOSH):
		return
	var player := AudioStreamPlayer.new()
	player.stream = load(FIRE_WHOOSH)
	player.bus = "SFX"
	add_child(player)
	player.play()


func _build_embers() -> void:
	_embers = CPUParticles3D.new()
	_embers.name = "FireEmbers"
	_embers.amount = 40
	_embers.lifetime = 0.35
	_embers.explosiveness = 0.0
	_embers.local_coords = false
	_embers.direction = Vector3(0, 1, 0)
	_embers.spread = 35.0
	_embers.initial_velocity_min = 0.35
	_embers.initial_velocity_max = 1.1
	_embers.gravity = Vector3(0, 0.8, 0)
	_embers.scale_amount_min = 0.6
	_embers.scale_amount_max = 1.0
	_embers.preprocess = 0.2
	var quad := QuadMesh.new()
	quad.size = Vector2(0.22, 0.22)
	_embers.mesh = quad
	var ramp := Gradient.new()
	ramp.set_color(0, Color(1.0, 0.85, 0.3))
	ramp.set_color(1, Color(0.8, 0.1, 0.02))
	_embers.color_ramp = ramp
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	mat.albedo_color = Color(1.0, 0.55, 0.1, 0.9)
	_embers.material_override = mat
	_embers.emitting = false
	_embers.visible = false
	_ball.add_child(_embers)
	_prime_embers()


func _prime_embers() -> void:
	if _embers == null or DisplayServer.get_name() == "headless":
		return
	_embers.visible = true
	_embers.emitting = true
	RenderingServer.force_draw()
	RenderingServer.force_draw()
	_embers.emitting = false
	_embers.visible = false


func _sync_embers() -> void:
	if _embers == null:
		return
	var flying := logic.phase == KickLogic.Phase.FLIGHT and run.on_fire()
	_embers.emitting = flying
	_embers.visible = flying


func _prime_precip() -> void:
	if DisplayServer.get_name() == "headless" or _camera == null or _weather_anchor == null:
		return
	var forward := -_camera.global_transform.basis.z
	if forward.length_squared() < 0.0001:
		forward = Vector3(0, 0, -1)
	_weather_anchor.global_position = _camera.global_position + forward.normalized() * 9.0
	for particles in [_rain, _snow]:
		if particles == null:
			continue
		particles.visible = true
		particles.emitting = true
		var process := particles.process_material as ParticleProcessMaterial
		if process != null:
			process.color = Color(1, 1, 1, 0)
	RenderingServer.force_draw()
	RenderingServer.force_draw()
	for particles in [_rain, _snow]:
		if particles == null:
			continue
		particles.visible = false
		particles.emitting = false
		var process := particles.process_material as ParticleProcessMaterial
		if process != null:
			process.color = Color(1, 1, 1, 0.84 if particles == _snow else 0.72)


func _place_weather() -> void:
	if _weather_anchor == null or _camera == null:
		return
	if str(weather_state["kind"]) == "none":
		return
	var forward := -_camera.global_transform.basis.z
	if forward.length_squared() < 0.0001:
		return
	forward = forward.normalized()
	var origin := _camera.global_position + forward * 9.0
	_weather_anchor.global_position = origin
	if forward.cross(Vector3.UP).length_squared() > 0.0001:
		_weather_anchor.look_at(origin + forward, Vector3.UP)
	var info := ribbon_state()
	var blow: Vector3 = info["blow"]
	var lean := float(info["lean"])
	var fall := float(weather_state["fall"])
	var world_grav := Vector3.DOWN * fall
	if lean > 0.5 and blow.length_squared() > 0.0001:
		var axis := Vector3.DOWN.cross(blow.normalized())
		if axis.length_squared() > 0.0001:
			world_grav = Vector3.DOWN.rotated(axis.normalized(), deg_to_rad(lean)) * fall
	var local_grav := _weather_anchor.global_transform.basis.transposed() * world_grav
	for particles in [_rain, _snow]:
		if particles == null or not particles.emitting:
			continue
		var process := particles.process_material as ParticleProcessMaterial
		if process == null:
			continue
		if not process.gravity.is_equal_approx(local_grav):
			process.gravity = local_grav
		var aim := local_grav.normalized()
		if not process.direction.is_equal_approx(aim):
			process.direction = aim


func floodlight_plan(span: float) -> Dictionary:
	# Short walls get two towers a side, like the lock. Longer walls step by 90 yards.
	# Right is staggered half a bay and starts on the 6-lamp tower, so the sides do not match.
	var left_z := PackedFloat32Array()
	var right_z := PackedFloat32Array()
	var left_kind := PackedInt32Array()
	var right_kind := PackedInt32Array()
	if span < 50.0:
		# The close camera only frames the far corner of each sideline.
		left_z.append(2.4)
		left_z.append(6.0)
		right_z.append(3.6)
		right_z.append(7.4)
	elif span < 120.0:
		left_z.append(10.0)
		left_z.append(32.0)
		right_z.append(18.0)
		right_z.append(42.0)
	else:
		var z := 40.0
		while z < span - 18.0:
			left_z.append(z)
			z += LIGHT_SPACING
		z = 40.0 + LIGHT_SPACING * 0.5
		while z < span - 18.0:
			right_z.append(z)
			z += LIGHT_SPACING
	for i in left_z.size():
		left_kind.append(0 if i % 2 == 0 else 1)
	for i in right_z.size():
		right_kind.append(1 if i % 2 == 0 else 0)
	return {
		"left_z": left_z,
		"right_z": right_z,
		"left_kind": left_kind,
		"right_kind": right_kind,
		"end_z": STAND_BOWL_Z - LIGHT_END_BACK - 2.0 * STAND_TIER_STEP,
		"side_x": STAND_X + LIGHT_SIDE_OUT + 2.0 * STAND_TIER_STEP,
		"count": left_z.size() + right_z.size() + 1,
	}


func _layout_floodlights(span: float) -> void:
	if _floods == null:
		_floods = Node3D.new()
		_floods.name = "Floodlights"
		_world.add_child(_floods)
	for child in _floods.get_children():
		_floods.remove_child(child)
		child.free()
	var plan := floodlight_plan(span)
	var left_z: PackedFloat32Array = plan["left_z"]
	var right_z: PackedFloat32Array = plan["right_z"]
	var left_kind: PackedInt32Array = plan["left_kind"]
	var right_kind: PackedInt32Array = plan["right_kind"]
	var side_x := float(plan["side_x"])
	for i in left_z.size():
		_add_floodlight(-side_x, left_z[i], left_kind[i], false)
	for i in right_z.size():
		_add_floodlight(side_x, right_z[i], right_kind[i], false)
	_add_floodlight(0.0, float(plan["end_z"]), 2, true)


func _add_floodlight(x: float, z: float, kind: int, end_zone: bool) -> void:
	var path := LIGHT_END_PATH if end_zone else (LIGHT_SIDE_PATH if kind == 0 else LIGHT_SIDE_B_PATH)
	var tex := load(path) as Texture2D
	var sprite := Sprite3D.new()
	sprite.name = "EndBank" if end_zone else ("Tower8" if kind == 0 else "Tower6")
	sprite.texture = tex
	sprite.billboard = BaseMaterial3D.BILLBOARD_FIXED_Y
	sprite.transparent = true
	sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
	sprite.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	sprite.pixel_size = LIGHT_END_PIXEL if end_zone else LIGHT_SIDE_PIXEL
	sprite.centered = true
	sprite.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var paint := StandardMaterial3D.new()
	paint.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	paint.billboard_mode = BaseMaterial3D.BILLBOARD_FIXED_Y
	paint.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	paint.alpha_scissor_threshold = 0.45
	paint.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	paint.cull_mode = BaseMaterial3D.CULL_DISABLED
	paint.albedo_texture = tex
	sprite.material_override = paint
	var canvas_h := 640.0 if end_zone else 1024.0
	var foot_row := 624.0 if end_zone else 1008.0
	var lift := (foot_row - canvas_h * 0.5) * sprite.pixel_size
	if not end_zone:
		lift += LIGHT_SIDE_LIFT
	sprite.position = Vector3(x, lift, z)
	_floods.add_child(sprite)


func _build_stadium() -> void:
	# One node per wall. Each wall is a single mesh with up to three surfaces.
	_stands = Node3D.new()
	_stands.name = "Stands"
	_world.add_child(_stands)
	for node_name in ["Left", "Right", "Bowl"]:
		var wall := MeshInstance3D.new()
		wall.name = node_name
		wall.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		_stands.add_child(wall)
	_stand_decks = MeshInstance3D.new()
	_stand_decks.name = "StandDecks"
	_stand_decks.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_world.add_child(_stand_decks)


func _layout_stands(span: float) -> void:
	if _stands == null:
		return
	_stand_mats.clear()
	var rig := camera_rig(span, 0.0)
	var near_z: float = float(rig["position"].z) + 18.0
	var far_z := STAND_BOWL_Z - 2.0 * STAND_TIER_STEP
	stand_bounds = {
		"min_z": far_z,
		"max_z": near_z,
		"x": STAND_X,
		"height": STAND_HEIGHT,
		"nodes": _stands.get_child_count(),
		"variants": _STAND_PATHS.size(),
	}
	_paint_stand(_stands.get_node("Left"), -STAND_X, far_z, near_z, _STAND_LEFT, true)
	_paint_stand(_stands.get_node("Right"), STAND_X, far_z, near_z, _STAND_RIGHT, true)
	_paint_stand(_stands.get_node("Bowl"), 0.0, -STAND_X, STAND_X, _STAND_BOWL, false)
	_paint_stand_decks(near_z)
	_layout_sideline_benches(span)
	_layout_sideline_extras(span)
	_layout_floodlights(span)
	_pulse_floodlights()


func sideline_bench_zs(span: float) -> Array[float]:
	# Downfield is decreasing Z. Stay in front of the camera and on the
	# sideline, not in the end-zone bowl and not behind the kicker's camera.
	var zs: Array[float] = []
	var far_z := STAND_BOWL_Z
	var cam_z: float = float(camera_rig(span, 0.0)["position"].z)
	var z := span - BENCH_FIRST_DOWNFIELD
	while z > far_z and z < cam_z - 1.0:
		zs.append(z)
		z -= BENCH_SPACING_YARDS
	return zs


func _layout_sideline_benches(span: float) -> void:
	if _benches == null:
		_benches = Node3D.new()
		_benches.name = "SidelineBenches"
		_world.add_child(_benches)
	for child in _benches.get_children():
		child.free()
	if not ResourceLoader.exists(BENCH_PATH):
		return
	var texture := load(BENCH_PATH) as Texture2D
	if texture == null:
		return
	var lift := BENCH_FOOT_Y + (BENCH_FOOT_ROW - BENCH_CANVAS_H * 0.5) * BENCH_PIXEL_SIZE
	for z in sideline_bench_zs(span):
		_add_sideline_bench(-BENCH_X, lift, z, false, texture)
		_add_sideline_bench(BENCH_X, lift, z, true, texture)


func _add_sideline_bench(x: float, y: float, z: float, flip: bool, texture: Texture2D) -> void:
	var sprite := Sprite3D.new()
	sprite.name = "BenchRight" if flip else "BenchLeft"
	sprite.texture = texture
	sprite.billboard = BaseMaterial3D.BILLBOARD_FIXED_Y
	sprite.transparent = true
	sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
	sprite.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	sprite.pixel_size = BENCH_PIXEL_SIZE
	sprite.centered = true
	sprite.flip_h = flip
	sprite.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var paint := StandardMaterial3D.new()
	paint.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	paint.billboard_mode = BaseMaterial3D.BILLBOARD_FIXED_Y
	paint.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	paint.alpha_scissor_threshold = 0.45
	paint.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	paint.cull_mode = BaseMaterial3D.CULL_DISABLED
	paint.albedo_texture = texture
	sprite.material_override = paint
	sprite.position = Vector3(x, y, z)
	_benches.add_child(sprite)


func sideline_extra_placements(span: float) -> Array:
	# Same order as the benches: i = 0 is closest to the tee. Two extras per gap.
	var benches := sideline_bench_zs(span)
	var cam_z: float = float(camera_rig(span, 0.0)["position"].z)
	var spots: Array = []
	for i in benches.size():
		var bench_z: float = benches[i]
		for slot in 2:
			var z := bench_z - EXTRA_FIRST_OFFSET - float(slot) * EXTRA_SPACING
			if z <= STAND_BOWL_Z or z >= cam_z - 1.0:
				continue
			var crowded := false
			for other in benches:
				if absf(z - float(other)) < EXTRA_BENCH_CLEAR:
					crowded = true
					break
			if crowded:
				continue
			var which := (i * 2 + slot) % EXTRA_PATHS.size()
			var path := EXTRA_PATHS[which]
			spots.append({"z": z, "side": "left", "file": path, "bench_z": bench_z})
			spots.append({"z": z, "side": "right", "file": path, "bench_z": bench_z})
	return spots


func _layout_sideline_extras(span: float) -> void:
	if _extras == null:
		_extras = Node3D.new()
		_extras.name = "SidelineExtras"
		_world.add_child(_extras)
	for child in _extras.get_children():
		child.free()
	for spot in sideline_extra_placements(span):
		var path := str(spot["file"])
		if not ResourceLoader.exists(path):
			continue
		var texture := load(path) as Texture2D
		if texture == null:
			continue
		var which := EXTRA_PATHS.find(path)
		if which < 0:
			continue
		var lift := BENCH_FOOT_Y + (EXTRA_FOOT_ROWS[which] - EXTRA_CANVAS_H[which] * 0.5) * BENCH_PIXEL_SIZE
		var flip := str(spot["side"]) == "right"
		var x := BENCH_X if flip else -BENCH_X
		_add_sideline_extra(x, lift, float(spot["z"]), flip, texture)


func _add_sideline_extra(x: float, y: float, z: float, flip: bool, texture: Texture2D) -> void:
	var sprite := Sprite3D.new()
	sprite.name = "ExtraRight" if flip else "ExtraLeft"
	sprite.texture = texture
	sprite.billboard = BaseMaterial3D.BILLBOARD_FIXED_Y
	sprite.transparent = true
	sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
	sprite.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	sprite.pixel_size = BENCH_PIXEL_SIZE
	sprite.centered = true
	sprite.flip_h = flip
	sprite.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var paint := StandardMaterial3D.new()
	paint.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	paint.billboard_mode = BaseMaterial3D.BILLBOARD_FIXED_Y
	paint.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	paint.alpha_scissor_threshold = 0.45
	paint.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	paint.cull_mode = BaseMaterial3D.CULL_DISABLED
	paint.albedo_texture = texture
	sprite.material_override = paint
	sprite.position = Vector3(x, y, z)
	_extras.add_child(sprite)


static func stand_deck_rects(near_z: float, tiers: Array) -> Array:
	var rects: Array = []
	for i in tiers.size():
		var tier: Dictionary = tiers[i]
		var step: float = float(tier["step"])
		var y: float = float(tier["y1"])
		var out: float = step + STAND_ROOF_DEPTH
		if i + 1 < tiers.size():
			var above: Dictionary = tiers[i + 1]
			out = float(above["step"])
		var back_z: float = STAND_BOWL_Z - out
		rects.append({
			"side": "right",
			"tier": i,
			"x0": STAND_X + step,
			"x1": STAND_X + out,
			"z0": back_z,
			"z1": near_z,
			"y": y,
		})
		rects.append({
			"side": "left",
			"tier": i,
			"x0": -(STAND_X + out),
			"x1": -(STAND_X + step),
			"z0": back_z,
			"z1": near_z,
			"y": y,
		})
		rects.append({
			"side": "bowl",
			"tier": i,
			"x0": -(STAND_X + out),
			"x1": STAND_X + out,
			"z0": back_z,
			"z1": STAND_BOWL_Z - step,
			"y": y,
		})
	return rects


func deck_color() -> Color:
	if run != null and run.run_mode == "endless":
		return DECK_CASTLE
	return DECK_STADIUM


func _apply_deck_look() -> void:
	if _deck_mat == null:
		return
	var color := deck_color().srgb_to_linear()
	_deck_mat.set_shader_parameter("deck_color", Vector3(color.r, color.g, color.b))


func _paint_stand_decks(near_z: float) -> void:
	if _stand_decks == null:
		return
	stand_deck_list = stand_deck_rects(near_z, _stand_tiers())
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	for item in stand_deck_list:
		var deck: Dictionary = item
		_add_skirt_quad(tool, float(deck["x0"]), float(deck["x1"]), float(deck["z0"]), float(deck["z1"]), float(deck["y"]))
	_stand_decks.mesh = tool.commit()
	if _deck_mat == null:
		var shader := Shader.new()
		shader.code = "shader_type spatial;\nrender_mode unshaded, cull_disabled;\nuniform vec3 deck_color;\nuniform vec3 dusk_tint = vec3(1.0);\nvoid fragment() {\n\tALBEDO = deck_color * dusk_tint;\n}\n"
		_deck_mat = ShaderMaterial.new()
		_deck_mat.shader = shader
		_deck_mat.set_shader_parameter("dusk_tint", Vector3.ONE)
	_apply_deck_look()
	_stand_decks.material_override = _deck_mat
	stand_bounds["decks"] = stand_deck_list.size()


func _stand_tiers() -> Array:
	var upper_row := 183.0 / 512.0
	var middle_row := 305.0 / 512.0
	var upper_y := STAND_HEIGHT * (1.0 - upper_row)
	var middle_y := STAND_HEIGHT * (1.0 - middle_row)
	return [
		{"step": 0.0, "y0": 0.0, "y1": middle_y, "v_top": middle_row, "v_bottom": 1.0},
		{"step": STAND_TIER_STEP, "y0": middle_y, "y1": upper_y, "v_top": upper_row, "v_bottom": middle_row},
		{"step": STAND_TIER_STEP * 2.0, "y0": upper_y, "y1": STAND_HEIGHT, "v_top": 0.0, "v_bottom": upper_row},
	]


func _paint_stand(wall: MeshInstance3D, fixed: float, start: float, finish: float, pattern: Array[int], along_z: bool) -> void:
	var buckets: Array = [[], [], []]
	var near_end := maxf(start, finish)
	for tier in _stand_tiers():
		var step: float = float(tier["step"])
		var seg_start: float
		var seg_finish: float
		if along_z:
			seg_start = STAND_BOWL_Z - step
			seg_finish = near_end
		else:
			var extent := maxf(absf(start), absf(finish)) + step
			seg_start = -extent
			seg_finish = extent
		var cursor := seg_start
		var index := 0
		var span := seg_finish - seg_start
		if span < 0.0:
			cursor = seg_finish
			span = -span
		var origin := cursor
		while cursor < origin + span - 0.01:
			var nxt := minf(cursor + STAND_TILE, origin + span)
			var piece := nxt - cursor
			var which: int = pattern[index % pattern.size()]
			buckets[which].append({
				"at": cursor,
				"length": piece,
				"u": piece / STAND_TILE,
				"step": step,
				"y0": float(tier["y0"]),
				"y1": float(tier["y1"]),
				"v_top": float(tier["v_top"]),
				"v_bottom": float(tier["v_bottom"]),
			})
			cursor = nxt
			index += 1
	var mesh := ArrayMesh.new()
	var surface := 0
	for variant in 3:
		var tiles: Array = buckets[variant]
		if tiles.is_empty():
			continue
		var tool := SurfaceTool.new()
		tool.begin(Mesh.PRIMITIVE_TRIANGLES)
		for tile in tiles:
			var at: float = float(tile["at"])
			var length: float = float(tile["length"])
			var u: float = float(tile["u"])
			var y0: float = float(tile["y0"])
			var y1: float = float(tile["y1"])
			var v_top: float = float(tile["v_top"])
			var v_bottom: float = float(tile["v_bottom"])
			var step: float = float(tile["step"])
			if along_z:
				var inward := 1.0 if fixed < 0.0 else -1.0
				var outward := -1.0 if fixed < 0.0 else 1.0
				_add_stand_quad(tool, Vector3(fixed + outward * step, 0.0, at), Vector3(0, 0, 1), Vector3(inward, 0, 0), length, u, y0, y1, v_bottom, v_top)
			else:
				_add_stand_quad(tool, Vector3(at, 0.0, STAND_BOWL_Z - step), Vector3(1, 0, 0), Vector3(0, 0, 1), length, u, y0, y1, v_bottom, v_top)
		tool.commit(mesh)
		mesh.surface_set_material(surface, _stand_material(variant))
		surface += 1
	wall.mesh = mesh


func _add_stand_quad(tool: SurfaceTool, origin: Vector3, axis: Vector3, normal: Vector3, length: float, u_span: float, y0: float, y1: float, v_bottom: float, v_top: float) -> void:
	var end := origin + axis * length
	var points := [
		origin + Vector3(0, y0, 0),
		end + Vector3(0, y0, 0),
		end + Vector3(0, y1, 0),
		origin + Vector3(0, y1, 0),
	]
	var uvs := [Vector2(0, v_bottom), Vector2(u_span, v_bottom), Vector2(u_span, v_top), Vector2(0, v_top)]
	for index in [0, 1, 2, 0, 2, 3]:
		tool.set_normal(normal)
		tool.set_uv(uvs[index])
		tool.add_vertex(points[index])


func stand_pixel_is_architecture(color: Color) -> bool:
	var red := int(round(color.r * 255.0))
	var green := int(round(color.g * 255.0))
	var blue := int(round(color.b * 255.0))
	for rgb in STAND_ARCH_RGB:
		if red == rgb.x and green == rgb.y and blue == rgb.z:
			return true
	return false


func stand_pixel_shimmers(color: Color) -> bool:
	if stand_pixel_is_architecture(color):
		return false
	var peak := maxi(int(round(color.r * 255.0)), maxi(int(round(color.g * 255.0)), int(round(color.b * 255.0))))
	return peak >= STAND_DOT_MIN


func _stand_shader_code() -> String:
	var arch_tests := ""
	for rgb in STAND_ARCH_RGB:
		var encoded := Color(float(rgb.x) / 255.0, float(rgb.y) / 255.0, float(rgb.z) / 255.0)
		var linear := encoded.srgb_to_linear()
		arch_tests += "\tif (near_col(c, vec3(%s, %s, %s))) {\n\t\treturn true;\n\t}\n" % [String.num(linear.r, 6), String.num(linear.g, 6), String.num(linear.b, 6)]
	# 52/255, and the dark gap the dots leave behind, in the same space as the sample.
	var dot_min := Color(52.0 / 255.0, 0, 0).srgb_to_linear().r
	var gap := Color(26.0 / 255.0, 28.0 / 255.0, 33.0 / 255.0).srgb_to_linear()
	return "shader_type spatial;\nrender_mode unshaded, cull_disabled;\nuniform sampler2D stand_tex : source_color, filter_nearest, repeat_enable;\nuniform vec3 dusk_tint = vec3(1.0);\nuniform float shimmer_clock = -1.0;\nuniform vec3 crowd_gap = vec3(%s, %s, %s);\nvarying vec3 local_pos;\nvoid vertex() {\n\tlocal_pos = VERTEX;\n}\nbool near_col(vec3 c, vec3 target) {\n\tvec3 d = abs(c - target);\n\treturn max(d.r, max(d.g, d.b)) <= 0.004;\n}\nbool is_arch(vec3 c) {\n%s\treturn false;\n}\nbool arch_row(float row) {\n\treturn row < 3.0 || (row >= 12.0 && row < 16.0) || (row >= 152.0 && row < 160.0) || (row >= 163.0 && row < 183.0) || (row >= 186.0 && row < 189.0) || (row >= 293.0 && row < 308.0) || (row >= 458.0 && row < 470.0) || row >= 470.0;\n}\nbool is_fan(vec3 c, float row) {\n\tif (arch_row(row) || is_arch(c)) {\n\t\treturn false;\n\t}\n\treturn max(c.r, max(c.g, c.b)) >= %s;\n}\nfloat stand_hash(vec2 texel, vec2 cell) {\n\tvec2 p = texel + cell * vec2(19.0, 47.0);\n\treturn fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);\n}\nfloat bob_steps(vec2 texel, vec2 cell, float now) {\n\tfloat phase = stand_hash(texel, cell);\n\tfloat t = mod(now + phase * %s, %s);\n\tif (t >= %s) {\n\t\treturn 0.0;\n\t}\n\tfloat along = sin(t / %s * 3.14159265);\n\treturn floor(along * %s + 0.5);\n}\nvoid fragment() {\n\tvec3 home = texture(stand_tex, UV).rgb;\n\tfloat row = floor(UV.y * 512.0);\n\tvec3 color = home;\n\tif (!arch_row(row) && !is_arch(home)) {\n\t\tvec2 texel = vec2(floor(UV.x * 1024.0), row);\n\t\tvec2 cell = floor(local_pos.xz);\n\t\tfloat now = shimmer_clock >= 0.0 ? shimmer_clock : TIME;\n\t\tvec2 size = vec2(1024.0, 512.0);\n\t\tfloat mine = bob_steps(texel, cell, now);\n\t\tif (is_fan(home, row) && mine >= 1.0) {\n\t\t\tvec2 dest = vec2(texel.x, texel.y - mine);\n\t\t\tbool blocked = dest.y < 0.0;\n\t\t\tif (!blocked) {\n\t\t\t\tvec3 dest_col = texture(stand_tex, (dest + vec2(0.5)) / size).rgb;\n\t\t\t\tif (arch_row(dest.y) || is_arch(dest_col)) {\n\t\t\t\t\tblocked = true;\n\t\t\t\t}\n\t\t\t}\n\t\t\tif (!blocked) {\n\t\t\t\tcolor = crowd_gap;\n\t\t\t}\n\t\t}\n\t\tfor (int s = 1; s <= 2; s++) {\n\t\t\tvec2 src = vec2(texel.x, texel.y + float(s));\n\t\t\tif (src.y <= 511.0) {\n\t\t\t\tvec3 src_col = texture(stand_tex, (src + vec2(0.5)) / size).rgb;\n\t\t\t\tif (is_fan(src_col, src.y) && abs(bob_steps(src, cell, now) - float(s)) <= 0.1) {\n\t\t\t\t\tcolor = src_col;\n\t\t\t\t}\n\t\t\t}\n\t\t}\n\t}\n\tALBEDO = color * dusk_tint;\n}\n" % [String.num(gap.r, 6), String.num(gap.g, 6), String.num(gap.b, 6), arch_tests, String.num(dot_min, 6), String.num(STAND_BOB_CYCLE, 1), String.num(STAND_BOB_CYCLE, 1), String.num(STAND_BOB_SEC, 1), String.num(STAND_BOB_SEC, 1), String.num(STAND_BOB_PIXELS, 1)]


func _ensure_stand_shader() -> Shader:
	if _stand_shader != null:
		return _stand_shader
	_stand_shader = Shader.new()
	_stand_shader.code = _stand_shader_code()
	return _stand_shader


func _stand_material(variant: int) -> ShaderMaterial:
	var paint := ShaderMaterial.new()
	paint.set_meta("stand_variant", variant)
	_apply_stand_look(paint)
	paint.set_shader_parameter("dusk_tint", Vector3.ONE)
	_stand_mats.append(paint)
	return paint


func _apply_stand_look(paint: ShaderMaterial) -> void:
	var variant := clampi(int(paint.get_meta("stand_variant", 0)), 0, _STAND_PATHS.size() - 1)
	var castle := run.run_mode == "endless"
	var path := _CASTLE_STAND_PATHS[variant]
	var use_castle := castle and ResourceLoader.exists(path)
	if not use_castle:
		path = _STAND_PATHS[variant]
	paint.shader = _ensure_castle_stand_shader() if use_castle else _ensure_stand_shader()
	var texture := load(path) as Texture2D
	if texture != null:
		paint.set_shader_parameter("stand_tex", texture)


func _ensure_castle_stand_shader() -> Shader:
	if _castle_stand_shader != null:
		return _castle_stand_shader
	_castle_stand_shader = Shader.new()
	_castle_stand_shader.code = _castle_stand_shader_code()
	return _castle_stand_shader


func _castle_stand_shader_code() -> String:
	# Stone tops out near 155. Balcony crowd starts near 170. 160 keeps the stone still.
	var dot_min := Color(float(STAND_DOT_MIN) / 255.0, 0.0, 0.0).srgb_to_linear().r
	var gap := Color(48.0 / 255.0, 45.0 / 255.0, 41.0 / 255.0).srgb_to_linear()
	var lines := PackedStringArray()
	lines.append("shader_type spatial;")
	lines.append("render_mode unshaded, cull_disabled;")
	lines.append("uniform sampler2D stand_tex : source_color, filter_nearest, repeat_enable;")
	lines.append("uniform vec3 dusk_tint = vec3(1.0);")
	lines.append("uniform float shimmer_clock = -1.0;")
	lines.append("uniform vec3 crowd_gap = vec3(%s, %s, %s);" % [String.num(gap.r, 6), String.num(gap.g, 6), String.num(gap.b, 6)])
	lines.append("varying vec3 local_pos;")
	lines.append("void vertex() {")
	lines.append("\tlocal_pos = VERTEX;")
	lines.append("}")
	lines.append("float lin_to_srgb(float c) {")
	lines.append("\tif (c <= 0.0031308) {")
	lines.append("\t\treturn c * 12.92;")
	lines.append("\t}")
	lines.append("\treturn 1.055 * pow(max(c, 0.0), 1.0 / 2.4) - 0.055;")
	lines.append("}")
	lines.append("float srgb_luma(vec3 linear_rgb) {")
	lines.append("\tfloat r = lin_to_srgb(linear_rgb.r);")
	lines.append("\tfloat g = lin_to_srgb(linear_rgb.g);")
	lines.append("\tfloat b = lin_to_srgb(linear_rgb.b);")
	lines.append("\treturn dot(vec3(r, g, b), vec3(0.299, 0.587, 0.114)) * 255.0;")
	lines.append("}")
	lines.append("bool hard_row(float row) {")
	lines.append("\treturn row < 18.0 || row >= 459.0;")
	lines.append("}")
	lines.append("bool is_crowd(vec3 c, float row) {")
	lines.append("\tif (hard_row(row)) {")
	lines.append("\t\treturn false;")
	lines.append("\t}")
	lines.append("\treturn srgb_luma(c) >= 160.0;")
	lines.append("}")
	lines.append("bool is_recess(vec3 c) {")
	lines.append("\treturn max(c.r, max(c.g, c.b)) < %s;" % String.num(dot_min, 6))
	lines.append("}")
	lines.append("bool hop_lands(vec3 dest_col, float dest_row) {")
	lines.append("\tif (hard_row(dest_row)) {")
	lines.append("\t\treturn false;")
	lines.append("\t}")
	lines.append("\treturn is_recess(dest_col) || is_crowd(dest_col, dest_row);")
	lines.append("}")
	lines.append("float stand_hash(vec2 texel, vec2 cell) {")
	lines.append("\tvec2 p = texel + cell * vec2(19.0, 47.0);")
	lines.append("\treturn fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);")
	lines.append("}")
	lines.append("float bob_steps(vec2 texel, vec2 cell, float now) {")
	lines.append("\tfloat phase = stand_hash(texel, cell);")
	lines.append("\tfloat t = mod(now + phase * %s, %s);" % [String.num(STAND_BOB_CYCLE, 1), String.num(STAND_BOB_CYCLE, 1)])
	lines.append("\tif (t >= %s) {" % String.num(STAND_BOB_SEC, 1))
	lines.append("\t\treturn 0.0;")
	lines.append("\t}")
	lines.append("\tfloat along = sin(t / %s * 3.14159265);" % String.num(STAND_BOB_SEC, 1))
	lines.append("\treturn floor(along * %s + 0.5);" % String.num(STAND_BOB_PIXELS, 1))
	lines.append("}")
	lines.append("void fragment() {")
	lines.append("\tvec4 sampled = texture(stand_tex, UV);")
	lines.append("\tvec3 home = sampled.rgb;")
	lines.append("\tfloat row = floor(UV.y * 512.0);")
	lines.append("\tvec3 color = home;")
	lines.append("\tif (!hard_row(row)) {")
	lines.append("\t\tvec2 texel = vec2(floor(UV.x * 1024.0), row);")
	lines.append("\t\tvec2 cell = floor(local_pos.xz);")
	lines.append("\t\tfloat now = shimmer_clock >= 0.0 ? shimmer_clock : TIME;")
	lines.append("\t\tvec2 size = vec2(1024.0, 512.0);")
	lines.append("\t\tfloat mine = bob_steps(texel, cell, now);")
	lines.append("\t\tif (is_crowd(home, row) && mine >= 1.0) {")
	lines.append("\t\t\tvec2 dest = vec2(texel.x, texel.y - mine);")
	lines.append("\t\t\tbool blocked = dest.y < 0.0;")
	lines.append("\t\t\tif (!blocked) {")
	lines.append("\t\t\t\tvec3 dest_col = texture(stand_tex, (dest + vec2(0.5)) / size).rgb;")
	lines.append("\t\t\t\tif (!hop_lands(dest_col, dest.y)) {")
	lines.append("\t\t\t\t\tblocked = true;")
	lines.append("\t\t\t\t}")
	lines.append("\t\t\t}")
	lines.append("\t\t\tif (!blocked) {")
	lines.append("\t\t\t\tcolor = crowd_gap;")
	lines.append("\t\t\t}")
	lines.append("\t\t}")
	lines.append("\t\tfor (int s = 1; s <= 2; s++) {")
	lines.append("\t\t\tvec2 src = vec2(texel.x, texel.y + float(s));")
	lines.append("\t\t\tif (src.y <= 511.0) {")
	lines.append("\t\t\t\tvec3 src_col = texture(stand_tex, (src + vec2(0.5)) / size).rgb;")
	lines.append("\t\t\t\tif (is_crowd(src_col, src.y) && abs(bob_steps(src, cell, now) - float(s)) <= 0.1 && hop_lands(home, row)) {")
	lines.append("\t\t\t\t\tcolor = src_col;")
	lines.append("\t\t\t\t}")
	lines.append("\t\t\t}")
	lines.append("\t\t}")
	lines.append("\t}")
	lines.append("\tALBEDO = color * dusk_tint;")
	lines.append("\tALPHA = sampled.a;")
	lines.append("\tALPHA_SCISSOR_THRESHOLD = 0.5;")
	lines.append("}")
	return "\n".join(lines)


func _build_uprights() -> void:
	var yellow := Color(0.95, 0.82, 0.16)
	var crossbar_y := 3.33
	var upright_h := 10.0
	_post_l = _pole(Vector3(0.16, upright_h, 0.16), Vector3(0, crossbar_y + upright_h * 0.5, 0), yellow)
	_post_r = _pole(Vector3(0.16, upright_h, 0.16), Vector3(0, crossbar_y + upright_h * 0.5, 0), yellow)
	_crossbar = _pole(Vector3(1.0, 0.16, 0.16), Vector3(0, crossbar_y, 0), yellow)
	_goal_stem = _pole(Vector3(0.2, crossbar_y, 0.2), Vector3(0, crossbar_y * 0.5, 0), yellow)
	_fit_posts(KickConstants.POST_SEPARATION_YARDS)
	_bridge = _pole(Vector3(1.0, RunLogic.DRAW_BRIDGE_HEIGHT, RunLogic.DRAW_BRIDGE_DEPTH), Vector3(0.0, -1.0, RunLogic.DRAW_BRIDGE_FRONT_YARDS), DRAW_BRIDGE_SIDE)
	_bridge.name = "DrawBridge"
	_bridge.material_override = _bridge_material()
	_bridge.visible = false
	_build_ribbons()
	_build_ring()


func _build_ring() -> void:
	_ring = Sprite3D.new()
	_ring.name = "BonusRing"
	var tex := load(RING_PATH) as Texture2D
	_ring.texture = tex
	_ring.billboard = BaseMaterial3D.BILLBOARD_FIXED_Y
	_ring.transparent = true
	_ring.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
	_ring.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	_ring.pixel_size = RING_PIXEL
	_ring.centered = true
	_ring.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_ring.visible = false
	var paint := StandardMaterial3D.new()
	paint.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	paint.billboard_mode = BaseMaterial3D.BILLBOARD_FIXED_Y
	paint.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	paint.alpha_antialiasing_mode = BaseMaterial3D.ALPHA_ANTIALIASING_OFF
	paint.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	paint.cull_mode = BaseMaterial3D.CULL_DISABLED
	paint.albedo_texture = tex
	_ring.material_override = paint
	_ring.render_priority = 1
	_ring_glow = Sprite3D.new()
	_ring_glow.name = "BonusRingGlow"
	_ring_glow.texture = tex
	_ring_glow.billboard = BaseMaterial3D.BILLBOARD_FIXED_Y
	_ring_glow.transparent = true
	_ring_glow.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
	_ring_glow.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	_ring_glow.pixel_size = RING_PIXEL
	_ring_glow.centered = true
	_ring_glow.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_ring_glow.render_priority = 0
	_ring_glow.scale = Vector3(BONUS_RING_GLOW_SCALE, BONUS_RING_GLOW_SCALE, 1.0)
	_ring_glow.visible = false
	_ring_glow.material_override = paint.duplicate()
	_world.add_child(_ring_glow)
	_world.add_child(_ring)
	_inner_ring = Sprite3D.new()
	_inner_ring.name = "InnerRing"
	_inner_ring.texture = tex
	_inner_ring.billboard = BaseMaterial3D.BILLBOARD_FIXED_Y
	_inner_ring.transparent = true
	_inner_ring.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
	_inner_ring.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	_inner_ring.pixel_size = RING_PIXEL
	_inner_ring.centered = true
	_inner_ring.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_inner_ring.visible = false
	_inner_ring.modulate = KickConstants.INNER_RING_COLOR
	var cyan := paint.duplicate() as StandardMaterial3D
	cyan.vertex_color_use_as_albedo = true
	_inner_ring.material_override = cyan
	_world.add_child(_inner_ring)
	_build_inner_zone()


func _zone_material(color: Color, alpha: float) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	mat.billboard_mode = BaseMaterial3D.BILLBOARD_FIXED_Y
	mat.billboard_keep_scale = true
	mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
	mat.albedo_color = Color(color.r, color.g, color.b, alpha)
	mat.emission_enabled = true
	mat.emission = Color(color.r, color.g, color.b)
	mat.emission_energy_multiplier = 1.4
	return mat


func _zone_quad(node_name: String, mat: StandardMaterial3D) -> MeshInstance3D:
	var mesh := QuadMesh.new()
	mesh.orientation = PlaneMesh.FACE_Z
	mesh.size = Vector2(1.0, INNER_ZONE_TOP - INNER_ZONE_BOTTOM)
	var body := MeshInstance3D.new()
	body.name = node_name
	body.mesh = mesh
	body.material_override = mat
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return body


func _build_inner_zone() -> void:
	_inner_zone = Node3D.new()
	_inner_zone.name = "InnerZone"
	_inner_zone.visible = false
	_inner_zone_fill_mat = _zone_material(INNER_ZONE_GREEN, INNER_ZONE_FILL_ALPHA)
	_inner_zone_edge_mat = _zone_material(INNER_ZONE_GREEN, INNER_ZONE_EDGE_ALPHA)
	_inner_zone_fill = _zone_quad("InnerZoneFill", _inner_zone_fill_mat)
	_inner_zone_left = _zone_quad("InnerZoneLeft", _inner_zone_edge_mat)
	_inner_zone_right = _zone_quad("InnerZoneRight", _inner_zone_edge_mat)
	_inner_zone.add_child(_inner_zone_fill)
	_inner_zone.add_child(_inner_zone_left)
	_inner_zone.add_child(_inner_zone_right)
	_world.add_child(_inner_zone)


func _paint_inner_zone(color: Color, fill_alpha: float, edge_alpha: float) -> void:
	_inner_zone_fill_mat.albedo_color = Color(color.r, color.g, color.b, fill_alpha)
	_inner_zone_fill_mat.emission = Color(color.r, color.g, color.b)
	_inner_zone_edge_mat.albedo_color = Color(color.r, color.g, color.b, edge_alpha)
	_inner_zone_edge_mat.emission = Color(color.r, color.g, color.b)


func _size_inner_zone(radius: float) -> void:
	var height := INNER_ZONE_TOP - INNER_ZONE_BOTTOM
	var width := 2.0 * radius
	var fill_mesh := _inner_zone_fill.mesh as QuadMesh
	var left_mesh := _inner_zone_left.mesh as QuadMesh
	var right_mesh := _inner_zone_right.mesh as QuadMesh
	fill_mesh.size = Vector2(width, height)
	left_mesh.size = Vector2(INNER_ZONE_EDGE, height)
	right_mesh.size = Vector2(INNER_ZONE_EDGE, height)
	_inner_zone_left.position = Vector3(-width * 0.5, 0.0, 0.0)
	_inner_zone_right.position = Vector3(width * 0.5, 0.0, 0.0)


func bonus_glow_alpha(msec: float) -> float:
	var wave := 0.5 + 0.5 * sin(msec * 0.001 * TAU / BONUS_RING_GLOW_PERIOD)
	return lerpf(BONUS_RING_GLOW_ALPHA_MIN, BONUS_RING_GLOW_ALPHA_MAX, wave)


func _sync_bonus_glow() -> void:
	if _ring_glow == null or _ring == null:
		return
	_ring_glow.visible = _ring.visible
	if not _ring.visible:
		return
	_ring_glow.position = _ring.position
	var pulse := bonus_glow_alpha(float(Time.get_ticks_msec()))
	var fade := 1.0
	var grown := 1.0
	if _ring_pop >= 0.0:
		grown = _ring.scale.x
		fade = _ring.modulate.a
	_ring_glow.scale = Vector3(grown * BONUS_RING_GLOW_SCALE, grown * BONUS_RING_GLOW_SCALE, 1.0)
	_ring_glow.modulate = Color(BONUS_RING_GLOW_COLOR.r, BONUS_RING_GLOW_COLOR.g, BONUS_RING_GLOW_COLOR.b, pulse * fade)


func _place_ring() -> void:
	if _ring == null:
		return
	if logic.phase == KickLogic.Phase.AIMING:
		_ring_pop = -1.0
		_ring.scale = Vector3.ONE
		_ring.modulate = Color.WHITE
		if not run.ring_showing():
			_ring.visible = false
			logic.ring_active = false
			_sync_bonus_glow()
			return
		var place: Dictionary = run.ring_place(logic.kick_distance, logic.start_lateral_yards, run.post_half_gap(), logic.aim_cap_degrees())
		logic.ring_active = true
		logic.ring_center = float(place["x"])
		# The painted hoop sits 4 px left and 4 px above the canvas center.
		var nudge := 4.0 * RING_PIXEL
		_ring.position = Vector3(logic.ring_center + nudge, RING_CENTER_Y - nudge, 0.0)
		_ring.visible = true
		_sync_bonus_glow()
		return
	if not logic.ring_active or _ring_pop >= RING_POP_SEC:
		_ring.visible = false
		_sync_bonus_glow()
		return
	var arrived := logic.reached_uprights and logic.ball_forward_yards + 0.05 >= logic.kick_distance
	if logic.result_text == "BONUS RING" and arrived and _ring_pop < 0.0:
		_ring_pop = 0.0
	_ring.visible = true
	_sync_bonus_glow()


func _inner_ring_phase() -> bool:
	if run.practicing:
		return false
	var phase := logic.phase
	return phase == KickLogic.Phase.AIMING or phase == KickLogic.Phase.POWER or phase == KickLogic.Phase.ACCURACY or phase == KickLogic.Phase.FLIGHT or phase == KickLogic.Phase.RESULT


func _place_inner_ring() -> void:
	if not _inner_ring_phase():
		if _inner_ring != null:
			_inner_ring.visible = false
		if _inner_zone != null:
			_inner_zone.visible = false
		logic.inner_ring_armed = false
		return
	var slide := RunLogic.post_slide(_twist_time) if _posts_sliding() else 0.0
	var place: Dictionary = run.inner_ring_place(run.post_half_gap())
	var radius := float(place["radius"])
	var x_rel := float(place["x_rel"])
	logic.inner_ring_armed = true
	logic.inner_ring_x = x_rel
	logic.inner_ring_radius = radius
	if _inner_ring != null:
		_inner_ring.visible = false
	if _inner_zone == null:
		return
	if logic.phase == KickLogic.Phase.AIMING:
		_inner_pop = -1.0
		_inner_zone.scale = Vector3.ONE
	var arrived := logic.reached_uprights and logic.ball_forward_yards + 0.05 >= logic.kick_distance
	if logic.inner_ring_hit and arrived and _inner_pop < 0.0 and logic.phase == KickLogic.Phase.RESULT:
		_inner_pop = 0.0
	if _inner_pop >= RING_POP_SEC:
		_inner_zone.visible = false
		return
	var center_y := (INNER_ZONE_BOTTOM + INNER_ZONE_TOP) * 0.5
	_inner_zone.position = Vector3(slide + float(run.post_shift_yards()) + x_rel, center_y, 0.12)
	_size_inner_zone(radius)
	var color := INNER_ZONE_GREEN
	var pulse := 1.0
	if _inner_pop < 0.0 and run.on_fire():
		color = INNER_ZONE_FIRE
		pulse = 0.875 + 0.125 * sin(float(Time.get_ticks_msec()) * 0.004)
	elif _inner_pop < 0.0:
		color = INNER_ZONE_GREEN
	elif run.on_fire():
		color = INNER_ZONE_FIRE
	var fade := 1.0
	if _inner_pop >= 0.0:
		fade = clampf(1.0 - _inner_pop / RING_POP_SEC, 0.0, 1.0)
	_paint_inner_zone(color, INNER_ZONE_FILL_ALPHA * pulse * fade, INNER_ZONE_EDGE_ALPHA * pulse * fade)
	_inner_zone.visible = true


func lights_roof_y() -> float:
	if _camera == null:
		return 150.0
	var roof := Vector3(0.0, STAND_HEIGHT, STAND_BOWL_Z - 2.0 * STAND_TIER_STEP)
	if _camera.is_position_behind(roof):
		return 150.0
	return _camera.unproject_position(roof).y


func lights_show() -> bool:
	# On for the whole Under the Lights kick, including the result stamp.
	# Off on the offer, the shop, practice, and every other kick.
	if not run.lights_active():
		return false
	if run.awaiting_offer or run.awaiting_shop:
		return false
	if run.phase != RunLogic.Phase.PLAYING:
		return false
	return true


func beam_breath(time: float) -> float:
	return 1.0 + BEAM_BREATH * sin(time * TAU / BEAM_BREATH_SEC)


func beam_alpha_at(height_ratio: float, breath: float = 1.0) -> float:
	var along := clampf(height_ratio, 0.0, 1.0)
	return BEAM_PEAK * breath * pow(along, BEAM_FADE_POW)


func _pulse_floodlights() -> void:
	if _floods == null:
		return
	var hot := lights_show()
	var wave := 0.5 + 0.5 * sin(glare_time * TAU / BEAM_BREATH_SEC)
	for child in _floods.get_children():
		var sprite := child as Sprite3D
		if sprite == null:
			continue
		if not hot:
			sprite.modulate = Color.WHITE
			continue
		var glow := lerpf(1.05, 1.75, wave)
		sprite.modulate = Color(1.0, 0.94, 0.78) * glow
	_pulse_beams()


func _apply_lights_look() -> void:
	var on := lights_show()
	var span := _field_distance if _field_distance > 0.0 else logic.kick_distance
	_layout_light_beams(span)
	if _beams != null:
		_beams.visible = on
	var sky := Color.WHITE
	var stands := Color.WHITE
	# Endless keeps the night painting. Under the Lights does not dusk-tint it.
	if on and run.run_mode != "endless":
		sky = DUSK_SKY
		stands = DUSK_STAND
	if _sky_mat != null:
		_sky_mat.set_shader_parameter("dusk_tint", Vector3(sky.r, sky.g, sky.b))
	for paint in _stand_mats:
		paint.set_shader_parameter("dusk_tint", Vector3(stands.r, stands.g, stands.b))
	if _deck_mat != null:
		_deck_mat.set_shader_parameter("dusk_tint", Vector3(stands.r, stands.g, stands.b))
	if _skirt_mat != null:
		var edge := _skirt_edge_color()
		_skirt_mat.set_shader_parameter("edge_color", Vector3(edge.r, edge.g, edge.b))
	var shown := 0
	if on and _beams != null:
		for child in _beams.get_children():
			if str(child.name).begins_with("Beam"):
				shown += 1
	lights_look = {
		"on": on,
		"beams": shown,
		"sky": sky,
		"stands": stands,
		"breath_sec": BEAM_BREATH_SEC,
		"peak": BEAM_PEAK,
		"pool": BEAM_POOL,
	}
	_pulse_floodlights()


func _ensure_beam_materials() -> void:
	if _beam_mat != null and _pool_mat != null:
		return
	var beam_shader := Shader.new()
	beam_shader.code = "shader_type spatial;\nrender_mode unshaded, blend_add, cull_disabled, depth_draw_never, shadows_disabled, fog_disabled;\nuniform float peak = 0.30;\nuniform float breath = 1.0;\nuniform float fade_pow = 1.35;\nuniform vec3 warm = vec3(1.0, 0.95, 0.82);\nvoid fragment() {\n\tfloat along = pow(clamp(UV.y, 0.0, 1.0), fade_pow);\n\tfloat span = abs(UV.x * 2.0 - 1.0);\n\tfloat edge = 1.0 - smoothstep(0.08, 1.0, span);\n\tALBEDO = warm;\n\tALPHA = peak * breath * along * edge;\n}\n"
	_beam_mat = ShaderMaterial.new()
	_beam_mat.shader = beam_shader
	_beam_mat.render_priority = -8
	_beam_mat.set_shader_parameter("peak", BEAM_PEAK)
	# The mesh fades along the shaft (1 at the lamp, 0 at the grass). A gentler
	# power keeps the middle of that cone readable. beam_alpha_at still uses
	# BEAM_FADE_POW for the height cap.
	_beam_mat.set_shader_parameter("fade_pow", 0.8)
	_beam_mat.set_shader_parameter("breath", 1.0)
	var pool_shader := Shader.new()
	pool_shader.code = "shader_type spatial;\nrender_mode unshaded, blend_add, cull_disabled, depth_draw_never, shadows_disabled, fog_disabled;\nuniform float peak = 0.15;\nuniform float breath = 1.0;\nuniform vec3 warm = vec3(1.0, 0.95, 0.82);\nvoid fragment() {\n\tvec2 p = UV * 2.0 - 1.0;\n\tfloat soft = smoothstep(1.0, 0.15, dot(p, p));\n\tALBEDO = warm;\n\tALPHA = peak * breath * soft;\n}\n"
	_pool_mat = ShaderMaterial.new()
	_pool_mat.shader = pool_shader
	_pool_mat.render_priority = -6
	_pool_mat.set_shader_parameter("peak", BEAM_POOL)
	_pool_mat.set_shader_parameter("breath", 1.0)
	var glare_shader := Shader.new()
	glare_shader.code = "shader_type spatial;\nrender_mode unshaded, blend_add, cull_disabled, depth_draw_never, shadows_disabled, fog_disabled;\nuniform float peak = 0.40;\nuniform float breath = 1.0;\nuniform vec3 warm = vec3(1.0, 0.96, 0.86);\nvoid fragment() {\n\tvec2 p = UV * 2.0 - 1.0;\n\tfloat soft = smoothstep(1.0, 0.2, dot(p, p));\n\tALBEDO = warm;\n\tALPHA = peak * breath * soft;\n}\n"
	_glare_mat = ShaderMaterial.new()
	_glare_mat.shader = glare_shader
	_glare_mat.render_priority = -7
	_glare_mat.set_shader_parameter("peak", GLARE_PEAK)
	_glare_mat.set_shader_parameter("breath", 1.0)


func _pulse_beams() -> void:
	if _beam_mat == null or _pool_mat == null:
		return
	var scale := 1.0
	if lights_show():
		scale = beam_breath(glare_time)
	_beam_mat.set_shader_parameter("breath", scale)
	_pool_mat.set_shader_parameter("breath", scale)
	if _glare_mat != null:
		_glare_mat.set_shader_parameter("breath", scale)


func light_beam_plan(span: float, tee: Vector3) -> Array:
	var chosen := _choose_beam_towers(_beam_tower_list(span), tee.z)
	var beams: Array = []
	for index in chosen.size():
		beams.append(_beam_from_tower(chosen[index], span, tee, index))
	return beams


func _beam_tower_list(span: float) -> Array:
	var plan := floodlight_plan(span)
	var towers: Array = []
	var side_x := float(plan["side_x"])
	var left_z: PackedFloat32Array = plan["left_z"]
	var right_z: PackedFloat32Array = plan["right_z"]
	for z in left_z:
		towers.append({"x": -side_x, "z": float(z), "end": false})
	for z in right_z:
		towers.append({"x": side_x, "z": float(z), "end": false})
	towers.append({"x": 0.0, "z": float(plan["end_z"]), "end": true})
	return towers


func _choose_beam_towers(towers: Array, tee_z: float) -> Array:
	# Closest banks to the kicker first. The end-zone bank always stays, so a
	# long kick still gets a shaft from behind the posts even when that lamp
	# is a speck at the far end of the frame.
	var sides: Array = []
	var ends: Array = []
	for tower in towers:
		if bool(tower["end"]):
			ends.append(tower)
		else:
			sides.append(tower)
	var ranked: Array = []
	for tower in sides:
		var placed := false
		var gap := absf(float(tower["z"]) - tee_z)
		for index in ranked.size():
			var other := absf(float(ranked[index]["z"]) - tee_z)
			var closer := gap < other - 0.001
			var tied_nearer := absf(gap - other) <= 0.001 and float(tower["z"]) > float(ranked[index]["z"])
			if closer or tied_nearer:
				ranked.insert(index, tower)
				placed = true
				break
		if not placed:
			ranked.append(tower)
	# Four nearest banks plus the end-zone bank. More than that stacks into a white disc.
	var budget := mini(4, BEAM_MAX - ends.size())
	if budget < 1:
		budget = 1
	var picked: Array = []
	for i in mini(budget, ranked.size()):
		picked.append(ranked[i])
	return picked + ends


func _lamp_position(x: float, z: float, end_zone: bool) -> Vector3:
	if end_zone:
		var pixel := LIGHT_END_PIXEL
		var center_y := (LAMP_END_FOOT - LAMP_END_CANVAS * 0.5) * pixel
		var lamp_y := center_y + (LAMP_END_CANVAS * 0.5 - LAMP_END_ROW) * pixel
		return Vector3(x, lamp_y, z)
	var pixel := LIGHT_SIDE_PIXEL
	var center_y := (LAMP_SIDE_FOOT - LAMP_SIDE_CANVAS * 0.5) * pixel + LIGHT_SIDE_LIFT
	var lamp_y := center_y + (LAMP_SIDE_CANVAS * 0.5 - LAMP_SIDE_ROW) * pixel
	return Vector3(x, lamp_y, z)


func _aim_landing(tower: Dictionary, tee: Vector3, slot: int) -> Vector3:
	# Every landing stays inside a few yards of the tee. The offsets keep the
	# pools from stacking on one pixel, and they follow the hash.
	if bool(tower["end"]):
		return Vector3(tee.x, 0.0, tee.z + 1.8)
	var side := signf(float(tower["x"]))
	if side == 0.0:
		side = 1.0
	var dx := side * (1.05 + float(slot % 2) * 0.7)
	var dz := 0.9 + float(slot % 3) * 0.45
	var offset := Vector2(dx, dz)
	if offset.length() > 2.9:
		offset = offset.normalized() * 2.9
	return Vector3(tee.x + offset.x, 0.0, tee.z + offset.y)


func _lamp_faces_camera(origin: Vector3, end_zone: bool, cam: Vector3) -> bool:
	var forward := Vector3(0.0, -0.15, 1.0)
	if not end_zone:
		var side := signf(origin.x)
		if side == 0.0:
			side = 1.0
		forward = Vector3(-side, -0.2, 0.45)
	forward = forward.normalized()
	var to_cam := cam - origin
	if to_cam.length_squared() < 0.01:
		return false
	return forward.dot(to_cam.normalized()) > 0.25


func glare_alpha_at(dist: float, breath: float = 1.0) -> float:
	var t := clampf(dist / GLARE_RADIUS, 0.0, 1.0)
	var soft := 1.0 - smoothstep(0.2, 1.0, t)
	return GLARE_PEAK * breath * soft


func _beam_from_tower(tower: Dictionary, span: float, tee: Vector3, slot: int) -> Dictionary:
	var x := float(tower["x"])
	var z := float(tower["z"])
	var end := bool(tower["end"])
	var origin := _lamp_position(x, z, end)
	var landing := _aim_landing(tower, tee, slot)
	landing.z = clampf(landing.z, 0.5, maxf(span + 3.0, 4.0))
	var grass := Vector3(landing.x, 0.12, landing.z)
	# Eight short rings. One long ribbon lets the near grass vertex own every
	# pixel, so the bright lamp end never shows. B5D's wide bright hold sat up
	# by the camera and read as a searchlight; this cone opens as it drops.
	var count := 8
	var points := PackedVector3Array()
	var widths := PackedFloat32Array()
	var fades := PackedFloat32Array()
	for i in count:
		var t := float(i) / float(count - 1)
		var at := origin.lerp(grass, t)
		at.y = lerpf(origin.y, grass.y, pow(t, 0.55))
		if i > 0 and at.y > points[i - 1].y - 0.12:
			at.y = points[i - 1].y - 0.2
		points.append(at)
		widths.append(lerpf(1.45, 6.4, t))
		fades.append(1.0 - t)
	var cam: Vector3 = camera_rig(span, tee.x)["position"]
	return {
		"end": end,
		"tower_x": x,
		"tower_z": z,
		"origin": origin,
		"landing": landing,
		"glare": _lamp_faces_camera(origin, end, cam),
		"points": points,
		"widths": widths,
		"fades": fades,
	}


func _layout_light_beams(span: float) -> void:
	if span <= 0.0:
		return
	var tee := _tee_position()
	# Same distance with a new hash, or a retry, still has to re-aim.
	if _beams != null and is_equal_approx(_beam_span, span) and is_equal_approx(_beam_tee_x, tee.x) and is_equal_approx(_beam_tee_z, tee.z) and _beams.get_child_count() > 0:
		return
	_beam_span = span
	_beam_tee_x = tee.x
	_beam_tee_z = tee.z
	if _beams == null:
		_beams = Node3D.new()
		_beams.name = "LightBeams"
		_world.add_child(_beams)
	for child in _beams.get_children():
		_beams.remove_child(child)
		child.free()
	_ensure_beam_materials()
	var cam: Vector3 = camera_rig(span, tee.x)["position"]
	var index := 0
	for item in light_beam_plan(span, tee):
		var beam := MeshInstance3D.new()
		beam.name = "BeamEnd%d" % index if bool(item["end"]) else "BeamSide%d" % index
		var points: PackedVector3Array = item["points"]
		var widths: PackedFloat32Array = item["widths"]
		var fades: PackedFloat32Array = item["fades"]
		beam.mesh = _beam_mesh(points, widths, fades, cam)
		beam.material_override = _beam_mat
		beam.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		beam.gi_mode = GeometryInstance3D.GI_MODE_DISABLED
		_beams.add_child(beam)
		var landing: Vector3 = item["landing"]
		var pool := MeshInstance3D.new()
		pool.name = "Pool%d" % index
		index += 1
		# The pool is the wide end of this shaft.
		var foot := float(widths[widths.size() - 1])
		pool.mesh = _pool_mesh(foot * 0.5, foot * 0.42)
		pool.material_override = _pool_mat
		pool.position = Vector3(landing.x, 0.04, landing.z)
		pool.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		pool.gi_mode = GeometryInstance3D.GI_MODE_DISABLED
		_beams.add_child(pool)
		if bool(item["glare"]):
			var origin: Vector3 = item["origin"]
			var glare := MeshInstance3D.new()
			glare.name = "Glare%d" % (index - 1)
			glare.mesh = _glare_mesh(cam, origin, GLARE_RADIUS)
			glare.material_override = _glare_mat
			glare.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			glare.gi_mode = GeometryInstance3D.GI_MODE_DISABLED
			_beams.add_child(glare)


func _beam_mesh(points: PackedVector3Array, widths: PackedFloat32Array, fades: PackedFloat32Array, cam: Vector3) -> ArrayMesh:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	# One ribbon faces the camera so the cone has area. The other crosses it for thickness.
	_beam_ribbon(tool, points, widths, fades, cam, false)
	_beam_ribbon(tool, points, widths, fades, cam, true)
	return tool.commit()


func _beam_ribbon(tool: SurfaceTool, points: PackedVector3Array, widths: PackedFloat32Array, fades: PackedFloat32Array, cam: Vector3, crossed: bool) -> void:
	var rings: Array = []
	for i in points.size():
		var forward := Vector3.DOWN
		if i < points.size() - 1:
			forward = points[i + 1] - points[i]
		else:
			forward = points[i] - points[i - 1]
		if forward.length_squared() < 0.0001:
			forward = Vector3.DOWN
		forward = forward.normalized()
		var to_cam := cam - points[i]
		# Spread the shaft sideways. A tilted width dumps the cone into the ground
		# and the beam vanishes into a line.
		var axis := forward.cross(to_cam)
		axis.y = 0.0
		if axis.length_squared() < 0.0004:
			var flat := Vector3(forward.x, 0.0, forward.z)
			if flat.length_squared() < 0.0004:
				flat = Vector3.FORWARD
			axis = Vector3(-flat.z, 0.0, flat.x)
		axis = axis.normalized()
		if crossed:
			axis = forward.cross(axis).normalized()
		var along := clampf(fades[mini(i, fades.size() - 1)], 0.0, 1.0)
		var half := float(widths[mini(i, widths.size() - 1)]) * 0.5
		var row: Array = []
		for column in 5:
			var u := float(column) / 4.0
			row.append({"at": points[i] + axis * lerpf(-half, half, u), "uv": Vector2(u, along)})
		rings.append(row)
	for i in rings.size() - 1:
		var above: Array = rings[i]
		var below: Array = rings[i + 1]
		for column in 4:
			_beam_vertex(tool, above[column])
			_beam_vertex(tool, above[column + 1])
			_beam_vertex(tool, below[column + 1])
			_beam_vertex(tool, above[column])
			_beam_vertex(tool, below[column + 1])
			_beam_vertex(tool, below[column])


func _beam_vertex(tool: SurfaceTool, corner: Dictionary) -> void:
	tool.set_uv(corner["uv"])
	tool.add_vertex(corner["at"])


func _glare_mesh(cam: Vector3, origin: Vector3, radius: float) -> ArrayMesh:
	# A small star on the lamp head. Four thin rays, not a disc the size of the field.
	var to_cam := cam - origin
	if to_cam.length_squared() < 0.01:
		to_cam = Vector3(0.0, 0.0, 1.0)
	var normal := to_cam.normalized()
	var up := Vector3.UP
	if absf(normal.dot(up)) > 0.92:
		up = Vector3.RIGHT
	var right := up.cross(normal).normalized()
	var cam_up := normal.cross(right).normalized()
	var center := origin + normal * 0.2
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	var thick := radius * 0.16
	for ray in 8:
		var ang := float(ray) * TAU / 8.0
		var tip := right * cos(ang) + cam_up * sin(ang)
		var side := (right * -sin(ang) + cam_up * cos(ang)) * thick
		var corners := [
			{"at": center, "uv": Vector2(0.5, 0.5)},
			{"at": center + side, "uv": Vector2(0.5, 0.72)},
			{"at": center + tip * radius, "uv": Vector2(0.5, 1.0)},
			{"at": center - side, "uv": Vector2(0.5, 0.72)},
		]
		for index in [0, 1, 2, 0, 2, 3]:
			_beam_vertex(tool, corners[index])
	return tool.commit()


func _pool_mesh(half_x: float, half_z: float) -> ArrayMesh:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	var corners := [
		{"at": Vector3(-half_x, 0.0, -half_z), "uv": Vector2(0, 0)},
		{"at": Vector3(half_x, 0.0, -half_z), "uv": Vector2(1, 0)},
		{"at": Vector3(half_x, 0.0, half_z), "uv": Vector2(1, 1)},
		{"at": Vector3(-half_x, 0.0, half_z), "uv": Vector2(0, 1)},
	]
	for index in [0, 1, 2, 0, 2, 3]:
		_beam_vertex(tool, corners[index])
	return tool.commit()


func _tick_ring(delta: float) -> void:
	_tick_one_ring(_ring, delta, false)
	if _inner_pop < 0.0 or _inner_pop >= RING_POP_SEC:
		return
	_inner_pop += delta


func _tick_one_ring(sprite: Sprite3D, delta: float, inner: bool) -> void:
	var age := _inner_pop if inner else _ring_pop
	if sprite == null or age < 0.0 or age >= RING_POP_SEC:
		return
	age += delta
	if inner:
		_inner_pop = age
	else:
		_ring_pop = age
	var t := clampf(age / RING_POP_SEC, 0.0, 1.0)
	var grown := lerpf(1.0, 1.2, t)
	sprite.scale = Vector3(grown, grown, 1.0)
	sprite.modulate.a = 1.0 - t
	if t >= 1.0:
		sprite.visible = false
	if not inner:
		_sync_bonus_glow()


func _build_ribbons() -> void:
	_ribbon_l = _make_ribbon("RibbonLeft")
	_ribbon_r = _make_ribbon("RibbonRight")


func _make_ribbon(node_name: String) -> MeshInstance3D:
	var body := MeshInstance3D.new()
	body.name = node_name
	var mesh := BoxMesh.new()
	mesh.size = Vector3(0.11, 1.17, 0.02)
	body.mesh = mesh
	var paint := _mat(Color(1.0, 0.08, 0.06), 0.55)
	paint.emission_enabled = true
	paint.emission = Color(0.9, 0.04, 0.03)
	body.material_override = paint
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_world.add_child(body)
	return body


func ribbon_state() -> Dictionary:
	var mph := logic.effective_wind_mph()
	var band := KickLogic.ribbon_band(mph)
	return {
		"mph": mph,
		"band": band,
		"lean": KickLogic.ribbon_lean_degrees(band),
		"blow": KickLogic.ribbon_blow(logic.wind_direction),
	}


func _place_ribbons() -> void:
	if _ribbon_l == null or _ribbon_r == null or _post_l == null or _post_r == null:
		return
	var info := ribbon_state()
	var lean := float(info["lean"])
	if lean > 0.0:
		lean += sin(_ribbon_time * 2.4) * 3.0
	var blow: Vector3 = info["blow"]
	var rig := camera_rig(logic.kick_distance, logic.start_lateral_yards)
	var pole := live_post_pole()
	# True ribbons are 4 by 42 inches. Past a normal kick that width is a pixel,
	# so they thicken with the posts and stay a streamer on the upright.
	var width := maxf(0.42, pole * 0.9)
	var length := maxf(1.17, pole * 2.4)
	var thick := maxf(0.06, pole * 0.22)
	_pose_ribbon(_ribbon_l, _post_l.position.x, lean, blow, width, length, thick)
	_pose_ribbon(_ribbon_r, _post_r.position.x, lean, blow, width, length, thick)


func _pose_ribbon(body: MeshInstance3D, x: float, lean: float, blow: Vector3, width: float, length: float, thick: float) -> void:
	var mesh := body.mesh as BoxMesh
	if mesh != null:
		mesh.size = Vector3(width, length, thick)
	var hang := Vector3.DOWN
	if lean > 0.5 and blow.length_squared() > 0.0001:
		var axis := Vector3.DOWN.cross(blow.normalized())
		if axis.length_squared() > 0.0001:
			hang = Vector3.DOWN.rotated(axis.normalized(), deg_to_rad(lean))
	var y_axis := hang.normalized()
	var x_axis := y_axis.cross(Vector3.FORWARD)
	if x_axis.length_squared() < 0.0001:
		x_axis = Vector3.RIGHT
	x_axis = x_axis.normalized()
	var z_axis := x_axis.cross(y_axis).normalized()
	body.basis = Basis(x_axis, y_axis, z_axis)
	var outward := -1.0 if x < 0.0 else 1.0
	body.position = Vector3(x + outward * width * 0.45, _POST_TOP_Y, 0.2) + y_axis * (length * 0.5)


func _pole(size: Vector3, pos: Vector3, color: Color) -> MeshInstance3D:
	var body := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	body.mesh = mesh
	body.position = pos
	body.material_override = _mat(color, 0.55)
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_world.add_child(body)
	return body


func _shown_camera() -> Dictionary:
	_update_cam_weight()
	var rig := camera_rig(logic.kick_distance, logic.start_lateral_yards)
	var chase := _ball_cam_pose()
	if _cam_hold_on and logic.phase == KickLogic.Phase.RESULT:
		chase = _cam_hold
	var rig_pos: Vector3 = rig["position"]
	var chase_pos: Vector3 = chase["position"]
	var at := rig_pos.lerp(chase_pos, cam_w)
	var fov := lerpf(float(rig["fov"]), float(chase["fov"]), cam_w)
	return {"z": at.z, "fov": fov}


func live_post_pole() -> float:
	if logic.kick_distance <= 75.0:
		return 0.16
	var shown := _shown_camera()
	var dist_to_posts := absf(float(shown["z"]))
	var fov := float(shown["fov"])
	var h_fov := 2.0 * atan(tan(deg_to_rad(fov) * 0.5) * KickConstants.WINDOW_WIDTH / KickConstants.WINDOW_HEIGHT)
	var pole := maxf(0.16, 4.0 * h_fov * dist_to_posts / KickConstants.WINDOW_WIDTH)
	return minf(pole, KickConstants.POST_SEPARATION_YARDS * 0.28)


func _fit_posts(width: float) -> void:
	var half := width * 0.5
	var thick := live_post_pole()
	if _post_l != null:
		_post_l.position.x = -half
		var mesh := _post_l.mesh as BoxMesh
		if mesh != null:
			mesh.size.x = thick
			mesh.size.z = thick
	if _post_r != null:
		_post_r.position.x = half
		var mesh := _post_r.mesh as BoxMesh
		if mesh != null:
			mesh.size.x = thick
			mesh.size.z = thick
	if _crossbar != null:
		var mesh := _crossbar.mesh as BoxMesh
		if mesh != null:
			mesh.size.x = width
			mesh.size.y = maxf(0.16, thick * 0.45)
			mesh.size.z = thick


func _build_ball() -> void:
	var shadow_mesh := CylinderMesh.new()
	shadow_mesh.top_radius = 0.28
	shadow_mesh.bottom_radius = 0.28
	shadow_mesh.height = 0.02
	_shadow = MeshInstance3D.new()
	_shadow.mesh = shadow_mesh
	_shadow_mat = _mat(Color(0.02, 0.05, 0.02), 1.0)
	_shadow_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_shadow_mat.albedo_color.a = BALL_SHADOW_TEE_ALPHA
	_shadow.material_override = _shadow_mat
	_shadow.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_world.add_child(_shadow)
	_ball_edge = Sprite3D.new()
	_style_sprite(_ball_edge, BALL_TEE_HEIGHT_YD)
	_ball_edge.billboard = BaseMaterial3D.BILLBOARD_DISABLED
	_ball_edge.visible = false
	_world.add_child(_ball_edge)
	_ball = Sprite3D.new()
	_style_sprite(_ball, BALL_TEE_HEIGHT_YD)
	_ball.billboard = BaseMaterial3D.BILLBOARD_DISABLED
	_fit_sprite(_ball, "res://art/field/football.png")
	_world.add_child(_ball)
	_build_embers()
	var tee_mesh := CylinderMesh.new()
	tee_mesh.top_radius = 0.02
	tee_mesh.bottom_radius = 0.09
	tee_mesh.height = 0.16
	_tee = MeshInstance3D.new()
	_tee.mesh = tee_mesh
	_tee.material_override = _mat(Color(0.95, 0.42, 0.12), 0.7)
	_world.add_child(_tee)
	_arrow = MeshInstance3D.new()
	_arrow.name = "AimCone"
	var gel := StandardMaterial3D.new()
	gel.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	gel.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	gel.vertex_color_use_as_albedo = true
	gel.albedo_color = Color.WHITE
	gel.cull_mode = BaseMaterial3D.CULL_DISABLED
	gel.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
	gel.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	_arrow.material_override = gel
	_arrow.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_world.add_child(_arrow)
	_trail = MeshInstance3D.new()
	_trail.name = "BallTrail"
	var ribbon := StandardMaterial3D.new()
	ribbon.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	ribbon.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	ribbon.vertex_color_use_as_albedo = true
	ribbon.albedo_color = Color.WHITE
	ribbon.cull_mode = BaseMaterial3D.CULL_DISABLED
	ribbon.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
	ribbon.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	_trail.material_override = ribbon
	_trail.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_trail.visible = false
	_world.add_child(_trail)
	var mud_mesh := PlaneMesh.new()
	mud_mesh.size = Vector2(MUD_PATCH_WIDTH, MUD_PATCH_DEPTH)
	mud_mesh.center_offset = Vector3(0.0, MUD_PATCH_THICK * 0.5, 0.0)
	_mud = MeshInstance3D.new()
	_mud.mesh = mud_mesh
	_mud.material_override = _mud_material()
	_mud.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_mud.visible = false
	_world.add_child(_mud)


func _sync_beds() -> void:
	Beds.sync_board(self)


func _mud_splat() -> Texture2D:
	var n := 48
	var image := Image.create(n, n, false, Image.FORMAT_RGBA8)
	image.fill(Color(0, 0, 0, 0))
	var blobs: Array[Vector3] = [
		Vector3(0.50, 0.52, 0.34),
		Vector3(0.36, 0.44, 0.16),
		Vector3(0.66, 0.42, 0.15),
		Vector3(0.44, 0.66, 0.13),
		Vector3(0.62, 0.64, 0.14),
	]
	var rim := Color(0.28, 0.18, 0.10, 1.0)
	var core := Color(0.16, 0.10, 0.05, 1.0)
	for y in n:
		for x in n:
			var u := (float(x) + 0.5) / float(n)
			var v := (float(y) + 0.5) / float(n)
			var cover := 0.0
			for blob in blobs:
				var reach := Vector2(u - blob.x, v - blob.y).length() / blob.z
				cover = maxf(cover, clampf(1.0 - smoothstep(0.62, 1.0, reach), 0.0, 1.0))
			if cover <= 0.001:
				continue
			var center := clampf(1.0 - Vector2(u - 0.50, v - 0.52).length() / 0.34, 0.0, 1.0)
			var color := rim.lerp(core, center * 0.85)
			color.a = cover
			image.set_pixel(x, y, color)
	return ImageTexture.create_from_image(image)


func _mud_material() -> StandardMaterial3D:
	var paint := StandardMaterial3D.new()
	paint.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	paint.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	paint.albedo_texture = _mud_splat()
	paint.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	paint.cull_mode = BaseMaterial3D.CULL_DISABLED
	return paint


func _build_kicker_sprite() -> void:
	_kicker_sprite = Sprite3D.new()
	_style_sprite(_kicker_sprite, 2.7)
	_kicker_sprite.visible = false
	_world.add_child(_kicker_sprite)


func _style_sprite(sprite: Sprite3D, height_yards: float) -> void:
	sprite.billboard = BaseMaterial3D.BILLBOARD_FIXED_Y
	sprite.transparent = true
	sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
	sprite.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	sprite.pixel_size = 0.01
	sprite.set_meta("height_yards", height_yards)


func _fit_sprite(sprite: Sprite3D, path: String) -> void:
	var tex := load(path) as Texture2D
	if tex == null:
		sprite.visible = false
		return
	sprite.texture = tex
	sprite.visible = true
	var image := tex.get_image()
	if image != null:
		var used := image.get_used_rect()
		if used.size.y > 1.0:
			sprite.region_enabled = true
			sprite.region_rect = used
			var height_yards := float(sprite.get_meta("height_yards", 2.0))
			sprite.pixel_size = height_yards / used.size.y
	sprite.centered = true


func _place_world() -> void:
	_ensure_field(logic.kick_distance)
	_apply_sky(run.weather)
	_apply_weather(run.weather)
	_apply_ground_texture(run.weather)
	_apply_field_look()
	_apply_ball_sprite()
	# The cone and the kicker read the spot directly. The ball reads ball_lateral_yards,
	# which stays on the previous mark until sync_tee(). A teed ball has to follow the spot.
	if logic.phase != KickLogic.Phase.FLIGHT and logic.phase != KickLogic.Phase.RESULT:
		logic.sync_tee()
	var tee := _tee_position()
	var spot := _ball_position()
	_ball.position = spot
	_tee.position = tee + Vector3(0, 0.08, 0)
	_tee.visible = logic.ball_forward_yards < 0.2
	_shadow.position = Vector3(spot.x, 0.05, spot.z)
	if _mud != null:
		_mud.visible = run.has_mud()
		_mud.position = tee + Vector3(0.0, MUD_PATCH_Y, 0.0)
	_fit_posts(run.post_width())
	_apply_post_slide()
	_pose_bridge()
	_place_ribbons()
	_place_ring()
	_place_inner_ring()
	_sync_embers()
	_place_kicker(tee)
	_place_arrow(tee)
	_sample_trail()
	_apply_lights_look()
	_place_camera()
	_pose_ball()


func _reset_kick_pose() -> void:
	_pose = "idle"
	_run_time = 0.0
	_swing_time = 0.0
	_swing_from = KickLogic.PLANT_Z + KickLogic.START_BEHIND
	_early_swing = false
	_swinging = false
	cam_w = 0.0
	cam_started = false
	cam_skipped = false
	cam_delay = 0.0
	_cam_hold_on = false
	_cam_hold = {}
	Beds.reset_duck()


func _step_kick_pose(delta: float) -> void:
	var was := _pose
	_advance_kick_pose(delta)
	if _pose == "plant" and was != "plant" and run.has_mud():
		Sfx.mud_plant()


func _advance_kick_pose(delta: float) -> void:
	var phase := logic.phase
	if phase == KickLogic.Phase.AIMING or phase == KickLogic.Phase.POWER:
		_pose = "idle"
		_run_time = 0.0
		_swinging = false
		_swing_time = 0.0
		return
	if phase == KickLogic.Phase.ACCURACY:
		_swinging = false
		_swing_time = 0.0
		if logic.needle <= KickLogic.APPROACH_AT:
			_pose = "run"
			_run_time += delta
		else:
			_pose = "idle"
			_run_time = 0.0
		return
	if phase != KickLogic.Phase.FLIGHT and phase != KickLogic.Phase.RESULT:
		return
	if phase == KickLogic.Phase.RESULT and not run.practicing:
		var celebrate := Kickers.is_make_result(logic.shanked, logic.result_text) or logic.result_text == "BONUS RING"
		_pose = Kickers.reaction_pose(reaction_age(), celebrate)
		return
	if not _swinging:
		_swinging = true
		_swing_time = 0.0
		_swing_from = _kicker_behind()
		# Still above the run threshold, or not yet waiting at the gather: squeeze the rest.
		var gathered := _pose == "run" and _run_time >= KickLogic.RUN_TO_GATHER_SEC - 0.001
		_early_swing = not gathered
	_swing_time += delta
	if _early_swing:
		if _swing_time < KickLogic.EARLY_RUN_SEC:
			_pose = "run"
		elif _swing_time < KickLogic.EARLY_RUSH_SEC:
			_pose = "plant"
		else:
			_pose = "follow"
	elif _swing_time < KickLogic.PLANT_BEAT:
		_pose = "plant"
	else:
		_pose = "follow"


func pose_for_shot(mode: String) -> void:
	_reset_kick_pose()
	if mode == "idle" or mode == "power":
		_pose = "idle"
		logic.phase = KickLogic.Phase.AIMING if mode == "idle" else KickLogic.Phase.POWER
		logic.needle = 55.0
		logic.needle_angle = 90.0 if mode == "idle" else MeterGauge.power_angle(55.0)
		logic.fill_power = 0.0 if mode == "idle" else 55.0
		logic.windup_left = 0.0
	elif mode == "high":
		_pose = "idle"
		logic.phase = KickLogic.Phase.ACCURACY
		logic.power = 80.0
		logic.fill_power = 80.0
		logic.needle = 70.0
		logic.needle_angle = MeterGauge.power_angle(70.0)
	elif mode == "run":
		_pose = "run"
		_run_time = 0.18
		logic.phase = KickLogic.Phase.ACCURACY
		logic.power = 80.0
		logic.fill_power = 80.0
		logic.needle = 30.0
		logic.needle_angle = MeterGauge.angle_from_error(0.0)
	elif mode == "plant":
		_pose = "plant"
		_swinging = true
		_run_time = KickLogic.RUN_TO_GATHER_SEC
		_swing_time = KickLogic.PLANT_BEAT
		_early_swing = false
		logic.phase = KickLogic.Phase.FLIGHT
		logic.flight_elapsed = 0.04
		logic.flight_duration = 2.0
		logic.travel_yards = 50.0
		logic.reached_uprights = true
	elif mode == "follow":
		_pose = "follow"
		_swinging = true
		_run_time = KickLogic.RUN_TO_GATHER_SEC
		_swing_time = 0.2
		_early_swing = false
		logic.phase = KickLogic.Phase.FLIGHT
		logic.flight_elapsed = 0.16
		logic.flight_duration = 2.0
		logic.travel_yards = 50.0
		logic.reached_uprights = true
	elif mode == "early":
		_pose = "run"
		_early_swing = true
		_swinging = true
		_swing_from = KickLogic.PLANT_Z + KickLogic.START_BEHIND
		_swing_time = 0.1
		logic.phase = KickLogic.Phase.FLIGHT
		logic.flight_elapsed = 0.1
		logic.flight_duration = 2.0
		logic.travel_yards = 50.0
		logic.reached_uprights = true
	refresh_view()


func _kicker_art_path() -> String:
	if run.kicker_id == "":
		return ""
	var pose := "idle"
	if _pose.begins_with("react_"):
		pose = _pose
	elif _pose == "run" or _pose == "plant" or _pose == "follow":
		pose = _pose
	if run_legendary:
		var legendary := Kickers.legendary_frame(run.kicker_id, pose)
		if legendary != "":
			return legendary
	elif run_color_skin:
		var skin := Kickers.color_skin_frame(run.kicker_id, pose)
		if skin != "":
			return skin
	return Kickers.field_frame(run.kicker_id, pose)


func _kicker_behind() -> float:
	return KickLogic.approach_z(_pose, _run_time, _swing_time, _early_swing, _swing_from)


func _place_kicker(tee: Vector3) -> void:
	if _kicker_sprite == null:
		return
	var path := _kicker_art_path()
	if path == "":
		_kicker_sprite.visible = false
		return
	var reacting := _pose.begins_with("react_")
	if str(_kicker_sprite.get_meta("art", "")) != path:
		if reacting:
			_apply_reaction_frame(path)
		else:
			_fit_sprite(_kicker_sprite, path)
		_kicker_sprite.set_meta("art", path)
	if reacting:
		# Same pixels-per-yard as this kicker's follow-through. Feet stay on row 565.
		var px := _kick_pixel_size(run.kicker_id)
		_kicker_sprite.pixel_size = px
		_kicker_sprite.region_enabled = false
		_kicker_sprite.centered = true
		var foot := (565.0 - 360.0) * px
		_kicker_sprite.position = tee + Vector3(-1.45, foot, KickLogic.PLANT_Z)
		return
	var height := _kicker_sprite.pixel_size * _kicker_sprite.region_rect.size.y
	var bob := 0.0
	if _pose == "run":
		bob = sin((_run_time + _swing_time) * 16.0) * 0.05
	_kicker_sprite.position = tee + Vector3(-1.45, height * 0.5 + bob, _kicker_behind())


var _kick_pixels := {}


func _kick_pixel_size(id: String) -> float:
	if _kick_pixels.has(id):
		return float(_kick_pixels[id])
	var height := 2.7
	var follow := Kickers.field_frame(id, "follow")
	var tex := load(follow) as Texture2D
	if tex != null:
		var image := tex.get_image()
		if image != null:
			var used := image.get_used_rect()
			if used.size.y > 1.0:
				height = 2.7 / float(used.size.y)
			else:
				height = 2.7 / 360.0
		else:
			height = 2.7 / 360.0
	else:
		height = 2.7 / 360.0
	_kick_pixels[id] = height
	return height


func _apply_reaction_frame(path: String) -> void:
	var tex := load(path) as Texture2D
	if tex == null:
		_kicker_sprite.visible = false
		return
	_kicker_sprite.texture = tex
	_kicker_sprite.visible = true
	_kicker_sprite.region_enabled = false
	_kicker_sprite.centered = true
	_kicker_sprite.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	_kicker_sprite.pixel_size = _kick_pixel_size(run.kicker_id)


func _tee_position() -> Vector3:
	return Vector3(logic.start_lateral_yards, 0.0, KickLogic.visual_span(logic.kick_distance))


func _ball_position() -> Vector3:
	var forward := logic.ball_forward_yards
	var lateral := logic.ball_lateral_yards
	var height := _arc_height(forward)
	if logic.bank_shot and logic.phase == KickLogic.Phase.RESULT:
		var bounce := clampf(_bank_time / 0.3, 0.0, 1.0)
		lateral = lerpf(logic.offset_yards, logic.post_center, bounce)
		height = sin(bounce * PI) * 1.6
		forward = logic.kick_distance
	elif logic.result_text == "WALL" and (logic.phase == KickLogic.Phase.FLIGHT or logic.phase == KickLogic.Phase.RESULT):
		# Same hop as a doink, measured from the wall instead of the posts.
		var wall_at := logic.kick_distance - RunLogic.DRAW_BRIDGE_FRONT_YARDS
		var start_bounce := wall_at - 4.0
		if forward >= start_bounce:
			var along := clampf((minf(forward, wall_at) - start_bounce) / 4.0, 0.0, 1.0)
			forward = minf(forward, wall_at) - along * 4.5
			var side := -1.0 if logic.offset_yards < 0.0 else 1.0
			lateral += side * along * 2.2
			height = _arc_height(forward) * (1.0 - along) + sin(along * PI) * 2.4
	elif logic.result_text == "DOINK" and (logic.phase == KickLogic.Phase.FLIGHT or logic.phase == KickLogic.Phase.RESULT):
		# The hop is off the post, even when the ball still had range past it.
		var posts := logic.kick_distance
		var start_bounce := posts - 4.0
		if forward >= start_bounce:
			var along := clampf((minf(forward, posts) - start_bounce) / 4.0, 0.0, 1.0)
			forward = minf(forward, posts) - along * 4.5
			var side := -1.0 if logic.offset_yards < 0.0 else 1.0
			lateral += side * along * 2.2
			height = _arc_height(forward) * (1.0 - along) + sin(along * PI) * 2.4
	var y := height
	if y < 0.2:
		y = 0.22
	var real := maxf(logic.kick_distance, 0.001)
	var span := KickLogic.visual_span(real)
	return Vector3(lateral, y, span - forward * (span / real))


func _arc_height(forward: float) -> float:
	# Visual only. A ball that reaches the posts is still above the crossbar there.
	# A short kick is back on the ground before that plane. Scoring does not use this.
	if logic.phase != KickLogic.Phase.FLIGHT and logic.phase != KickLogic.Phase.RESULT:
		return 0.0
	var shown := logic.shown_travel_yards
	if shown <= 0.001:
		shown = logic.travel_yards
	return KickLogic.drawn_arc_height(forward, logic.kick_distance, shown, logic.reached_uprights, logic.flight_tier)


func world_to_screen(point: Vector3) -> Vector2:
	return _camera.unproject_position(point)


func project_flight_point(forward: float, lateral: float, travel: float, reached: bool) -> Variant:
	var point := KickLogic.flight_visual_point(forward, lateral, logic.kick_distance, travel, reached)
	if _camera == null or _camera.is_position_behind(point):
		return null
	return _camera.unproject_position(point)


func _place_arrow(tee: Vector3) -> void:
	var show := logic.phase == KickLogic.Phase.AIMING or logic.phase == KickLogic.Phase.POWER or logic.phase == KickLogic.Phase.ACCURACY
	_arrow.visible = show
	if not show:
		aim_corridor["visible"] = false
		return
	var aim := deg_to_rad(logic.aim_degrees)
	var dir := Vector3(sin(aim), 0.0, -cos(aim))
	var side := Vector3(cos(aim), 0.0, sin(aim))
	var full_reach := tee.z / maxf(cos(aim), 0.25)
	var post_half := run.post_width() * 0.5
	var origin := Vector3(tee.x, 0.09, tee.z)
	var crop := _cone_crop(origin, dir, side, full_reach, post_half)
	var far: Vector3 = crop["far"]
	var left: Vector3 = crop["left"]
	var right: Vector3 = crop["right"]
	aim_corridor = {
		"visible": true,
		"origin": origin,
		"far": far,
		"width": float(crop["width"]),
		"length": float(crop["shown"]),
		"left": left,
		"right": right,
	}
	var boost := 1.0
	if logic.kick_distance >= 500.0:
		boost = 1.28
	elif logic.kick_distance >= 200.0:
		boost = 1.12
	var fade := 1.0
	if too_weak_age >= 0.0:
		fade = 0.0 if too_weak_age >= RunLogic.TOO_WEAK_BEAT else 1.0 - too_weak_age / RunLogic.TOO_WEAK_BEAT
	if fade <= 0.01:
		_arrow.visible = false
		aim_corridor["visible"] = false
		return
	_arrow.position = Vector3.ZERO
	_arrow.rotation = Vector3.ZERO
	_arrow.mesh = _aim_cone_mesh(origin, dir, side, crop, boost, fade)


func _cone_crop(origin: Vector3, dir: Vector3, side: Vector3, full_reach: float, post_half: float) -> Dictionary:
	# The imaginary corridor still runs tee-to-posts and opens to the inside post width.
	# The drawn gel stops at 5 yards, or at the goal line when that is closer.
	var shown := minf(CONE_LENGTH_YARDS, maxf(full_reach, 0.0))
	var span := maxf(full_reach - CONE_MOUTH_YARDS, 0.001)
	var along := 0.0
	if shown > CONE_MOUTH_YARDS:
		along = clampf((shown - CONE_MOUTH_YARDS) / span, 0.0, 1.0)
	var near_c := origin + dir * CONE_MOUTH_YARDS
	var far_full := origin + dir * full_reach
	var goal := Vector3(1.0, 0.0, 0.0)
	var near_l := near_c - side * CONE_NEAR_HALF
	var near_r := near_c + side * CONE_NEAR_HALF
	var far_l := far_full - goal * post_half + Vector3(logic.post_center, 0.0, 0.0)
	var far_r := far_full + goal * post_half + Vector3(logic.post_center, 0.0, 0.0)
	var left := near_l.lerp(far_l, along)
	var right := near_r.lerp(far_r, along)
	var far := near_c.lerp(far_full, along)
	left.y = origin.y
	right.y = origin.y
	far.y = origin.y
	var axis := goal
	if left.distance_to(right) > 0.001:
		axis = (right - left).normalized()
	return {
		"shown": shown,
		"far": far,
		"left": left,
		"right": right,
		"width": left.distance_to(right),
		"half": left.distance_to(right) * 0.5,
		"axis": axis,
	}


func _aim_cone_mesh(origin: Vector3, dir: Vector3, side: Vector3, crop: Dictionary, boost: float, fade: float = 1.0) -> ArrayMesh:
	var near_c := origin + dir * CONE_MOUTH_YARDS
	var far_c: Vector3 = crop["far"]
	near_c.y = origin.y
	far_c.y = origin.y
	var far_half := float(crop["half"])
	var far_axis: Vector3 = crop["axis"]
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	var gel_near := Color(1.0, 0.07, 0.05, minf(0.72, 0.58 * boost) * fade)
	var gel_far := Color(1.0, 0.08, 0.04, minf(0.55, 0.36 * boost) * fade)
	_cone_layer(tool, near_c, far_c, side, far_axis, CONE_NEAR_HALF, far_half, 0.09, gel_near, gel_far)
	var rim_near := Color(0.95, 0.1, 0.03, minf(0.95, 0.88 * boost) * fade)
	var rim_far := Color(0.86, 0.07, 0.03, minf(0.78, 0.55 * boost) * fade)
	_cone_edges(tool, near_c, far_c, side, far_axis, CONE_NEAR_HALF, far_half, CONE_NEAR_HALF + 0.045, far_half + 0.045, 0.094, rim_near, rim_far)
	var line_near := Color(0.22, 0.02, 0.02, 0.9 * fade)
	var line_far := Color(0.16, 0.02, 0.02, 0.55 * fade)
	_cone_edges(tool, near_c, far_c, side, far_axis, CONE_NEAR_HALF + 0.045, far_half + 0.045, CONE_NEAR_HALF + 0.08, far_half + 0.08, 0.086, line_near, line_far)
	return tool.commit()


func _cone_layer(tool: SurfaceTool, near_c: Vector3, far_c: Vector3, near_axis: Vector3, far_axis: Vector3, near_half: float, far_half: float, y: float, near_color: Color, far_color: Color) -> void:
	var a := near_c - near_axis * near_half
	var b := near_c + near_axis * near_half
	var c := far_c + far_axis * far_half
	var d := far_c - far_axis * far_half
	a.y = y
	b.y = y
	c.y = y
	d.y = y
	var corners := [a, b, c, d]
	var colors := [near_color, near_color, far_color, far_color]
	for index in [0, 1, 2, 0, 2, 3]:
		tool.set_color(colors[index])
		tool.add_vertex(corners[index])


func _cone_edges(tool: SurfaceTool, near_c: Vector3, far_c: Vector3, near_axis: Vector3, far_axis: Vector3, inner_near: float, inner_far: float, outer_near: float, outer_far: float, y: float, near_color: Color, far_color: Color) -> void:
	for sign_value in [-1.0, 1.0]:
		var sign := float(sign_value)
		var a := near_c + near_axis * (sign * inner_near)
		var b := near_c + near_axis * (sign * outer_near)
		var c := far_c + far_axis * (sign * outer_far)
		var d := far_c + far_axis * (sign * inner_far)
		a.y = y
		b.y = y
		c.y = y
		d.y = y
		var corners := [a, b, c, d]
		var colors := [near_color, near_color, far_color, far_color]
		for index in [0, 1, 2, 0, 2, 3]:
			tool.set_color(colors[index])
			tool.add_vertex(corners[index])


func trail_count() -> int:
	return _trail_points.size()


func trail_visible() -> bool:
	return _trail != null and _trail.visible


func trail_head() -> Vector3:
	if _trail_points.is_empty():
		return Vector3.ZERO
	return _trail_points[_trail_points.size() - 1]


func trail_point(index: int) -> Vector3:
	return _trail_points[index]


func trail_alpha() -> float:
	return _trail_alpha


func trail_head_color() -> Color:
	return _trail_vertex_color(1.0)


func lock_shown_flight(power_value: float) -> void:
	# Stops when the ball leaves the tee. The flight itself is sampled later.
	_clear_trail()
	logic.press_space()
	if logic.windup_left > 0.0:
		logic.advance(logic.windup_left)
	if power_value >= KickConstants.METER_MAX - 0.001:
		logic.take_power_press(logic.seconds_to_power(power_value))
	else:
		logic.advance(logic.seconds_to_power(power_value))
		if logic.phase == KickLogic.Phase.POWER:
			logic.press_space()
	if logic.phase == KickLogic.Phase.ACCURACY:
		var wait := logic.seconds_until_error(0.0)
		if wait > 0.0:
			logic.advance(wait)
		if logic.phase == KickLogic.Phase.ACCURACY:
			logic.press_space()


func fly_and_sample(fraction: float) -> void:
	if logic.phase != KickLogic.Phase.FLIGHT and logic.phase != KickLogic.Phase.RESULT:
		return
	var end := clampf(fraction, 0.0, 1.0) * maxf(logic.flight_duration, 0.0)
	var guard := 0
	while logic.flight_elapsed < end - 0.00001 and logic.phase == KickLogic.Phase.FLIGHT and guard < 500:
		var step_dt := minf(0.04, end - logic.flight_elapsed)
		if step_dt <= 0.0:
			break
		logic.advance(step_dt)
		_sample_trail()
		guard += 1
	_sample_trail()
	refresh_view()


func tick_trail(delta: float) -> void:
	if logic.phase != KickLogic.Phase.FLIGHT and logic.phase != KickLogic.Phase.RESULT:
		return
	var fading := run.awaiting_offer or run.awaiting_shop
	if run.phase == RunLogic.Phase.GAME_OVER or run.phase == RunLogic.Phase.WIN or run.phase == RunLogic.Phase.FAR:
		fading = true
	if not fading:
		return
	_trail_fade += delta
	_trail_alpha = clampf(1.0 - _trail_fade / TRAIL_FADE_SEC, 0.0, 1.0)


static func ball_tumble_sy(theta: float) -> float:
	var c := cos(theta)
	var mag := maxf(absf(c), BALL_TUMBLE_MIN)
	var sgn := -1.0 if c < 0.0 else 1.0
	return sgn * mag


static func ball_spin_rps(power: float, overpower: bool, shank: bool) -> float:
	var rate := lerpf(BALL_SPIN_MIN_RPS, BALL_SPIN_MAX_RPS, clampf(power / 100.0, 0.0, 1.0))
	if overpower:
		rate = BALL_SPIN_OVERPOWER_RPS
	if shank:
		rate *= BALL_SHANK_SPIN
	return rate


static func ball_shadow_factor(height: float) -> float:
	return 1.0 / (1.0 + maxf(height, 0.0) / BALL_SHADOW_FALLOFF_YD)


static func ball_shadow_alpha_at(height: float) -> float:
	var along := clampf(maxf(height, 0.0) / BALL_SHADOW_PEAK_YD, 0.0, 1.0)
	return lerpf(BALL_SHADOW_TEE_ALPHA, BALL_SHADOW_MIN_ALPHA, along)


static func ball_pop_at(height: float) -> float:
	return 1.0 + BALL_POP * clampf(maxf(height, 0.0) / BALL_POP_PEAK_YD, 0.0, 1.0)


static func ball_size_boost(measured_px: float, view_h: float) -> float:
	if measured_px <= 0.01 or view_h <= 1.0:
		return 1.0
	var min_px := BALL_MIN_PIXELS * (view_h / BALL_MIN_REF_HEIGHT)
	return maxf(1.0, min_px / measured_px)


func ball_in_flight() -> bool:
	return logic.phase == KickLogic.Phase.FLIGHT or logic.phase == KickLogic.Phase.RESULT


func ball_tumble_live() -> bool:
	return ball_in_flight() and logic.ball_forward_yards >= BALL_TRAIL_START_YD


func _sync_ball_edge() -> void:
	if _ball_edge == null or _ball == null:
		return
	_ball_edge.texture = _ball.texture
	_ball_edge.region_enabled = _ball.region_enabled
	_ball_edge.region_rect = _ball.region_rect
	_ball_edge.pixel_size = _ball.pixel_size
	_ball_edge.centered = true
	_ball_edge.billboard = BaseMaterial3D.BILLBOARD_DISABLED
	_ball.billboard = BaseMaterial3D.BILLBOARD_DISABLED


func _note_ball_doink() -> void:
	if _ball_doinked or not ball_in_flight():
		return
	var wall_hit := logic.result_text == "WALL"
	var hit := logic.result_text == "DOINK" or logic.bank_shot or wall_hit
	if not hit:
		return
	var mark := logic.kick_distance - 4.0
	if wall_hit:
		mark = logic.kick_distance - RunLogic.DRAW_BRIDGE_FRONT_YARDS - 4.0
	if logic.ball_forward_yards >= mark or logic.phase == KickLogic.Phase.RESULT:
		_ball_doinked = true
		_ball_doink_time = logic.flight_elapsed


func _ball_theta() -> float:
	var rate := ball_spin_rps(logic.power, logic.overpower_paid, logic.shanked)
	var t := logic.flight_elapsed
	if _ball_doinked:
		var t0 := _ball_doink_time
		return rate * TAU * t0 - rate * TAU * maxf(t - t0, 0.0)
	return rate * TAU * t


func _ball_roll_sx(t: float) -> Dictionary:
	if logic.shanked:
		var mixed := 0.5 * (sin(TAU * BALL_SHANK_HZ_A * t) + sin(TAU * BALL_SHANK_HZ_B * t))
		var roll := deg_to_rad(BALL_SHANK_ROLL_DEG) * mixed
		var sx := lerpf(BALL_SHANK_SX_MIN, 1.0, 0.5 + 0.5 * sin(TAU * BALL_SHANK_HZ_A * t))
		return {"roll": roll, "sx": sx}
	var roll := deg_to_rad(BALL_ROLL_DEG) * sin(TAU * BALL_ROLL_HZ * t)
	return {"roll": roll, "sx": 1.0}


func _face_sprite(sprite: Sprite3D, roll: float, sx: float, sy: float) -> void:
	if _camera == null or sprite == null:
		return
	var to_cam := _camera.global_position - sprite.global_position
	if to_cam.length_squared() < 0.0001:
		return
	var normal := to_cam.normalized()
	var up := _camera.global_transform.basis.y
	var right := up.cross(normal)
	if right.length_squared() < 0.0001:
		right = _camera.global_transform.basis.x
	right = right.normalized()
	up = normal.cross(right).normalized()
	var c := cos(roll)
	var s := sin(roll)
	var rolled_right := right * c + up * s
	var rolled_up := -right * s + up * c
	sprite.global_basis = Basis(rolled_right, rolled_up, normal)
	sprite.scale = Vector3(sx, sy, 1.0)


func sprite_screen_height(sprite: Sprite3D) -> float:
	if sprite == null or _camera == null or not sprite.visible:
		return 0.0
	var tex_h := 0.0
	if sprite.region_enabled:
		tex_h = sprite.region_rect.size.y
	elif sprite.texture != null:
		tex_h = float(sprite.texture.get_height())
	var world_h := sprite.pixel_size * tex_h * absf(sprite.scale.y)
	if world_h <= 0.001:
		return 0.0
	var up := sprite.global_transform.basis.y
	if up.length_squared() < 0.0001:
		up = Vector3.UP
	up = up.normalized()
	var top := sprite.global_position + up * world_h * 0.5
	var bottom := sprite.global_position - up * world_h * 0.5
	if _camera.is_position_behind(top) or _camera.is_position_behind(bottom):
		return 0.0
	return _camera.unproject_position(top).distance_to(_camera.unproject_position(bottom))


func _long_axis_pixels(world_h: float, at: Vector3) -> float:
	if _camera == null or world_h <= 0.0 or _camera.is_position_behind(at):
		return 0.0
	var up := _camera.global_transform.basis.y
	var a := _camera.unproject_position(at)
	var b := _camera.unproject_position(at + up * world_h)
	return a.distance_to(b)


func _pose_ball() -> void:
	if _ball == null or _shadow == null:
		return
	_fade_soaring_ball()
	var spot := _ball.position
	var flying := ball_in_flight()
	var tumbling := ball_tumble_live()
	_note_ball_doink()
	var height := spot.y
	var pop := ball_pop_at(height) if flying else 1.0
	var view_h := 720.0
	if get_viewport() != null:
		view_h = get_viewport().get_visible_rect().size.y
	var long_world := BALL_TEE_HEIGHT_YD * pop
	var boost := 1.0
	if flying:
		boost = ball_size_boost(_long_axis_pixels(long_world, spot), view_h)
	var sx := 1.0
	var sy := 1.0
	var roll := 0.0
	if tumbling:
		var pose := _ball_roll_sx(logic.flight_elapsed)
		sx = float(pose["sx"])
		roll = float(pose["roll"])
		sy = ball_tumble_sy(_ball_theta())
		if _ball_doinked:
			var age := logic.flight_elapsed - _ball_doink_time
			if age >= 0.0 and age <= BALL_DOINK_ROLL_SEC:
				roll += deg_to_rad(BALL_DOINK_ROLL_DEG) * sin(PI * age / BALL_DOINK_ROLL_SEC)
	if logic.phase == KickLogic.Phase.RESULT and tumbling:
		if not _ball_held:
			_ball_held = true
			_ball_hold_sy = sy
			_ball_hold_sx = sx
			_ball_hold_roll = roll
		var u := clampf(result_age / BALL_SETTLE_SEC, 0.0, 1.0)
		sy = lerpf(_ball_hold_sy, 1.0, u)
		sx = lerpf(_ball_hold_sx, 1.0, u)
		roll = lerpf(_ball_hold_roll, 0.0, u)
	else:
		_ball_held = false
	var scale_x := sx * pop * boost
	var scale_y := sy * pop * boost
	_face_sprite(_ball, roll, scale_x, scale_y)
	if _ball_edge != null:
		_sync_ball_edge()
		var show_edge := BALL_EDGE_ON and _ball.visible
		_ball_edge.visible = show_edge
		if show_edge and _camera != null:
			var art := (BALL_TEE_HEIGHT_YD * pop * boost) / BALL_ART_LONG_PX
			var right := _camera.global_transform.basis.x
			var down := -_camera.global_transform.basis.y
			var away := _ball.global_position - _camera.global_position
			if away.length_squared() > 0.0001:
				away = away.normalized()
			_ball_edge.global_position = _ball.global_position + right * art + down * art + away * 0.05
			_face_sprite(_ball_edge, roll, scale_x, scale_y)
			var ink := _ball.modulate
			_ball_edge.modulate = Color(ink.r * BALL_EDGE_BRIGHTNESS, ink.g * BALL_EDGE_BRIGHTNESS, ink.b * BALL_EDGE_BRIGHTNESS, ink.a)
	var shadow_scale := 1.0
	var shadow_alpha := BALL_SHADOW_TEE_ALPHA
	var oval := 1.0
	if flying:
		shadow_scale = ball_shadow_factor(height)
		shadow_alpha = ball_shadow_alpha_at(height)
		oval = BALL_SHADOW_OVAL
	_shadow.scale = Vector3(shadow_scale, 1.0, shadow_scale * oval)
	if _shadow_mat != null:
		_shadow_mat.albedo_color.a = shadow_alpha * _ball.modulate.a
	if _soar_out() and logic.phase == KickLogic.Phase.RESULT:
		_ball.visible = false
		_shadow.visible = false
		if _ball_edge != null:
			_ball_edge.visible = false
	else:
		_ball.visible = true
		_shadow.visible = true


func _soar_out() -> bool:
	return logic.flight_tier == "SOARS" and logic.result_text == "GOOD" and logic.soar_above_roof()


func _fade_soaring_ball() -> void:
	# _apply_ball_sprite already restored a full alpha. Fade only a soar that clears the roof.
	if not _soar_out():
		return
	if logic.phase != KickLogic.Phase.FLIGHT and logic.phase != KickLogic.Phase.RESULT:
		return
	var fade := 1.0
	if logic.phase == KickLogic.Phase.RESULT:
		fade = 0.0
	elif logic.flight_duration > 0.0:
		var t := clampf(logic.flight_elapsed / logic.flight_duration, 0.0, 1.0)
		if t > 0.85:
			fade = clampf((1.0 - t) / 0.15, 0.0, 1.0)
	var ink := _ball.modulate
	_ball.modulate = Color(ink.r, ink.g, ink.b, ink.a * fade)


func _clear_trail() -> void:
	_trail_points = PackedVector3Array()
	_trail_alpha = 1.0
	_trail_fade = 0.0
	_ball_doinked = false
	_ball_doink_time = 0.0
	_ball_held = false
	_ball_hold_sy = 1.0
	_ball_hold_sx = 1.0
	_ball_hold_roll = 0.0
	if _trail != null:
		_trail.visible = false


func _sample_trail() -> void:
	if _trail == null:
		return
	if logic.phase != KickLogic.Phase.FLIGHT and logic.phase != KickLogic.Phase.RESULT:
		if not _trail_points.is_empty():
			_clear_trail()
		else:
			_trail.visible = false
		return
	if logic.ball_forward_yards < 0.12:
		return
	var spot := _ball_position()
	var trail_span := logic.shown_travel_yards if logic.shown_travel_yards > 0.05 else logic.travel_yards
	var step := maxf(0.22, trail_span / float(TRAIL_POINT_CAP - 2))
	if _trail_points.is_empty():
		_trail_points.append(spot)
		_trail_points.append(spot)
	else:
		var anchor: Vector3 = _trail_points[_trail_points.size() - 2]
		if anchor.distance_to(spot) >= step:
			_trail_points.append(spot)
			if _trail_points.size() > TRAIL_POINT_CAP:
				_thin_trail()
		else:
			_trail_points[_trail_points.size() - 1] = spot
	_trim_trail()
	_rebuild_trail()


func _trim_trail() -> void:
	var count := _trail_points.size()
	if count < 2:
		return
	var kept := PackedVector3Array()
	kept.append(_trail_points[count - 1])
	var walked := 0.0
	var index := count - 1
	while index > 0 and walked < TRAIL_LENGTH_YARDS - 0.0001:
		var here: Vector3 = _trail_points[index]
		var older: Vector3 = _trail_points[index - 1]
		var seg := here.distance_to(older)
		var remain := TRAIL_LENGTH_YARDS - walked
		if seg <= remain + 0.0001:
			kept.append(older)
			walked += seg
			index -= 1
		else:
			if seg > 0.0001:
				kept.append(here.lerp(older, remain / seg))
			break
	var ordered := PackedVector3Array()
	var back := kept.size() - 1
	while back >= 0:
		ordered.append(kept[back])
		back -= 1
	_trail_points = ordered


func _thin_trail() -> void:
	var kept := PackedVector3Array()
	var last := _trail_points.size() - 1
	for index in _trail_points.size():
		if index == 0 or index == last or index % 2 == 0:
			kept.append(_trail_points[index])
	_trail_points = kept


func _trail_half_width(point: Vector3) -> float:
	var half := TRAIL_WORLD_HALF
	if _camera == null or _camera.is_position_behind(point):
		return half
	var origin := _camera.unproject_position(point)
	var nudged := _camera.unproject_position(point + _camera.global_transform.basis.x)
	var pixels := origin.distance_to(nudged)
	if pixels < 0.25:
		return half
	return maxf(half, TRAIL_MIN_PIXELS / pixels * 0.5)


func _rebuild_trail() -> void:
	if _trail == null:
		return
	if _trail_points.size() < 2 or _trail_alpha <= 0.02:
		_trail.visible = false
		return
	var last: Vector3 = _trail_points[_trail_points.size() - 1]
	var first: Vector3 = _trail_points[0]
	if first.distance_to(last) < 0.08:
		_trail.visible = false
		return
	var drawn := PackedVector3Array()
	for index in _trail_points.size():
		drawn.append(_trail_points[index])
	var before: Vector3 = drawn[drawn.size() - 2]
	var toward := last - before
	if toward.length() > 0.36:
		drawn[drawn.size() - 1] = last - toward.normalized() * 0.28
	var count := drawn.size()
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	for index in count - 1:
		var a: Vector3 = drawn[index]
		var b: Vector3 = drawn[index + 1]
		var span := b - a
		var width_a := _trail_half_width(a)
		var width_b := _trail_half_width(b)
		var side := _trail_side(span)
		var t0 := float(index) / float(count - 1)
		var t1 := float(index + 1) / float(count - 1)
		var c0 := _trail_vertex_color(t0)
		var c1 := _trail_vertex_color(t1)
		var a_l := a - side * width_a
		var a_r := a + side * width_a
		var b_l := b - side * width_b
		var b_r := b + side * width_b
		_trail_tri(tool, a_l, b_l, b_r, c0, c1, c1)
		_trail_tri(tool, a_l, b_r, a_r, c0, c1, c0)
	_trail.mesh = tool.commit()
	_trail.visible = true


func _trail_side(span: Vector3) -> Vector3:
	var right := Vector3(1.0, 0.0, 0.0)
	var up := Vector3(0.0, 1.0, 0.0)
	if _camera != null:
		right = _camera.global_transform.basis.x
		up = _camera.global_transform.basis.y
	var side := right
	if span.length_squared() > 0.0001 and absf(span.normalized().dot(right.normalized())) > 0.82:
		side = up
	if side.length_squared() < 0.0001:
		side = Vector3(1.0, 0.0, 0.0)
	return side.normalized()


func _trail_vertex_color(along: float) -> Color:
	var fade := lerpf(0.0, 0.96, along)
	var color := TRAIL_COLOR
	if run.on_fire():
		var mid := Color(1.0, 0.45, 0.05, 1.0)
		if along < 0.5:
			color = Color(0.8, 0.1, 0.02).lerp(mid, along / 0.5)
		else:
			color = mid.lerp(Color(1.0, 0.85, 0.3), (along - 0.5) / 0.5)
	color.a = fade * _trail_alpha
	return color


func _trail_tri(tool: SurfaceTool, a: Vector3, b: Vector3, c: Vector3, ca: Color, cb: Color, cc: Color) -> void:
	tool.set_color(ca)
	tool.add_vertex(a)
	tool.set_color(cb)
	tool.add_vertex(b)
	tool.set_color(cc)
	tool.add_vertex(c)


func reaction_age() -> float:
	return maxf(result_age - cam_delay, 0.0)


func cam_dip_alpha() -> float:
	if not cam_started or cam_skipped or not Settings.ball_cam:
		return 0.0
	if logic.phase != KickLogic.Phase.RESULT:
		return 0.0
	var start := KickConstants.CAM_RESULT_HOLD_SEC
	var half := KickConstants.CAM_CUT_SEC * 0.5
	if result_age < start or result_age >= start + KickConstants.CAM_CUT_SEC:
		return 0.0
	var along := result_age - start
	if along <= half:
		return clampf(along / half, 0.0, 1.0)
	return clampf(1.0 - (along - half) / half, 0.0, 1.0)


func _cam_smooth(t: float) -> float:
	var x := clampf(t, 0.0, 1.0)
	return x * x * (3.0 - 2.0 * x)


func _update_cam_weight() -> void:
	if not cam_started or cam_skipped or not Settings.ball_cam or run.practicing or logic.practice_swing:
		cam_w = 0.0
		return
	if logic.phase == KickLogic.Phase.FLIGHT:
		cam_w = _cam_smooth(logic.flight_elapsed / KickConstants.CAM_EASE_IN_SEC)
	elif logic.phase == KickLogic.Phase.RESULT:
		var swap_at := KickConstants.CAM_RESULT_HOLD_SEC + KickConstants.CAM_CUT_SEC * 0.5
		cam_w = 0.0 if result_age >= swap_at else 1.0
	else:
		cam_w = 0.0


func _ball_cam_live() -> bool:
	if not Settings.ball_cam or run.practicing or logic.practice_swing:
		return false
	if _preview_step > 0:
		return false
	if too_weak_age >= 0.0:
		return false
	return true


func _on_kick_launched() -> void:
	Beds.begin_flight_duck()
	if _ball_cam_live():
		Beds.begin_cam_music_duck()
	if not _ball_cam_live():
		return
	cam_started = true
	cam_skipped = false
	cam_delay = KickConstants.CAM_RESULT_HOLD_SEC + KickConstants.CAM_CUT_SEC
	_cam_hold_on = false


func _on_kick_result() -> void:
	if cam_started and not cam_skipped and Settings.ball_cam and not run.practicing:
		_cam_hold = _ball_cam_pose()
		_cam_hold_on = true
	else:
		cam_delay = 0.0
	var make := Kickers.is_make_result(logic.shanked, logic.result_text) or logic.bank_shot or logic.result_text == "BONUS RING"
	var files_ready := not Sfx.files_of("cheer").is_empty()
	if not run.practicing:
		Beds.begin_result_duck(make and not logic.shanked, files_ready)
		var cam_live := cam_started and not cam_skipped and Settings.ball_cam
		Sfx.play_crowd_reaction(logic.result_text, logic.shanked, logic.bank_shot, false)
		Beds.note_crowd_reaction(cam_live, Sfx.last_length)
	else:
		Beds.begin_result_duck(false, true)


func _cam_skippable() -> bool:
	if not cam_started or cam_skipped or not Settings.ball_cam or run.practicing:
		return false
	if logic.phase == KickLogic.Phase.FLIGHT:
		return true
	if logic.phase == KickLogic.Phase.RESULT and result_age < KickConstants.CAM_RESULT_HOLD_SEC:
		return true
	return false


func _skip_ball_cam() -> void:
	cam_skipped = true
	cam_w = 0.0
	cam_delay = 0.0
	_cam_hold_on = false
	Beds.release_music_duck()
	refresh_view()


func _ball_cam_orbit_deg() -> float:
	return ball_cam_orbit_at(logic.flight_elapsed, logic.flight_duration)


static func ball_cam_orbit_at(elapsed: float, duration: float) -> float:
	if duration <= 0.0:
		return 0.0
	var settle := maxf(duration * KickConstants.CAM_ORBIT_SETTLE_FRACTION, 0.001)
	var t := clampf(elapsed / settle, 0.0, 1.0)
	var eased := t * t * (3.0 - 2.0 * t)
	return KickConstants.CAM_ORBIT_START_DEG * (1.0 - eased)


static func ball_cam_look(ball: Vector3, post_x: float, orbit_deg: float) -> Vector3:
	var ahead := Vector3(ball.x, ball.y, ball.z - 6.0)
	var posts := Vector3(post_x, 3.0, 0.0)
	var side := clampf(orbit_deg / KickConstants.CAM_ORBIT_START_DEG, 0.0, 1.0)
	var look := ahead.lerp(posts, 0.35 * (1.0 - side))
	return look.lerp(ball, KickConstants.CAM_LOOK_BALL_WEIGHT * side)


func _ball_cam_pose() -> Dictionary:
	var ball := _ball_position()
	var post_x := 0.0
	if _crossbar != null:
		post_x = _crossbar.position.x
	var orbit_deg := _ball_cam_orbit_deg()
	var orbit := deg_to_rad(orbit_deg)
	var back := KickConstants.CAM_CHASE_BACK
	var chase_pos := Vector3(
		ball.x + back * sin(orbit),
		maxf(ball.y + KickConstants.CAM_CHASE_UP, KickConstants.CAM_CHASE_MIN_Y),
		maxf(ball.z + back * cos(orbit), KickConstants.CAM_STOP_BEFORE_POSTS)
	)
	var look := ball_cam_look(ball, post_x, orbit_deg)
	return {"position": chase_pos, "look": look, "fov": KickConstants.CAM_CHASE_FOV}


func _place_camera() -> void:
	# The camera rides with the tee. It looks along the tee's line, not at the posts,
	# so a left spot leaves the posts on the right of the screen and a right spot does the opposite.
	# A live ball cam blends toward the chase pose. Sky, far, and the sun stay on the kicker's rig.
	_update_cam_weight()
	var rig := camera_rig(logic.kick_distance, logic.start_lateral_yards)
	var p0: Vector3 = rig["position"]
	var l0: Vector3 = rig["look"]
	var f0 := float(rig["fov"])
	var chase := _ball_cam_pose()
	if _cam_hold_on and logic.phase == KickLogic.Phase.RESULT:
		chase = _cam_hold
	var chase_pos: Vector3 = chase["position"]
	var chase_look: Vector3 = chase["look"]
	var at := p0.lerp(chase_pos, cam_w)
	var look := l0.lerp(chase_look, cam_w)
	if not _shot_cam_hold:
		_camera.position = at
		_camera.fov = lerpf(f0, float(chase["fov"]), cam_w)
		if look.distance_squared_to(at) > 0.0025:
			_camera.look_at(look, Vector3.UP)
	_camera.far = maxf(400.0, p0.z + 80.0)
	_frame_sky(rig)
	_place_weather()
	_place_blimp(rig)
	_place_plane(rig)
	var sun := $Sun as DirectionalLight3D
	if sun != null:
		sun.directional_shadow_max_distance = maxf(160.0, p0.z + 40.0)


const YARD_PIXEL_SIZE := 0.0105
const YARD_WORLD_H := 0.756
const YARD_MIN_PX := 7.0
const YARD_TARGET_PX := 13.0
const YARD_MAX_SCALE := 12.0
const YARD_NEAR_YARDS := 80.0
const YARD_GAP_RATIO := 0.46
# Sidelines are the white lines at ±25 (the grass is 54 yards wide). The old
# columns sat at ±5.6, between the hash and the wide spot, so a 62 sat on the cone.
# 15 yards off center is 10 yards inside that sideline, clear of every kick spot.
const FIELD_SIDELINE_X := 25.0
const YARD_NUMBER_X := 15.0
# Cull still measures at the old column so the C3B set of numbers does not change.
const YARD_MEASURE_X := 5.6


func yard_line_rank(span: float, yard: float) -> int:
	# 5 and 10 stay on a 35 or 75. Farther fields drop a line before it becomes a grill.
	var y := int(round(yard))
	if y < 0 or float(y) > span + 0.01:
		return 0
	if span <= YARD_NEAR_YARDS:
		if y % 5 != 0:
			return 0
		return 10 if y % 10 == 0 else 5
	var gap5 := _pixels_per_yard(span, float(y)) * 5.0
	if y % 5 == 0 and gap5 >= 5.2:
		return 10 if y % 10 == 0 else 5
	if y % 10 == 0 and gap5 * 2.0 >= 4.2:
		return 10
	if y % 50 == 0 and gap5 * 10.0 >= 3.8:
		return 50
	if y % 100 == 0 and gap5 * 20.0 >= 3.0:
		return 100
	return 0


func hash_tick_spacing(span: float, yard: float) -> int:
	# 1 means every yard. 0 means no tick here. The two rows stay at the post x.
	var y := int(round(yard))
	if y < 0 or float(y) > span + 0.01:
		return 0
	if span <= YARD_NEAR_YARDS:
		return 1
	var ppy := _pixels_per_yard(span, float(y))
	if ppy >= 3.2:
		return 1
	if y % 5 == 0 and ppy * 5.0 >= 5.0:
		return 5
	if y % 10 == 0 and ppy * 10.0 >= 4.0:
		return 10
	if y % 50 == 0 and ppy * 50.0 >= 4.0:
		return 50
	if y % 100 == 0 and ppy * 100.0 >= 2.5:
		return 100
	return 0


func yard_numbers_for(span: float) -> PackedInt32Array:
	var result := PackedInt32Array()
	for item in _yard_plan(span):
		result.append(int(item["yard"]))
	return result


func yard_number_scale(span: float, yard: int) -> float:
	for item in _yard_plan(span):
		if int(item["yard"]) == yard:
			return float(item["scale"])
	return 1.0


func yard_numbers_overlap(span: float) -> bool:
	var plan := _yard_plan(span)
	if plan.size() < 2:
		return false
	for index in plan.size() - 1:
		var a: Dictionary = plan[index]
		var b: Dictionary = plan[index + 1]
		var az := float(a["yard"])
		var bz := float(b["yard"])
		var gap := _number_gap(span, az, bz)
		var height := _shown_px(span, az, float(a["scale"])) + _shown_px(span, bz, float(b["scale"]))
		if gap <= height * _gap_ratio(span):
			return true
	return false


# Closest ~80 yards stay on every 10 while a 7px digit still clears the next one.
# After that, every 50. A 50 that would overlap or sit under 7px is skipped, and the
# next mark is a 100. Far marks grow toward 13px when the gap allows it, and they stop
# before they stack on the posts. A 35 or a 75 keeps every 10 all the way, shrinking a
# far digit instead of dropping it.
func _yard_plan(span: float) -> Array:
	var plan: Array = []
	var marks := _ten_yard_marks(span)
	if span <= YARD_NEAR_YARDS + 0.01:
		return _pack_required(span, marks)
	var near_floor := span - YARD_NEAR_YARDS
	for yard in marks:
		if yard != int(round(span)) and float(yard) < near_floor - 0.5:
			break
		if not _fits_fixed(span, float(yard), plan, 1.0):
			break
		var full: Dictionary = {"yard": yard, "scale": 1.0}
		plan.append(full)
	# Every 50 from here to the posts. Skip a mark that would overlap or sit under 7px.
	# What remains is every 50 where it fits, and every 100 (or wider) where it does not.
	var cursor := _next_below(_plan_last(plan), 50, span)
	var guard := 0
	while cursor >= 50 and guard < 40:
		guard += 1
		var scale := _best_far_scale(span, float(cursor), plan, float(cursor - 50))
		if scale > 0.0:
			var kept: Dictionary = {"yard": cursor, "scale": scale}
			plan.append(kept)
		cursor -= 50
	return plan


func _ten_yard_marks(span: float) -> PackedInt32Array:
	var result := PackedInt32Array()
	var tee := int(round(span))
	if tee >= 10:
		result.append(tee)
	var z := int(floor(span / 10.0)) * 10
	if z >= tee:
		z -= 10
	while z >= 10:
		result.append(z)
		z -= 10
	return result


func _pack_required(span: float, marks: PackedInt32Array) -> Array:
	# Every mark stays. Far digits shrink until each pair clears the gap.
	var heights: Array = []
	for yard in marks:
		heights.append(_number_px(span, float(yard)))
	for _pass in 24:
		var dirty := false
		for index in range(1, marks.size()):
			var gap := _number_gap(span, float(marks[index - 1]), float(marks[index]))
			var limit := (gap - 0.15) / _gap_ratio(span)
			var prev_h: float = float(heights[index - 1])
			var here_h: float = float(heights[index])
			if prev_h + here_h <= limit:
				continue
			dirty = true
			var overflow := prev_h + here_h - limit
			var far_floor := 1.6
			var cut := minf(overflow, maxf(0.0, here_h - far_floor))
			heights[index] = here_h - cut
			overflow -= cut
			if overflow > 0.01:
				heights[index - 1] = prev_h - overflow
		if not dirty:
			break
	var plan: Array = []
	for index in marks.size():
		var natural := _number_px(span, float(marks[index]))
		var scale := 1.0
		if natural > 0.01:
			scale = minf(1.0, float(heights[index]) / natural)
		var entry: Dictionary = {"yard": int(marks[index]), "scale": maxf(scale, 0.05)}
		plan.append(entry)
	return plan


func _fits_fixed(span: float, z: float, plan: Array, scale: float) -> bool:
	var height := _shown_px(span, z, scale)
	if height < YARD_MIN_PX:
		return false
	if plan.is_empty():
		return true
	var prev: Dictionary = plan[plan.size() - 1]
	var prev_px := _shown_px(span, float(prev["yard"]), float(prev["scale"]))
	var gap := _number_gap(span, float(prev["yard"]), z)
	return gap > (height + prev_px) * YARD_GAP_RATIO


func _best_far_scale(span: float, z: float, plan: Array, next_z: float) -> float:
	var natural := _number_px(span, z)
	if natural < 0.05:
		return 0.0
	var room := YARD_TARGET_PX
	if not plan.is_empty():
		var prev: Dictionary = plan[plan.size() - 1]
		var prev_px := _shown_px(span, float(prev["yard"]), float(prev["scale"]))
		var gap := _number_gap(span, float(prev["yard"]), z)
		room = gap / YARD_GAP_RATIO - prev_px - 0.45
	var own := minf(YARD_TARGET_PX, minf(natural * YARD_MAX_SCALE, room))
	# Leave a 7px slot for the next mark when the gap can actually hold two.
	if next_z >= 50.0:
		var ahead := _number_gap(span, z, next_z)
		var pair := ahead / YARD_GAP_RATIO - 0.45
		if pair >= YARD_MIN_PX * 2.0 + 1.6:
			own = minf(own, pair - YARD_MIN_PX - 0.8)
	if own < YARD_MIN_PX:
		return 0.0
	return own / natural


func _plan_last(plan: Array) -> int:
	if plan.is_empty():
		return -1
	var last: Dictionary = plan[plan.size() - 1]
	return int(last["yard"])


func _next_below(yard: int, step: int, span: float) -> int:
	if yard < 0:
		return int(floor(span / float(step))) * step
	return int(floor(float(yard - 1) / float(step))) * step


func _gap_ratio(span: float) -> float:
	# A 35 or 75 has to keep every 10. The ink is shorter than the em box, so those
	# required digits may sit closer than a long-field mark.
	if span <= YARD_NEAR_YARDS + 0.01:
		return 0.22
	return YARD_GAP_RATIO


func _shown_px(span: float, z: float, scale: float) -> float:
	return _number_px(span, z) * scale


func _number_gap(span: float, a: float, b: float) -> float:
	var ya := _screen_y(span, Vector3(YARD_MEASURE_X, 1.1, a))
	var yb := _screen_y(span, Vector3(YARD_MEASURE_X, 1.1, b))
	if ya < 0.0 or yb < 0.0:
		return 0.0
	return absf(ya - yb)


func _yard_line_thickness(span: float, yard: float, rank: int) -> float:
	if span <= YARD_NEAR_YARDS:
		return 0.16 if rank >= 10 else 0.10
	var ppy := maxf(_pixels_per_yard(span, yard), 0.05)
	var target := 2.05 if rank >= 10 else 1.55
	return clampf(target / ppy, 0.08, 0.2)


func _yard_line_alpha(span: float, yard: float, rank: int) -> float:
	if span <= YARD_NEAR_YARDS:
		return 1.0 if rank >= 10 else 0.82
	var gap := _pixels_per_yard(span, yard) * float(rank)
	var floor_gap := 3.0
	if rank == 5:
		floor_gap = 5.2
	elif rank == 10:
		floor_gap = 4.2
	elif rank == 50:
		floor_gap = 3.8
	var fade := clampf((gap - floor_gap) / 3.5, 0.0, 1.0)
	var base := 0.78 if rank == 5 else 1.0
	return base * lerpf(0.4, 1.0, fade)


func _hash_thickness(span: float, yard: float) -> float:
	if span <= YARD_NEAR_YARDS:
		return 0.08
	var ppy := maxf(_pixels_per_yard(span, yard), 0.05)
	return clampf(1.7 / ppy, 0.06, 0.22)


func _center_tick(span: float, yard: float, spacing: int) -> bool:
	if spacing != 1 or int(round(yard)) % 5 == 0:
		return false
	if span <= YARD_NEAR_YARDS:
		return true
	return _pixels_per_yard(span, yard) >= 4.0


func _pixels_per_yard(span: float, z: float) -> float:
	var a := _screen_y(span, Vector3(0.0, 0.05, z))
	var b := _screen_y(span, Vector3(0.0, 0.05, z + 1.0))
	if a < 0.0 or b < 0.0:
		return 0.0
	return absf(a - b)


func _number_px(span: float, z: float) -> float:
	var a := _screen_y(span, Vector3(YARD_MEASURE_X, 1.1, z))
	var b := _screen_y(span, Vector3(YARD_MEASURE_X, 1.1 + YARD_WORLD_H, z))
	if a < 0.0 or b < 0.0:
		return 0.0
	return absf(a - b)


func _screen_y(span: float, point: Vector3) -> float:
	var rig := camera_rig(span, 0.0)
	var cam: Vector3 = rig["position"]
	var look: Vector3 = rig["look"]
	var back := cam - look
	if back.length_squared() < 0.001:
		return -1.0
	back = back.normalized()
	var right := Vector3.UP.cross(back)
	if right.length_squared() < 0.0001:
		right = Vector3(1.0, 0.0, 0.0)
	right = right.normalized()
	var up := back.cross(right).normalized()
	var rel := point - cam
	var depth := rel.dot(-back)
	if depth <= 0.2:
		return -1.0
	var ndc := (rel.dot(up) / depth) / tan(deg_to_rad(float(rig["fov"]) * 0.5))
	return (0.5 - ndc * 0.5) * KickConstants.WINDOW_HEIGHT


func _yard_sign(x: float, z: float, label: String, scale: float = 1.0) -> void:
	var sign := Label3D.new()
	sign.text = label
	sign.font_size = 72
	sign.pixel_size = YARD_PIXEL_SIZE * scale
	sign.modulate = Color(0.95, 0.96, 0.92)
	sign.outline_size = 8
	sign.outline_modulate = Color(0.05, 0.12, 0.05)
	var world_h := YARD_WORLD_H * maxf(scale, 0.05)
	var center_y := 1.1
	var bottom := center_y - world_h * 0.5
	if bottom < 0.2:
		center_y += 0.2 - bottom
	sign.position = Vector3(x, center_y, z)
	# Face the kicker so the number is not backwards.
	sign.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	var parent: Node3D = _marks if _marks != null else _world
	parent.add_child(sign)


func _box(size: Vector3, pos: Vector3, color: Color) -> void:
	var body := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	body.mesh = mesh
	body.position = pos
	body.material_override = _mat(color, 0.92)
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_world.add_child(body)


func _mat(color: Color, rough: float) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = rough
	return mat
