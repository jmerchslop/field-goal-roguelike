class_name KickSfx
extends Node

# Jordan's sound pack. One file per event, no back-to-back repeat when a pool
# has more than one file. Every player uses the Special Effects bus ("SFX").
# A missing file or a whole missing pool is skipped.

const BUS := "SFX"

const POOL_NAMES := {
	"footsteps": ["approachfootsteps1", "approachfootsteps2"],
	"ballcontact": ["ballcontact1", "ballcontact2"],
	"shank": ["shankedkick", "shankedkick2"],
	"air_bad": ["badaccuracykick", "badaccuracykick2", "badaccuracykick3"],
	"air_good": ["goodaccuracykick", "goodaccuracykick2"],
	"air_perfect": ["perfectaccuracykick", "perfectaccuracykick2"],
	"doink": ["goalpostdoink1"],
	"wallhit": ["wallhit_b"],
	"wallslide": ["wallslide_c"],
	"windgust": ["windgust_b"],
	"menu": ["menuclick1", "menuclick2", "menuclick3"],
	"ui": ["menuclick1", "menuclick2", "menuclick3"],
	"cheer": ["crowdcheer1", "crowdcheer2", "crowdcheer3", "crowdcheer4"],
	"groan": ["crowdgroan1", "crowdgroan2"],
	"ooh": ["crowdooh1"],
	"clock_count_5": ["clockcount5"],
	"clock_count_4": ["clockcount4"],
	"clock_count_3": ["clockcount3"],
	"clock_count_2": ["clockcount2"],
	"clock_count_1": ["clockcount1"],
	"clock_buzzer": ["clockbuzzer1"],
	"mud": ["mudsquelch1", "mudsquelch2", "mudsquelch3", "mudsquelch4", "mudsquelch5"],
}

const CROWD_BUS := "Crowd"

const MENU_CONTEXTS: Array[String] = ["title", "menu", "options", "select", "records"]
const UI_CONTEXTS: Array[String] = ["offer", "shop", "belt", "curse", "mulligan"]

var played: Array[Dictionary] = []
var play_calls := 0
var kick_footsteps := false
var kick_contact := false
var kick_airborne := false
var kick_doink := false
var kick_wall := false
var kick_gust := false
var airborne_stops := 0
# Contact plays at the strike. Air follows a moment later so the thud is heard.
const AIR_AFTER_CONTACT_SEC := 0.12
var _air_wait := -1.0
var _air_pool := ""

var _rng := RandomNumberGenerator.new()
var _pools: Dictionary = {}
var _last: Dictionary = {}
var _streams: Dictionary = {}
var _players: Dictionary = {}
var _air: AudioStreamPlayer
var _crowd_logged := {}
var _mud_logged := false
var _mud_done := false
var last_length := 0.0
const BRIDGE_VOICES := 2
var bridge_state := "idle"
var bridge_slides := 0


func _ready() -> void:
	_rng.randomize()
	_ensure_players()
	scan()


func _ensure_players() -> void:
	if _air != null:
		_assign_bus(_air)
		for pool in _players.keys():
			if pool == "cheer" or pool == "groan" or pool == "ooh":
				_assign_crowd(_players[pool])
			else:
				_assign_bus(_players[pool])
		return
	_air = _make_player("Airborne")
	for pool in ["footsteps", "ballcontact", "shank", "doink", "wallhit", "wallslide", "windgust", "menu", "ui", "cheer", "groan", "ooh", "clock_count_5", "clock_count_4", "clock_count_3", "clock_count_2", "clock_count_1", "clock_buzzer", "mud"]:
		_players[pool] = _make_player(pool)
	for pool in ["cheer", "groan", "ooh"]:
		_assign_crowd(_players[pool])
	_players["wallslide"].max_polyphony = BRIDGE_VOICES
	# Menu clicks and in-game clicks share one voice, so a click never stacks on a click.
	_players["ui"] = _players["menu"]
	_players["air_bad"] = _air
	_players["air_good"] = _air
	_players["air_perfect"] = _air


