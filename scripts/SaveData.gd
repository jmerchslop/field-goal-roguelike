extends Node

# Records and trophies. The in-run loadout is not stored here.
# A missing or broken file falls back to zeros and is rewritten.

const DEFAULT_PATH := "user://save.cfg"
const HOT_HAND_STREAK := 13
const BULLSEYE_TARGET := 250
const TROPHY_IDS: Array = [
	"extra_point",
	"record_breaker",
	"season_complete",
	"closer",
	"hot_hand",
	"bullseye_collector",
]
const LEGACY_TROPHY_IDS: Array = ["fifty_club", "sixty_club", "perfect_quarter"]

var file_path := DEFAULT_PATH
var runs := 0
var wins := 0
var longest_make := 0
var best_score := 0
var makes := 0
var attempts := 0
var middles := 0
var last_end := ""
var kickers := {}
var trophies := {}
var legacy_trophies := {}
var unlocks := {}
var run_slots := {"standard": {}, "endless": {}}
var _f9_at := -10.0
var fresh_unlocks: Array[String] = []


func _ready() -> void:
	load_file()


func load_file() -> void:
	_fill_defaults()
	var cfg := ConfigFile.new()
	var err := cfg.load(file_path)
	if err != OK:
		save_file()
		return
	if _as_int(cfg.get_value("meta", "version", 0)) != 1:
		_fill_defaults()
		save_file()
		return
	runs = _as_int(cfg.get_value("lifetime", "runs", 0))
	wins = _as_int(cfg.get_value("lifetime", "wins", 0))
	longest_make = _as_int(cfg.get_value("lifetime", "longest_make", 0))
	best_score = _as_int(cfg.get_value("lifetime", "best_score", 0))
	makes = _as_int(cfg.get_value("lifetime", "makes", 0))
	attempts = _as_int(cfg.get_value("lifetime", "attempts", 0))
	middles = _as_int(cfg.get_value("lifetime", "middles", 0))
	last_end = str(cfg.get_value("lifetime", "last_end", ""))
	for id in _kicker_ids():
		var section := "kicker_%s" % id
		var wins_now := _as_int(cfg.get_value(section, "wins", 0))
		var unlocked := 0
		if cfg.has_section_key(section, "tad_unlocked"):
			unlocked = _as_int(cfg.get_value(section, "tad_unlocked", 0))
		elif wins_now > 0:
			unlocked = 1
		var selected := 0
		if cfg.has_section_key(section, "tad_selected"):
			selected = _as_int(cfg.get_value(section, "tad_selected", 0))
		kickers[id] = {
			"runs": _as_int(cfg.get_value(section, "runs", 0)),
			"wins": wins_now,
			"best_score": _as_int(cfg.get_value(section, "best_score", 0)),
			"longest_make": _as_int(cfg.get_value(section, "longest_make", 0)),
			"makes": _as_int(cfg.get_value(section, "makes", 0)),
			"attempts": _as_int(cfg.get_value(section, "attempts", 0)),
			"tad_unlocked": clampi(unlocked, 0, RunLogic.TAD_MAX),
			"tad_selected": clampi(selected, 0, clampi(unlocked, 0, RunLogic.TAD_MAX)),
		}
	for id in TROPHY_IDS:
		trophies[id] = bool(cfg.get_value("trophies", id, false))
	for id in LEGACY_TROPHY_IDS:
		legacy_trophies[id] = bool(cfg.get_value("trophies", id, false))
	if not cfg.has_section_key("trophies", "closer") and bool(legacy_trophies.get("perfect_quarter", false)):
		trophies["closer"] = true
	for id in _unlock_ids():
		unlocks[id] = bool(cfg.get_value("unlocks", id, false))
	_load_run_slots(cfg)
	_grant_recorded_unlocks()


