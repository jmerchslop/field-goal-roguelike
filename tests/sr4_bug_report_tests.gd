extends SceneTree

# SR4: feedback copies a bug-report block, LOGS sits under FEEDBACK, end screen has FEEDBACK.
#   godot --headless --path . --script res://tests/sr4_bug_report_tests.gd

var failures := 0
var passes := 0
var game


func check(ok: bool, label: String) -> void:
	if ok:
		passes += 1
		print("PASS  SR4 ", label)
	else:
		failures += 1
		print("FAIL  SR4 ", label)


func click(at: Vector2) -> InputEventMouseButton:
	var e := InputEventMouseButton.new()
	e.button_index = MOUSE_BUTTON_LEFT
	e.pressed = true
	e.position = at
	return e


func key(code: Key) -> InputEventKey:
	var e := InputEventKey.new()
	e.keycode = code
	e.physical_keycode = code
	e.pressed = true
	return e


func fresh() -> void:
	if game != null:
		game.queue_free()
		await process_frame
	game = load("res://scenes/main.tscn").instantiate()
	get_root().add_child(game)
	await process_frame
	game._taking_pictures = false
	game.loading_instant = true


func start_run() -> void:
	game.open_select()
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	for i in 8:
		await process_frame
	game.run.awaiting_rung = false
	game.logic.phase = KickLogic.Phase.AIMING


func has_path(text: String) -> bool:
	return text.find("user://") >= 0 or text.find("res://") >= 0 or text.find("/home/") >= 0 or text.find("\\") >= 0


func _initialize() -> void:
	call_deferred("go")


