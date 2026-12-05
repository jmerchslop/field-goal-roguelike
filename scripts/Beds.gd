extends Node

# Crowd bed on the field, menu theme on the menu screens.
# A missing file is silent. It is logged once.

const CROWD_PATH := "res://audio/ambience/crowd_loop.ogg"
const MUSIC_PATH := "res://audio/music/main_menu_theme.ogg"
const PLAY_PATH := "res://audio/music/gameplay_kick_a.ogg"
const BOSS_PATH := "res://audio/music/boss_a.ogg"
const SHOP_PATH := "res://audio/music/vitamin_shop_a.ogg"
const RAIN_PATH := "res://audio/ambience/rain_loop.ogg"
const MONSOON_PATH := "res://audio/ambience/monsoon_loop.ogg"
const SNOW_PATH := "res://audio/ambience/snow_loop.ogg"
const WIND_PATH := "res://audio/ambience/wind_loop.ogg"
const WEATHER_RAIN_GAIN := 0.55
const WEATHER_MONSOON_GAIN := 0.80
const WEATHER_SNOW_GAIN := 0.45
const WIND_LOOP_GAIN := 0.40
const WIND_LOOP_FULL_MPH := 15.0
const CROWD_BOSS_GAIN := 1.20
const FADE_SEC := 1.0
const CROSSFADE_SEC := 1.0
const MUSIC_DUCK_DB := 6.0
const CAM_DUCK_SEC := 0.30
const REACTION_UP_SEC := 0.80
const SHOP_LEVEL := 0.50

var music_player: AudioStreamPlayer
var crowd_player: AudioStreamPlayer
var music_ready := false
var crowd_ready := false
var _music_gain := 0.0
var _crowd_gain := 0.0
var _music_target := 0.0
var _crowd_target := 0.0
var _duck := 1.0
var _duck_target := 1.0
var _duck_sec := 0.40
var duck_time_scale := 1.0
var _swell_left := -1.0
var _after_swell_sec := 0.20
var _logged := {}
var field_a: AudioStreamPlayer
var field_b: AudioStreamPlayer
var shop_player: AudioStreamPlayer
var play_ready := false
var boss_ready := false
var _play_stream: AudioStream
var _boss_stream: AudioStream
var _field_gain: Array[float] = [0.0, 0.0]
var _field_target: Array[float] = [0.0, 0.0]
var _field_index := 0
var _field_kind := ""
var _field_armed: Array[bool] = [false, false]
var _field_level := 0.0
var _shop_stream: AudioStream
var shop_ready := false
var _shop_gain := 0.0
var _shop_target := 0.0
var _shop_visit := false
var _shop_hold := false
var _field_held := false
var _field_starts := 0
var _music_duck := 1.0
var _music_duck_target := 1.0
var _music_duck_sec := CAM_DUCK_SEC
var _music_hold := -1.0
var weather_a: AudioStreamPlayer
var weather_b: AudioStreamPlayer
var wind_player: AudioStreamPlayer
var _rain_stream: AudioStream
var _monsoon_stream: AudioStream
var _snow_stream: AudioStream
var _wind_stream: AudioStream
var rain_ready := false
var monsoon_ready := false
var snow_ready := false
var wind_ready := false
var _wx_gain: Array[float] = [0.0, 0.0]
var _wx_target: Array[float] = [0.0, 0.0]
var _wx_kind: Array[String] = ["", ""]
var _wx_path: Array[String] = ["", ""]
var _wx_index := 0
var _weather_kind := ""
var _weather_target := 0.0
var _wind_gain := 0.0
var _wind_target := 0.0
var _boss_gain := 1.0
var _boss_target := 1.0


func _ready() -> void:
	boot()