func save_file() -> void:
	if not kickers.has(Kickers.BIG_BRUCE) or not kickers.has(Kickers.WALK_ON) or not kickers.has(Kickers.PHIL):
		var kept: Dictionary = kickers.duplicate(true)
		_fill_defaults()
		for id in kept.keys():
			if kickers.has(id):
				kickers[id] = kept[id]
	var cfg := ConfigFile.new()
	cfg.set_value("meta", "version", 1)
	cfg.set_value("lifetime", "runs", runs)
	cfg.set_value("lifetime", "wins", wins)
	cfg.set_value("lifetime", "longest_make", longest_make)
	cfg.set_value("lifetime", "best_score", best_score)
	cfg.set_value("lifetime", "makes", makes)
	cfg.set_value("lifetime", "attempts", attempts)
	cfg.set_value("lifetime", "middles", middles)
	cfg.set_value("lifetime", "last_end", last_end)
	for id in _kicker_ids():
		var section := "kicker_%s" % id
		var row: Dictionary = kickers[id]
		cfg.set_value(section, "runs", int(row["runs"]))
		cfg.set_value(section, "wins", int(row["wins"]))
		cfg.set_value(section, "best_score", int(row["best_score"]))
		cfg.set_value(section, "longest_make", int(row["longest_make"]))
		cfg.set_value(section, "makes", int(row["makes"]))
		cfg.set_value(section, "attempts", int(row["attempts"]))
		cfg.set_value(section, "tad_unlocked", int(row.get("tad_unlocked", 0)))
		cfg.set_value(section, "tad_selected", int(row.get("tad_selected", 0)))
	for id in TROPHY_IDS:
		cfg.set_value("trophies", id, bool(trophies[id]))
	for id in LEGACY_TROPHY_IDS:
		cfg.set_value("trophies", id, bool(legacy_trophies.get(id, false)))
	for id in _unlock_ids():
		cfg.set_value("unlocks", id, bool(unlocks.get(id, false)))
	_store_run_slots(cfg)
	cfg.save(file_path)


func reset_save() -> void:
	_fill_defaults()
	save_file()


func has_run_slot(mode: String) -> bool:
	var data := run_slot(mode)
	if mode == "standard" and int(data.get("kick_number", 0)) > RunTable.count() and str(data.get("kicker_id", "")) != "":
		print("PACE1 dropped old 20-kick save")
		clear_run_slot("standard")
		return false
	if mode == "endless" and int(data.get("kick_number", 0)) > RunTable.ENDLESS_KICKS and str(data.get("kicker_id", "")) != "":
		print("EN1 dropped old Endless save")
		clear_run_slot("endless")
		return false
	return str(data.get("kicker_id", "")) != ""


func run_slot(mode: String) -> Dictionary:
	var data = run_slots.get(mode, {})
	if data is Dictionary:
		return (data as Dictionary).duplicate(true)
	return {}


func write_run_slot(mode: String, payload: Dictionary) -> void:
	if mode != "standard" and mode != "endless":
		return
	run_slots[mode] = payload.duplicate(true)
	save_file()


func clear_run_slot(mode: String) -> void:
	if mode != "standard" and mode != "endless":
		return
	run_slots[mode] = {}
	save_file()


func run_status_lines(mode: String) -> PackedStringArray:
	var data := run_slot(mode)
	var tag := Kickers.save_tag(str(data.get("kicker_id", "")))
	var line := "KICK %d   %d YD" % [int(data.get("kick_number", 1)), int(data.get("distance", 0))]
	return PackedStringArray([tag, line])


func _load_run_slots(cfg: ConfigFile) -> void:
	run_slots = {"standard": {}, "endless": {}}
	for mode in ["standard", "endless"]:
		var section := "run_%s" % mode
		if not bool(cfg.get_value(section, "active", false)):
			continue
		var parsed = JSON.parse_string(str(cfg.get_value(section, "payload", "")))
		if parsed is Dictionary and str((parsed as Dictionary).get("kicker_id", "")) != "":
			run_slots[mode] = parsed


