extends SceneTree

# SR1: Quit to Desktop, fullscreen, Feedback, version label, pause still 4 buttons.
#   godot --headless --path . --script res://tests/sr1_steam_ready_tests.gd

var failures := 0
var passes := 0
var game
var settings
var records


func check(ok: bool, label: String) -> void:
	if ok:
		passes += 1
		print("PASS  SR1 ", label)
	else:
		failures += 1
		print("FAIL  SR1 ", label)


func click(at: Vector2) -> InputEventMouseButton:
	var e := InputEventMouseButton.new()
	e.button_index = MOUSE_BUTTON_LEFT
	e.pressed = true
	e.position = at
	return e


func key(code: Key, alt: bool = false) -> InputEventKey:
	var e := InputEventKey.new()
	e.keycode = code
	e.physical_keycode = code
	e.pressed = true
	e.alt_pressed = alt
	return e


func file_bytes(path: String) -> PackedByteArray:
	if not FileAccess.file_exists(path):
		return PackedByteArray()
	return FileAccess.get_file_as_bytes(path)


func fresh() -> void:
	if game != null:
		game.queue_free()
		await process_frame
	game = load("res://scenes/main.tscn").instantiate()
	get_root().add_child(game)
	await process_frame
	game._taking_pictures = false
	game.loading_instant = true
	game.hold_desktop_quit = true


func start_run() -> void:
	game.open_select()
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	for i in 10:
		await process_frame
	game.run.awaiting_rung = false
	game.logic.phase = KickLogic.Phase.AIMING


func _initialize() -> void:
	call_deferred("go")