func boot() -> void:
	if music_player != null:
		return
	music_player = _make_player("MusicBed", "Music")
	crowd_player = _make_player("CrowdBed", "Crowd")
	var music := _load_bed(MUSIC_PATH, "menu theme")
	var crowd := _load_bed(CROWD_PATH, "crowd bed")
	if music != null:
		music_player.stream = music
		music_ready = true
	if crowd != null:
		crowd_player.stream = crowd
		crowd_ready = true
	field_a = _make_player("FieldA", "Music")
	field_b = _make_player("FieldB", "Music")
	_play_stream = _load_bed(PLAY_PATH, "kick loop")
	_boss_stream = _load_bed(BOSS_PATH, "boss loop")
	play_ready = _play_stream != null
	boss_ready = _boss_stream != null
	shop_player = _make_player("ShopA", "Music")
	_shop_stream = _load_bed(SHOP_PATH, "shop loop")
	shop_ready = _shop_stream != null
	if shop_ready and shop_player != null:
		shop_player.stream = _shop_stream
	weather_a = _make_player("WeatherA", "SFX")
	weather_b = _make_player("WeatherB", "SFX")
	wind_player = _make_player("WindBed", "SFX")
	_rain_stream = _load_bed(RAIN_PATH, "rain loop")
	_monsoon_stream = _load_bed(MONSOON_PATH, "monsoon loop")
	_snow_stream = _load_bed(SNOW_PATH, "snow loop")
	_wind_stream = _load_bed(WIND_PATH, "wind loop")
	rain_ready = _rain_stream != null
	monsoon_ready = _monsoon_stream != null
	snow_ready = _snow_stream != null
	wind_ready = _wind_stream != null
	if wind_player != null:
		wind_player.stream = _wind_stream


func _process(delta: float) -> void:
	_follow_screen()
	_music_gain = move_toward(_music_gain, _music_target, delta / FADE_SEC)
	_crowd_gain = move_toward(_crowd_gain, _crowd_target, delta / FADE_SEC)
	tick_duck(delta)
	tick_field(delta)
	tick_ambience(delta)
	_apply(music_player, _music_gain, music_ready)
	_apply(crowd_player, _crowd_gain * _boss_gain * _duck, crowd_ready)
	_apply_field(field_a, _field_gain[0] * _music_duck, 0)
	_apply_field(field_b, _field_gain[1] * _music_duck, 1)
	_apply(shop_player, _shop_gain, shop_ready)
	_apply(weather_a, _wx_gain[0], weather_a != null and weather_a.stream != null)
	_apply(weather_b, _wx_gain[1], weather_b != null and weather_b.stream != null)
	_apply(wind_player, _wind_gain, wind_ready)


func tick_duck(delta: float) -> void:
	var duck_delta := delta * maxf(duck_time_scale, 0.0)
	if _swell_left >= 0.0:
		_swell_left -= duck_delta
		if _swell_left <= 0.0:
			_swell_left = -1.0
			set_duck(1.0, _after_swell_sec)
	_duck = move_toward(_duck, _duck_target, duck_delta / maxf(_duck_sec, 0.001))


func set_duck(target: float, seconds: float) -> void:
	_duck_target = target
	_duck_sec = maxf(seconds, 0.001)


func duck_now() -> float:
	return _duck


func crowd_gain() -> float:
	return _crowd_gain * _duck


func bed_gain() -> float:
	return _crowd_gain


func begin_flight_duck() -> void:
	_swell_left = -1.0
	set_duck(0.25, 0.40)


func begin_result_duck(make: bool, files_ready: bool) -> void:
	_swell_left = -1.0
	if make and not files_ready:
		set_duck(1.35, 0.05)
		_swell_left = 0.6
		_after_swell_sec = 0.2
		return
	if not files_ready:
		set_duck(1.0, 1.4)
		return
	set_duck(1.0, 0.8)