func _store_run_slots(cfg: ConfigFile) -> void:
	for mode in ["standard", "endless"]:
		var section := "run_%s" % mode
		var data: Dictionary = run_slots.get(mode, {})
		var filled := str(data.get("kicker_id", "")) != ""
		cfg.set_value(section, "active", filled)
		cfg.set_value(section, "payload", JSON.stringify(data) if filled else "")


func press_f9(now: float) -> String:
	if now - _f9_at <= 2.0 and now >= _f9_at:
		_f9_at = -10.0
		reset_save()
		return "Save reset"
	_f9_at = now
	return "Press F9 again to reset save."


func tad_unlocked(id: String) -> int:
	if not kickers.has(id):
		return 0
	return clampi(int(kickers[id].get("tad_unlocked", 0)), 0, RunLogic.TAD_MAX)


func tad_selected(id: String) -> int:
	return clampi(int(kickers.get(id, {}).get("tad_selected", 0)), 0, tad_unlocked(id))


func set_tad_selected(id: String, level: int) -> void:
	if not kickers.has(id):
		return
	kickers[id]["tad_selected"] = clampi(level, 0, tad_unlocked(id))
	save_file()


func grant_tad_win(id: String, played: int) -> int:
	if not kickers.has(id):
		return -1
	var cap := tad_unlocked(id)
	if played != cap or cap >= RunLogic.TAD_MAX:
		return -1
	kickers[id]["tad_unlocked"] = cap + 1
	save_file()
	return cap + 1


func debug_raise_tad(id: String) -> int:
	if not kickers.has(id) or not Kickers.is_unlocked(id):
		return -1
	var cap := tad_unlocked(id)
	if cap >= RunLogic.TAD_MAX:
		return cap
	kickers[id]["tad_unlocked"] = cap + 1
	save_file()
	return cap + 1


func debug_clear_tad(id: String) -> void:
	if not kickers.has(id) or not Kickers.is_unlocked(id):
		return
	kickers[id]["tad_unlocked"] = 0
	kickers[id]["tad_selected"] = 0
	save_file()


func kicker_row(id: String) -> Dictionary:
	if not kickers.has(id):
		return {"runs": 0, "wins": 0, "best_score": 0, "longest_make": 0, "makes": 0, "attempts": 0}
	return kickers[id]


func has_unlock(id: String) -> bool:
	return bool(unlocks.get(id, false))


func try_unlock(id: String) -> bool:
	if not _unlock_ids().has(id):
		return false
	if bool(unlocks.get(id, false)):
		return false
	unlocks[id] = true
	save_file()
	return true


func has_trophy(id: String) -> bool:
	if not TROPHY_IDS.has(id):
		return false
	return bool(trophies.get(id, false))


# Returns true only the first time this trophy is earned.
func try_trophy(id: String) -> bool:
	if not TROPHY_IDS.has(id):
		return false
	if bool(trophies.get(id, false)):
		return false
	trophies[id] = true
	save_file()
	return true


# summary: score, longest, makes, attempts, middles, won, kicker_id
func commit_run(summary: Dictionary) -> Dictionary:
	var score := _as_int(summary.get("score", 0))
	var longest := _as_int(summary.get("longest", 0))
	var beat_score := score > best_score
	var beat_long := longest > longest_make
	runs += 1
	makes += _as_int(summary.get("makes", 0))
	attempts += _as_int(summary.get("attempts", 0))
	middles += _as_int(summary.get("middles", 0))
	if bool(summary.get("won", false)):
		wins += 1
	last_end = str(summary.get("end_reason", ""))
	if beat_score:
		best_score = score
	if beat_long:
		longest_make = longest
	var kicker_id := str(summary.get("kicker_id", ""))
	if kickers.has(kicker_id):
		var row: Dictionary = kickers[kicker_id]
		row["runs"] = int(row["runs"]) + 1
		row["makes"] = int(row["makes"]) + _as_int(summary.get("makes", 0))
		row["attempts"] = int(row["attempts"]) + _as_int(summary.get("attempts", 0))
		if bool(summary.get("won", false)):
			row["wins"] = int(row["wins"]) + 1
		if score > int(row["best_score"]):
			row["best_score"] = score
		if longest > int(row["longest_make"]):
			row["longest_make"] = longest
		kickers[kicker_id] = row
	save_file()
	return {"score": beat_score, "longest": beat_long}