func go() -> void:
	settings = get_root().get_node("Settings")
	records = get_root().get_node("SaveData")
	records.file_path = "user://sr1_save.cfg"
	settings.file_path = "user://sr1_settings.cfg"
	records.reset_save()
	settings.music = 35
	settings.crowd = 75
	settings.sfx = 100
	settings.ball_cam = true
	settings.fullscreen = false
	settings.reset_controls()
	settings.save_file()

	check(KickConstants.BUILD_LABEL == "PLAYTEST V0.9", "BUILD_LABEL is PLAYTEST V0.9")
	check(KickConstants.FEEDBACK_FORM_URL == "https://docs.google.com/forms/d/e/1FAIpQLScgzFJ26qV6oLNUAA1tl8yk3bV1PCRvdww5K0-qJPJmdAbyUw/viewform", "FEEDBACK_FORM_URL is the playtest form")
	var hud_src := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(hud_src.find("KickConstants.BUILD_LABEL") >= 0, "the version label text comes from BUILD_LABEL")
	check(BitmapFonts.ui_allows(KickConstants.BUILD_LABEL), "BUILD_LABEL fits the UI font")
	check(BitmapFonts.ui_allows("QUIT TO DESKTOP") and BitmapFonts.ui_allows("FEEDBACK"), "Quit and Feedback labels fit the UI font")
	check(BitmapFonts.ui_allows("FULLSCREEN OFF") and BitmapFonts.ui_allows("FULLSCREEN ON"), "Fullscreen labels fit the UI font")
	check(BitmapFonts.ui_allows("FEEDBACK FORM NOT READY YET"), "the not-ready note fits the UI font")

	check(MenuLayout.QUIT_DESKTOP == Rect2(24, 20, 240, 44), "QUIT TO DESKTOP sits at Rect2(24, 20, 240, 44)")
	check(MenuLayout.FEEDBACK == Rect2(1056, 20, 200, 44), "FEEDBACK sits at Rect2(1056, 20, 200, 44)")
	check(MenuLayout.FULLSCREEN == Rect2(1000, 20, 256, 44), "FULLSCREEN sits at Rect2(1000, 20, 256, 44)")

	await fresh()
	game.front.confirm_title()
	game.front.screen = FrontEnd.Screen.MAIN
	var quit_center: Vector2 = game._hud.corner_screen_rect(MenuLayout.QUIT_DESKTOP).get_center()
	var feedback_center: Vector2 = game._hud.corner_screen_rect(MenuLayout.FEEDBACK).get_center()
	check(game._hud.quit_desktop_hit(quit_center), "the main menu QUIT TO DESKTOP hit box contains its center")
	check(game._hud.feedback_hit(feedback_center), "the main menu FEEDBACK hit box contains its center")
	check(not game._hud.quit_desktop_hit(Vector2(640, 360)), "the middle of the main menu is not QUIT TO DESKTOP")
	check(MenuLayout.tile_at(quit_center, game._hud._menu_window()) < 0, "QUIT TO DESKTOP is not one of the 4 menu tiles")
	check(MenuLayout.tile_at(feedback_center, game._hud._menu_window()) < 0, "FEEDBACK is not one of the 4 menu tiles")

	game.save_note = ""
	game._unhandled_input(click(feedback_center))
	check(game.save_note == "INFO COPIED. PASTE IT IN THE FORM", "FEEDBACK shows INFO COPIED. PASTE IT IN THE FORM")
	check(game.front.screen == FrontEnd.Screen.MAIN, "FEEDBACK leaves the main menu open")

	var save_before := file_bytes(records.file_path)
	var settings_before := file_bytes(settings.file_path)
	game._unhandled_input(click(quit_center))
	check(file_bytes(records.file_path) == save_before, "QUIT TO DESKTOP does not change save.cfg")
	check(file_bytes(settings.file_path) == settings_before, "QUIT TO DESKTOP does not change settings.cfg")

	game.front.gate = "choose"
	game.front.gate_index = 0
	game.save_note = ""
	game._unhandled_input(click(feedback_center))
	check(game.save_note == "", "FEEDBACK is hidden while the Continue / New Run gate is open")
	game.hold_desktop_quit = true
	game._unhandled_input(click(quit_center))
	check(game.front.gate == "choose", "QUIT TO DESKTOP cannot be clicked while the gate is open")
	game.front.gate = ""

	var kept_menu: int = game.front.menu_index
	game._unhandled_input(key(KEY_RIGHT))
	check(game.front.menu_index != kept_menu or kept_menu == 3, "main menu arrows still move the tile highlight")
	game._unhandled_input(key(KEY_ESCAPE))
	check(game.front.screen == FrontEnd.Screen.TITLE, "Esc on the main menu still returns to the title")

	await fresh()
	await start_run()
	game._unhandled_input(key(KEY_ESCAPE))
	check(game.paused and game.PAUSE_BUTTON_COUNT == 4, "the pause menu still has 4 buttons")
	check(game._hud._pause_buttons().size() == 4, "pause still draws 4 list buttons")
	var pause_feedback: Vector2 = game._hud.corner_screen_rect(MenuLayout.FEEDBACK).get_center()
	check(game._hud.feedback_hit(pause_feedback), "the pause FEEDBACK hit box contains its center")
	check(game._hud.pause_hit(pause_feedback) < 0, "pause FEEDBACK is not one of the 4 pause buttons")
	var kick_before: int = game.run.kick_number
	var phase_before: int = game.logic.phase
	game.save_note = ""
	game._unhandled_input(click(pause_feedback))
	check(game.save_note == "INFO COPIED. PASTE IT IN THE FORM", "pause FEEDBACK shows INFO COPIED. PASTE IT IN THE FORM")
	check(game.paused and game.run.kick_number == kick_before and game.logic.phase == phase_before, "pause FEEDBACK leaves the run paused and unchanged")
	game.pause_index = 0
	game._unhandled_input(key(KEY_DOWN))
	game._unhandled_input(key(KEY_DOWN))
	game._unhandled_input(key(KEY_DOWN))
	game._unhandled_input(key(KEY_DOWN))
	check(game.pause_index == 3, "up and down never move pause focus onto FEEDBACK")

	game.pause_settings = true
	game.save_note = ""
	settings.fullscreen = false
	game._unhandled_input(click(pause_feedback))
	check(game.save_note == "", "pause FEEDBACK is hidden while pause SETTINGS is open")
	settings.fullscreen = false
	settings.save_file()
	game.pause_settings = false
	game.help_open = true
	game._unhandled_input(click(pause_feedback))
	check(game.save_note == "", "pause FEEDBACK is hidden while How To Play is open")
	game.help_open = false

	await fresh()
	game.front.screen = FrontEnd.Screen.OPTIONS
	var full_center: Vector2 = game._hud.corner_screen_rect(MenuLayout.FULLSCREEN).get_center()
	check(game._hud.fullscreen_hit(full_center), "the Options FULLSCREEN hit box contains its center")
	check(game._options_index_at(full_center) < 0, "FULLSCREEN is not an Options focus item")
	check(game.front.focus_kind(3) == "toggle", "Options focus 3 is still Ball Cam")
	settings.fullscreen = false
	game._unhandled_input(click(full_center))
	check(settings.fullscreen, "clicking FULLSCREEN OFF turns fullscreen on")
	var cfg := ConfigFile.new()
	check(cfg.load(settings.file_path) == OK and bool(cfg.get_value("video", "fullscreen", false)), "fullscreen saves as [video] fullscreen")
	game._unhandled_input(click(full_center))
	check(not settings.fullscreen, "clicking FULLSCREEN ON turns fullscreen off")

	settings.fullscreen = false
	settings.save_file()
	game._unhandled_input(key(KEY_F11))
	check(settings.fullscreen, "F11 toggles fullscreen on")
	game._unhandled_input(key(KEY_ENTER, true))
	check(not settings.fullscreen, "Alt+Enter toggles fullscreen off")
	game.front.rebinding = "confirm"
	game._unhandled_input(key(KEY_F11))
	check(not settings.fullscreen, "F11 does not toggle fullscreen while Options is waiting for a rebound key")
	game.front.rebinding = ""

	settings.music = 42
	settings.crowd = 18
	settings.sfx = 77
	settings.ball_cam = false
	settings.binds["aim_left"] = KEY_A
	settings.fullscreen = true
	settings.save_file()
	settings.music = 1
	settings.crowd = 1
	settings.sfx = 1
	settings.ball_cam = true
	settings.fullscreen = false
	settings.binds["aim_left"] = KEY_LEFT
	settings.load_file()
	check(settings.fullscreen and settings.music == 42 and settings.crowd == 18 and settings.sfx == 77 and not settings.ball_cam and int(settings.binds["aim_left"]) == KEY_A, "fullscreen loads and existing settings keys survive a save")

	var old := ConfigFile.new()
	old.set_value("audio", "music", 40)
	old.set_value("audio", "crowd", 100)
	old.set_value("audio", "sfx", 100)
	old.set_value("video", "ball_cam", true)
	old.set_value("input", "confirm", KEY_SPACE)
	old.save("user://sr1_old_settings.cfg")
	settings.file_path = "user://sr1_old_settings.cfg"
	settings.fullscreen = true
	settings.load_file()
	check(not settings.fullscreen and settings.music == 40 and settings.ball_cam, "an old settings file without fullscreen loads as windowed")

	if game != null:
		game.queue_free()
	await process_frame
	print("SR1 checks: %d passed, %d failed" % [passes, failures])
	if failures == 0:
		print("SR1 ALL TESTS PASSED")
		quit(0)
	else:
		print("SR1 FAILED %d CHECKS" % failures)
		quit(1)