func tick_field(delta: float) -> void:
	for index in 2:
		_field_gain[index] = move_toward(_field_gain[index], _field_target[index], delta / CROSSFADE_SEC)
	_shop_gain = move_toward(_shop_gain, _shop_target, delta / CROSSFADE_SEC)
	if _music_hold >= 0.0:
		_music_hold -= delta
		if _music_hold <= 0.0:
			_music_hold = -1.0
			release_music_duck()
	_music_duck = move_toward(_music_duck, _music_duck_target, delta / maxf(_music_duck_sec, 0.001))
	_start_if_ready(field_a, 0)
	_start_if_ready(field_b, 1)


func music_duck_gain() -> float:
	return db_to_linear(-MUSIC_DUCK_DB)


func music_duck_db() -> float:
	return linear_to_db(maxf(_music_duck, 0.0001))


func begin_cam_music_duck() -> void:
	_music_hold = -1.0
	_music_duck_target = music_duck_gain()
	_music_duck_sec = CAM_DUCK_SEC
	print("MUSIC1 duck -%.1f dB over %.2f s" % [MUSIC_DUCK_DB, CAM_DUCK_SEC])


func release_music_duck() -> void:
	_music_hold = -1.0
	_music_duck_target = 1.0
	_music_duck_sec = REACTION_UP_SEC
	print("MUSIC1 recover over %.2f s" % REACTION_UP_SEC)


func note_crowd_reaction(cam_live: bool, seconds: float) -> void:
	if seconds <= 0.05:
		if cam_live:
			release_music_duck()
		return
	if not cam_live:
		begin_cam_music_duck()
	_music_hold = seconds


func field_track() -> String:
	var player := field_a if _field_index == 0 else field_b
	if player == null or not player.has_meta("track"):
		return ""
	return str(player.get_meta("track"))


func field_starts() -> int:
	return _field_starts


func field_gain_at(index: int) -> float:
	return _field_gain[index]


func set_field_level(level: float) -> void:
	_field_level = level
	if _field_kind == "":
		return
	_field_target[_field_index] = level


func select_kick(boss: bool) -> void:
	var kind := "boss" if boss else "play"
	var path := BOSS_PATH if boss else PLAY_PATH
	var ready := boss_ready if boss else play_ready
	if not ready:
		note_missing(path, "boss loop" if boss else "kick loop")
		return
	if kind == _field_kind and _field_armed[_field_index]:
		_field_target[_field_index] = _field_level
		return
	var next := _field_index
	if _field_kind != "" and kind != _field_kind:
		next = 1 - _field_index
		_field_target[_field_index] = 0.0
		print("MUSIC1 crossfade %.2f s" % CROSSFADE_SEC)
	var dest := field_a if next == 0 else field_b
	dest.stream = _boss_stream if boss else _play_stream
	dest.set_meta("track", path)
	_field_armed[next] = true
	_field_starts += 1
	_field_gain[next] = 0.0 if next != _field_index else _field_gain[next]
	_field_target[next] = _field_level
	_field_index = next
	_field_kind = kind
	_start_if_ready(dest, next)
	print("MUSIC1 %s" % path.get_file())


func reset_duck() -> void:
	_swell_left = -1.0
	_duck = 1.0
	_duck_target = 1.0
	_duck_sec = 0.40
	duck_time_scale = 1.0
	_music_duck = 1.0
	_music_duck_target = 1.0
	_music_duck_sec = CAM_DUCK_SEC
	_music_hold = -1.0


func note_missing(path: String, label: String) -> void:
	if _logged.has(path):
		return
	_logged[path] = true
	print("AU1 missing %s: %s" % [label, path])


func sync_board(board) -> void:
	_apply_screen(board)


func _follow_screen() -> void:
	if not is_inside_tree():
		return
	var board = get_tree().current_scene
	if board == null:
		return
	_apply_screen(board)