static func trophy_name(id: String) -> String:
	match id:
		"extra_point":
			return "Extra Point"
		"record_breaker":
			return "Record Breaker"
		"season_complete":
			return "Walk Off Winner"
		"closer":
			return "Closer"
		"hot_hand":
			return "Hot Hand"
		"bullseye_collector":
			return "Bullseye Collector"
	return id


static func trophy_condition(id: String) -> String:
	match id:
		"extra_point":
			return "Make any kick"
		"record_breaker":
			return "Make a 69+ yard kick"
		"season_complete":
			return "Make kick %d to win a Standard run" % RunTable.count()
		"closer":
			return "In Standard make kicks %d to %d on the first ball" % [RunTable.count() - 4, RunTable.count()]
		"hot_hand":
			return "Reach a streak of %d in Endless" % HOT_HAND_STREAK
		"bullseye_collector":
			return "%d lifetime inner ring hits" % BULLSEYE_TARGET
	return ""


static func fg_text(made: int, tried: int) -> String:
	if tried <= 0:
		return "—"
	return "%.1f%%" % (100.0 * float(made) / float(tried))


func _fill_defaults() -> void:
	runs = 0
	wins = 0
	longest_make = 0
	best_score = 0
	makes = 0
	attempts = 0
	middles = 0
	last_end = ""
	kickers = {}
	for id in _kicker_ids():
		kickers[id] = {
			"runs": 0,
			"wins": 0,
			"best_score": 0,
			"longest_make": 0,
			"makes": 0,
			"attempts": 0,
			"tad_unlocked": 0,
			"tad_selected": 0,
		}
	trophies = {}
	for id in TROPHY_IDS:
		trophies[id] = false
	legacy_trophies = {}
	for id in LEGACY_TROPHY_IDS:
		legacy_trophies[id] = false
	unlocks = {}
	for id in _unlock_ids():
		unlocks[id] = false
	run_slots = {"standard": {}, "endless": {}}


func _kicker_ids() -> Array:
	return [Kickers.BIG_BRUCE, Kickers.WALK_ON, Kickers.PHIL, Kickers.GARY, Kickers.VEX, Kickers.COLE, Kickers.WILLOW, Kickers.CARLOS]


func _unlock_ids() -> Array:
	return [Kickers.PHIL, Kickers.GARY, Kickers.VEX, Kickers.COLE, Kickers.WILLOW, Kickers.CARLOS]


# Season Complete and a 100-yard record unlock Cole and Carlos the next time the save loads.
# Willow is not reconstructed from old kicks.
func _grant_recorded_unlocks() -> void:
	fresh_unlocks = []
	var changed := false
	if bool(trophies.get("season_complete", false)) and not bool(unlocks.get(Kickers.COLE, false)):
		unlocks[Kickers.COLE] = true
		fresh_unlocks.append("Cole Lang unlocked")
		changed = true
	if longest_make >= 100 and not bool(unlocks.get(Kickers.CARLOS, false)):
		unlocks[Kickers.CARLOS] = true
		fresh_unlocks.append("Carlos Hernandez unlocked")
		changed = true
	if changed:
		save_file()


func _as_int(value) -> int:
	if value is int:
		return value
	if value is float:
		return int(value)
	if value is String and str(value).is_valid_int():
		return int(str(value))
	return 0
