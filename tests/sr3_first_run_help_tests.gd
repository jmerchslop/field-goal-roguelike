extends SceneTree

# SR3: first-time How To Play opens once, then never by itself.
#   godot --headless --path . --script res://tests/sr3_first_run_help_tests.gd

var failures := 0
var passes := 0
var game
var settings
var records


func check(ok: bool, label: String) -> void:
	if ok:
		passes += 1
		print("PASS  SR3 ", label)
	else:
		failures += 1
		print("FAIL  SR3 ", label)


func key(code: Key) -> InputEventKey:
	var e := InputEventKey.new()
	e.keycode = code
	e.physical_keycode = code
	e.pressed = true
	return e


func fresh(live: bool) -> void:
	if game != null:
		game.queue_free()
		await process_frame
	game = load("res://scenes/main.tscn").instantiate()
	get_root().add_child(game)
	await process_frame
	game._taking_pictures = false
	game.loading_instant = true
	game.first_run_help_live = live


func start_new_run() -> void:
	game.open_select()
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	for i in 8:
		await process_frame


func _initialize() -> void:
	call_deferred("go")


func go() -> void:
	settings = get_root().get_node("Settings")
	records = get_root().get_node("SaveData")
	records.file_path = "user://sr3_save.cfg"
	settings.file_path = "user://sr3_settings.cfg"
	records.reset_save()
	settings.music = 35
	settings.crowd = 75
	settings.sfx = 100
	settings.ball_cam = true
	settings.fullscreen = false
	settings.help_seen = false
	settings.reset_controls()
	settings.save_file()

	check(settings.help_seen == false, "help_seen defaults to false")
	settings.help_seen = true
	settings.music = 42
	settings.ball_cam = false
	settings.fullscreen = true
	settings.binds["aim_left"] = KEY_A
	settings.save_file()
	settings.help_seen = false
	settings.music = 1
	settings.ball_cam = true
	settings.fullscreen = false
	settings.binds["aim_left"] = KEY_LEFT
	settings.load_file()
	check(settings.help_seen and settings.music == 42 and not settings.ball_cam and settings.fullscreen and int(settings.binds["aim_left"]) == KEY_A, "help_seen survives save and load, and existing settings keys survive")

	var old := ConfigFile.new()
	old.set_value("audio", "music", 40)
	old.set_value("audio", "crowd", 100)
	old.set_value("audio", "sfx", 100)
	old.set_value("video", "ball_cam", true)
	old.set_value("video", "fullscreen", false)
	old.set_value("input", "confirm", KEY_SPACE)
	old.save("user://sr3_old_settings.cfg")
	settings.file_path = "user://sr3_old_settings.cfg"
	settings.help_seen = true
	settings.load_file()
	check(not settings.help_seen and settings.music == 40, "an old settings file without help_seen loads as false")

	settings.file_path = "user://sr3_settings.cfg"
	settings.help_seen = false
	settings.save_file()

	await fresh(false)
	await start_new_run()
	check(not game.paused and not game.help_open, "headless runs skip the first-run auto-open")
	check(not game._first_run_help_allowed(), "the headless runner does not allow auto-open")

	await fresh(true)
	settings.help_seen = false
	await start_new_run()
	check(game.paused and game.help_open and game.help_page == 0, "a new run opens pause plus How To Play on page 1 when not seen")
	game._unhandled_input(key(KEY_ESCAPE))
	check(not game.help_open and game.paused and settings.help_seen, "closing the first-time book marks help_seen and leaves pause open")
	var cfg := ConfigFile.new()
	check(cfg.load(settings.file_path) == OK and bool(cfg.get_value("ui", "help_seen", false)), "help_seen saves under [ui]")

	await fresh(true)
	await start_new_run()
	check(not game.paused and not game.help_open, "a later new run does not open How To Play by itself")

	game.play_again()
	for i in 8:
		await process_frame
	check(not game.paused and not game.help_open, "Play Again does not open How To Play by itself")

	game._save_and_quit()
	settings.help_seen = false
	game.first_run_help_live = true
	game._continue_mode("standard")
	for i in 8:
		await process_frame
	check(game.front.screen == FrontEnd.Screen.PLAY and not game.paused and not game.help_open, "Continue does not open How To Play by itself")

	await fresh(true)
	settings.help_seen = false
	game._taking_pictures = true
	await start_new_run()
	check(not game.paused and not game.help_open, "screenshot mode does not open How To Play by itself")

	await fresh(true)
	settings.help_seen = false
	game._maybe_first_run_help(false)
	check(not game.paused and not game.help_open, "the decision function does not open help for Continue")
	game.first_run_help_live = true
	game._maybe_first_run_help(true)
	check(game.paused and game.help_open and game.help_page == 0, "the decision function opens pause plus How To Play for a new unseen run")

	if game != null:
		game.queue_free()
	await process_frame
	print("SR3 checks: %d passed, %d failed" % [passes, failures])
	if failures == 0:
		print("SR3 ALL TESTS PASSED")
		quit(0)
	else:
		print("SR3 FAILED %d CHECKS" % failures)
		quit(1)