func _apply_screen(board) -> void:
	if board == null:
		return
	var front = board.get("front")
	if front == null:
		return
	var selecting := bool(board.get("selecting"))
	var records := bool(board.get("showing_records"))
	var screen = front.screen
	var on_field: bool = screen == FrontEnd.Screen.PLAY and not selecting and not records
	var on_menu: bool = not on_field
	_music_target = 1.0 if on_menu else 0.0
	_crowd_target = 1.0 if on_field else 0.0
	var run = board.get("run")
	var ended := false
	var shopping := false
	var boss := false
	if run != null:
		var phase = run.get("phase")
		ended = phase == RunLogic.Phase.WIN or phase == RunLogic.Phase.GAME_OVER or phase == RunLogic.Phase.FAR
		shopping = bool(run.get("awaiting_shop"))
		boss = bool(run.call("is_boss"))
	if not on_field or ended:
		set_field_level(0.0)
		_set_shop_visit(false)
	else:
		select_kick(boss)
		if shopping and shop_ready:
			_set_shop_visit(true)
			set_field_level(0.0)
		else:
			_set_shop_visit(false)
			set_field_level(SHOP_LEVEL if shopping else 1.0)
	if on_menu and not music_ready:
		note_missing(MUSIC_PATH, "menu theme")
	if on_field and not crowd_ready:
		note_missing(CROWD_PATH, "crowd bed")
	_sync_ambience(board, on_field, ended)


func _load_bed(path: String, label: String) -> AudioStream:
	if not ResourceLoader.exists(path):
		note_missing(path, label)
		return null
	var stream = load(path)
	if stream == null:
		note_missing(path, label)
		return null
	if stream is AudioStreamOggVorbis:
		stream.loop = true
	return stream


func _start_if_ready(player: AudioStreamPlayer, index: int) -> void:
	if player == null or not _field_armed[index] or player.stream == null:
		return
	if _field_target[index] <= 0.001 and _field_gain[index] <= 0.001:
		return
	# A paused player reports playing == false. play() would restart at 0.
	if player.stream_paused:
		player.stream_paused = false
		return
	if not player.is_inside_tree() or player.playing:
		return
	player.play()


func _make_player(node_name: String, bus_name: String) -> AudioStreamPlayer:
	var player := AudioStreamPlayer.new()
	player.name = node_name
	player.bus = bus_name
	player.volume_db = -80.0
	add_child(player)
	return player


func _set_shop_visit(open: bool) -> void:
	if open:
		if not _shop_visit:
			_shop_visit = true
			_shop_gain = 0.0
			if shop_player != null and shop_player.playing:
				shop_player.stop()
		_shop_target = 1.0
		_shop_hold = true
		return
	_shop_visit = false
	_shop_hold = false
	_shop_target = 0.0


func shop_target() -> float:
	return _shop_target


func field_level() -> float:
	return _field_level


func _apply_field(player: AudioStreamPlayer, gain: float, index: int) -> void:
	if player == null or player.stream == null:
		return
	var parking := _shop_hold or _field_held
	if gain <= 0.001:
		if parking and _field_armed[index]:
			if player.playing and not player.stream_paused:
				player.stream_paused = true
			if player.stream_paused:
				_field_held = true
			player.volume_db = -80.0
			return
		if player.stream_paused:
			player.stream_paused = false
		if player.playing:
			player.stop()
		player.volume_db = -80.0
		return
	if player.stream_paused:
		player.stream_paused = false
	if index == _field_index:
		_field_held = false
	if not player.playing:
		player.play()
	player.volume_db = linear_to_db(gain)


func _apply(player: AudioStreamPlayer, gain: float, ready: bool) -> void:
	if player == null or not ready:
		return
	if gain <= 0.001:
		if player.playing:
			player.stop()
		player.volume_db = -80.0
		return
	if not player.playing:
		player.play()
	player.volume_db = linear_to_db(gain)


static func weather_plan(weather: String) -> Dictionary:
	if weather == RunLogic.RAIN:
		return {"kind": "rain", "gain": WEATHER_RAIN_GAIN}
	if weather == RunLogic.MONSOON:
		return {"kind": "monsoon", "gain": WEATHER_MONSOON_GAIN}
	if weather == RunLogic.SNOW or weather == RunLogic.ICED:
		return {"kind": "snow", "gain": WEATHER_SNOW_GAIN}
	return {"kind": "", "gain": 0.0}