func _assign_bus(player: AudioStreamPlayer) -> void:
	if player == null:
		return
	player.bus = BUS
	player.pitch_scale = 1.0


func _assign_crowd(player: AudioStreamPlayer) -> void:
	if player == null:
		return
	player.bus = CROWD_BUS
	player.pitch_scale = 1.0


func _bus_for(pool: String) -> String:
	if pool == "cheer" or pool == "groan" or pool == "ooh":
		return CROWD_BUS
	return BUS


func _make_player(node_name: String) -> AudioStreamPlayer:
	var player := AudioStreamPlayer.new()
	player.name = node_name
	player.bus = BUS
	player.pitch_scale = 1.0
	player.volume_db = 0.0
	add_child(player)
	return player


# Ignore spaces, underscores, hyphens, and case. The pack spells one file "footseps".
static func normalize_stem(file_name: String) -> String:
	var stem := file_name.get_file().get_basename()
	var flat := stem.to_lower().replace(" ", "").replace("_", "").replace("-", "")
	return flat.replace("footseps", "footsteps")


static func context_pool(context: String) -> String:
	if MENU_CONTEXTS.has(context):
		return "menu"
	if UI_CONTEXTS.has(context):
		return "ui"
	return ""


static func airborne_pool(error: float, perfect_band: float, good_band: float, perfect_lock: bool) -> String:
	if perfect_lock or absf(error) <= perfect_band:
		return "air_perfect"
	if absf(error) <= good_band:
		return "air_good"
	return "air_bad"


func scan(root: String = "res://") -> void:
	var found: Dictionary = {}
	_walk(root, found)
	_pools.clear()
	for pool in POOL_NAMES.keys():
		var files: Array[String] = []
		for alias in POOL_NAMES[pool]:
			var key := normalize_stem(str(alias))
			if not found.has(key):
				continue
			var path := str(found[key])
			if files.has(path):
				continue
			files.append(path)
			if not _streams.has(path):
				var stream: Resource = load(path)
				if stream != null:
					_streams[path] = stream
		_pools[pool] = files


func files_of(pool: String) -> Array:
	return _pools.get(pool, [])


func begin_kick() -> void:
	airborne_stops += 1
	_air_wait = -1.0
	_air_pool = ""
	if _air != null:
		_air.stop()
	kick_footsteps = false
	kick_contact = false
	kick_airborne = false
	kick_doink = false
	kick_wall = false
	kick_gust = false
	_mud_done = false


func mud_plant() -> String:
	if _mud_done:
		return ""
	_mud_done = true
	var file := play_pool("mud")
	if file == "" and files_of("mud").is_empty():
		_note_mud_missing()
	return file


func _note_mud_missing() -> void:
	if _mud_logged:
		return
	_mud_logged = true
	print("AMB1 missing mud squelch")


func approach() -> String:
	if kick_footsteps:
		return ""
	kick_footsteps = true
	return play_pool("footsteps")


# Contact plus, on a real lock, one airborne cue. A shank never plays ball contact
# or an airborne file. Calling this again on the same kick does not stack another airborne.
func struck(shanked: bool, error: float, perfect_band: float, good_band: float, perfect_lock: bool) -> String:
	if kick_contact:
		return ""
	kick_contact = true
	if shanked:
		return play_pool("shank")
	var contact := play_pool("ballcontact")
	if not kick_airborne:
		_air_pool = airborne_pool(error, perfect_band, good_band, perfect_lock)
		_air_wait = AIR_AFTER_CONTACT_SEC
	return contact


func tick(delta: float) -> void:
	if _air_wait < 0.0:
		return
	_air_wait -= delta
	if _air_wait > 0.0:
		return
	_air_wait = -1.0
	if kick_airborne or _air_pool == "":
		return
	kick_airborne = true
	play_pool(_air_pool)


func post() -> String:
	if kick_doink:
		return ""
	kick_doink = true
	return play_pool("doink")


func wall() -> String:
	if kick_wall:
		return ""
	kick_wall = true
	return play_pool("wallhit")