func go() -> void:
	var records = get_root().get_node("SaveData")
	var settings = get_root().get_node("Settings")
	records.file_path = "user://sr4_save.cfg"
	settings.file_path = "user://sr4_settings.cfg"
	records.reset_save()
	settings.help_seen = true
	settings.save_file()

	check(MenuLayout.LOGS == Rect2(1056, 72, 200, 44), "LOGS sits at Rect2(1056, 72, 200, 44)")
	check(MenuLayout.LOGS.position.y == MenuLayout.FEEDBACK.position.y + MenuLayout.FEEDBACK.size.y + 8.0, "LOGS sits 8 px under FEEDBACK")
	check(MenuLayout.LOGS.size.x == MenuLayout.FEEDBACK.size.x, "LOGS is the same width as FEEDBACK")

	await fresh()
	game.front.confirm_title()
	game.front.screen = FrontEnd.Screen.MAIN
	var menu_info: String = game.feedback_info_text("MAIN MENU")
	check(menu_info.begins_with("Overtime 2000"), "the info text starts with Overtime 2000")
	check(menu_info.find(KickConstants.BUILD_LABEL) >= 0, "the info text includes the build label")
	check(menu_info.find("Where: MAIN MENU") >= 0, "main menu info says Where: MAIN MENU")
	check(menu_info.find("Mode:") < 0, "main menu info does not add run fields")
	check(not has_path(menu_info), "main menu info has no file paths")

	var feedback_center: Vector2 = game._hud.corner_screen_rect(MenuLayout.FEEDBACK).get_center()
	var logs_center: Vector2 = game._hud.corner_screen_rect(MenuLayout.LOGS).get_center()
	check(game._hud.logs_hit(logs_center), "the LOGS hit box contains its center")
	check(not game._hud.feedback_hit(logs_center), "LOGS is not the FEEDBACK hit box")
	check(logs_center.y > feedback_center.y, "the LOGS button sits under FEEDBACK")
	game.save_note = ""
	game._unhandled_input(click(feedback_center))
	check(game.save_note == "INFO COPIED. FEEDBACK FORM NOT READY YET", "main menu FEEDBACK copies info and says the form is not ready")
	game._unhandled_input(click(logs_center))
	check(game.front.screen == FrontEnd.Screen.MAIN, "LOGS leaves the main menu open")

	game.front.gate = "choose"
	game.save_note = ""
	game._unhandled_input(click(logs_center))
	check(game.front.gate == "choose", "LOGS is hidden while the Continue / New Run gate is open")
	game.front.gate = ""

	await fresh()
	await start_run()
	game._unhandled_input(key(KEY_ESCAPE))
	check(game.paused, "Esc opens pause")
	var pause_info: String = game.feedback_info_text("PAUSED")
	check(pause_info.find("Where: PAUSED") >= 0, "pause info says Where: PAUSED")
	check(pause_info.find("Mode:") >= 0 and pause_info.find("Kicker:") >= 0 and pause_info.find("Kick:") >= 0 and pause_info.find("Distance:") >= 0 and pause_info.find("Score:") >= 0, "pause info includes mode, kicker, kick, distance, and score")
	check(not has_path(pause_info), "pause info has no file paths")
	var pause_logs: Vector2 = game._hud.corner_screen_rect(MenuLayout.LOGS).get_center()
	check(game._hud.logs_hit(pause_logs), "pause LOGS hit box contains its center")
	var kick_before: int = game.run.kick_number
	game.save_note = ""
	game._unhandled_input(click(game._hud.corner_screen_rect(MenuLayout.FEEDBACK).get_center()))
	check(game.save_note == "INFO COPIED. FEEDBACK FORM NOT READY YET" and game.paused and game.run.kick_number == kick_before, "pause FEEDBACK copies info and leaves the run paused")
	game.pause_settings = true
	game.save_note = ""
	game._unhandled_input(click(pause_logs))
	check(game.paused and game.pause_settings, "LOGS is hidden while pause SETTINGS is open")
	game.pause_settings = false
	game.help_open = true
	game._unhandled_input(click(pause_logs))
	check(game.paused and game.help_open, "LOGS is hidden while How To Play is open")
	game.help_open = false

	game.paused = false
	game.help_open = false
	game.pause_settings = false
	game.front.screen = FrontEnd.Screen.PLAY
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.run.awaiting_offer = false
	game.run.awaiting_mulligan = false
	game.run.phase = RunLogic.Phase.GAME_OVER
	game.end_age = 10.0
	game.refresh_view()
	check(game.end_screen_up(), "the end screen is up")
	var end_info: String = game.feedback_info_text("END SCREEN")
	check(end_info.find("Where: END SCREEN") >= 0, "end screen info says Where: END SCREEN")
	check(end_info.find("Mode:") >= 0 and end_info.find("Score:") >= 0, "end screen info includes the run fields")
	check(not has_path(end_info), "end screen info has no file paths")
	var end_feedback: Vector2 = game._hud.corner_screen_rect(MenuLayout.FEEDBACK).get_center()
	check(game._hud.feedback_hit(end_feedback), "the end screen FEEDBACK hit box contains its center")
	check(game._hud.end_button_at(end_feedback) < 0, "end screen FEEDBACK is not PLAY AGAIN or MAIN MENU")
	game.save_note = ""
	game._unhandled_input(click(end_feedback))
	check(game.save_note == "INFO COPIED. FEEDBACK FORM NOT READY YET" and game.end_screen_up(), "end screen FEEDBACK copies info and stays on the end screen")
	var buttons: Dictionary = game._hud.end_screen_rects(0)
	game.end_age = 10.0
	game._unhandled_input(click((buttons["main_menu"] as Rect2).get_center()))
	check(game.front.screen == FrontEnd.Screen.MAIN, "end screen MAIN MENU still returns to the main menu")

	await fresh()
	await start_run()
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.run.awaiting_offer = false
	game.run.awaiting_mulligan = false
	game.run.phase = RunLogic.Phase.GAME_OVER
	game.end_age = 10.0
	game._unhandled_input(click((game._hud.end_screen_rects(0)["play_again"] as Rect2).get_center()))
	for i in 8:
		await process_frame
	check(game.front.screen == FrontEnd.Screen.PLAY and game.run.phase == RunLogic.Phase.PLAYING, "end screen PLAY AGAIN still starts another run")

	if game != null:
		game.queue_free()
	await process_frame
	print("SR4 checks: %d passed, %d failed" % [passes, failures])
	if failures == 0:
		print("SR4 ALL TESTS PASSED")
		quit(0)
	else:
		print("SR4 FAILED %d CHECKS" % failures)
		quit(1)