static func wind_gain_for(mph: float) -> float:
	var scale := clampf(mph / WIND_LOOP_FULL_MPH, 0.0, 1.0)
	return WIND_LOOP_GAIN * scale


func weather_kind() -> String:
	return _weather_kind


func weather_target() -> float:
	return _weather_target


func wind_target() -> float:
	return _wind_target


func boss_crowd_multiplier() -> float:
	return _boss_gain


func crowd_output() -> float:
	return _crowd_gain * _boss_gain * _duck


func weather_armed_path() -> String:
	if _weather_target <= 0.001 or _weather_kind == "":
		return ""
	if _wx_kind[_wx_index] != _weather_kind:
		return ""
	return _wx_path[_wx_index]


func set_boss_lift(on: bool) -> void:
	_boss_target = CROWD_BOSS_GAIN if on else 1.0


func resolved_weather_path(kind: String) -> String:
	if kind == "rain":
		return RAIN_PATH if _rain_stream != null else ""
	if kind == "snow":
		return SNOW_PATH if _snow_stream != null else ""
	if kind == "monsoon":
		if _monsoon_stream != null:
			return MONSOON_PATH
		if _rain_stream != null:
			return RAIN_PATH
	return ""


func tick_ambience(delta: float) -> void:
	_boss_gain = move_toward(_boss_gain, _boss_target, delta / FADE_SEC)
	_wind_gain = move_toward(_wind_gain, _wind_target, delta / FADE_SEC)
	for index in 2:
		_wx_gain[index] = move_toward(_wx_gain[index], _wx_target[index], delta / FADE_SEC)


func _sync_ambience(board, on_field: bool, ended: bool) -> void:
	var run = board.get("run")
	var logic = board.get("logic")
	var live := on_field and not ended
	var weather := ""
	var boss := false
	if run != null:
		weather = str(run.get("weather"))
		boss = bool(run.call("is_boss")) or weather == RunLogic.BIG_GAME
	var mph := 0.0
	if live and logic != null and logic.has_method("effective_wind_mph"):
		mph = float(logic.call("effective_wind_mph"))
	var plan := weather_plan(weather if live else "")
	_retarget_weather(str(plan["kind"]), float(plan["gain"]))
	_wind_target = wind_gain_for(mph) if live else 0.0
	_boss_target = CROWD_BOSS_GAIN if live and boss else 1.0


func _resolved_stream(kind: String) -> AudioStream:
	if kind == "rain":
		return _rain_stream
	if kind == "snow":
		return _snow_stream
	if kind == "monsoon":
		if _monsoon_stream != null:
			return _monsoon_stream
		return _rain_stream
	return null


func _retarget_weather(kind: String, gain: float) -> void:
	_weather_kind = kind
	_weather_target = gain
	if kind == "" or gain <= 0.001:
		_wx_target[0] = 0.0
		_wx_target[1] = 0.0
		return
	var stream := _resolved_stream(kind)
	var path := resolved_weather_path(kind)
	if stream == null or path == "":
		_wx_target[0] = 0.0
		_wx_target[1] = 0.0
		return
	var current := _wx_index
	if _wx_kind[current] == kind and _wx_path[current] == path:
		_wx_target[current] = gain
		_wx_target[1 - current] = 0.0
		return
	var other := 1 - current
	if _wx_kind[other] == kind and _wx_path[other] == path:
		_wx_index = other
		_wx_target[other] = gain
		_wx_target[current] = 0.0
		return
	var player := weather_b if other == 1 else weather_a
	if player == null:
		return
	player.stream = stream
	player.set_meta("path", path)
	_wx_kind[other] = kind
	_wx_path[other] = path
	_wx_index = other
	_wx_target[other] = gain
	_wx_target[current] = 0.0