func bridge_slide() -> String:
	_ensure_players()
	var player: AudioStreamPlayer = _players.get("wallslide")
	if player != null and player.stream_paused:
		player.stream_paused = false
	var file := play_pool("wallslide")
	if file != "":
		bridge_slides += 1
		bridge_state = "sliding"
	return file


func bridge_hold(on: bool) -> void:
	var player: AudioStreamPlayer = _players.get("wallslide")
	if player == null:
		return
	if on:
		if bridge_state == "sliding":
			player.stream_paused = true
			bridge_state = "held"
	elif bridge_state == "held":
		player.stream_paused = false
		bridge_state = "sliding"


func bridge_stop() -> void:
	if bridge_state == "idle":
		return
	bridge_state = "idle"
	var player: AudioStreamPlayer = _players.get("wallslide")
	if player == null:
		return
	player.stream_paused = false
	player.stop()


func gust() -> String:
	if kick_gust:
		return ""
	kick_gust = true
	return play_pool("windgust")


func cue(context: String) -> String:
	var pool := context_pool(context)
	if pool == "":
		return ""
	return play_pool(pool)


func play_pool(pool: String) -> String:
	var path := _pick(pool)
	if path == "":
		if pool == "cheer" or pool == "groan" or pool == "ooh":
			_note_crowd_missing(pool)
		return ""
	var stream: Resource = _streams.get(path)
	_ensure_players()
	var player: AudioStreamPlayer = _players.get(pool)
	if player != null and stream != null and is_inside_tree():
		player.stream = stream
		player.bus = _bus_for(pool)
		player.pitch_scale = 1.0
		player.play()
		play_calls += 1
		last_length = float(stream.get_length())
	played.append({"pool": pool, "file": path.get_file()})
	return path.get_file()


func _note_crowd_missing(pool: String) -> void:
	if _crowd_logged.has(pool):
		return
	_crowd_logged[pool] = true
	print("CAM1 missing crowd %s" % pool)


static func crowd_pick(result: String, shanked: bool, bank: bool, practice: bool) -> String:
	if practice or shanked or result == "":
		return ""
	if result == "GOOD" or bank or result == "BONUS RING":
		return "cheer"
	if result == "DOINK":
		return "ooh"
	if result == "SHORT" or result == "WALL" or result.begins_with("WIDE"):
		return "groan"
	return ""


func play_crowd_reaction(result: String, shanked: bool, bank: bool, practice: bool) -> String:
	last_length = 0.0
	var pick := crowd_pick(result, shanked, bank, practice)
	if pick == "":
		return ""
	var pool := pick
	if pool == "ooh" and files_of("ooh").is_empty():
		_note_crowd_missing("ooh")
		pool = "groan"
	return play_pool(pool)


func player_bus(pool: String) -> String:
	_ensure_players()
	var player: AudioStreamPlayer = _players.get(pool)
	if player == null:
		return ""
	return player.bus


func _pick(pool: String) -> String:
	var files: Array = _pools.get(pool, [])
	if files.is_empty():
		return ""
	if files.size() == 1:
		_last[pool] = files[0]
		return str(files[0])
	var previous := str(_last.get(pool, ""))
	var choice := str(files[_rng.randi() % files.size()])
	var spins := 0
	while choice == previous and spins < 8:
		choice = str(files[_rng.randi() % files.size()])
		spins += 1
	if choice == previous:
		for file in files:
			if str(file) != previous:
				choice = str(file)
				break
	_last[pool] = choice
	return choice


func _walk(path: String, found: Dictionary) -> void:
	var dir := DirAccess.open(path)
	if dir == null:
		return
	dir.list_dir_begin()
	var name := dir.get_next()
	while name != "":
		if not name.begins_with("."):
			var full := path.path_join(name)
			if dir.current_is_dir():
				_walk(full, found)
			elif AssetWalk.is_audio_name(name):
				var source := AssetWalk.source_path(path, name)
				var key := normalize_stem(AssetWalk.source_name(name))
				if not found.has(key):
					found[key] = source
		name = dir.get_next()
	dir.list_dir_end()
