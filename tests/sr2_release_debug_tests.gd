extends SceneTree

# SR2: debug keys stay on in this debug runner, and every debug branch is guarded.
#   godot --headless --path . --script res://tests/sr2_release_debug_tests.gd

var failures := 0
var passes := 0
var game


func check(ok: bool, label: String) -> void:
	if ok:
		passes += 1
		print("PASS  SR2 ", label)
	else:
		failures += 1
		print("FAIL  SR2 ", label)


func guarded_line(source: String, needle: String) -> bool:
	var at := 0
	while true:
		var found := source.find(needle, at)
		if found < 0:
			return false
		var line_start := source.rfind("\n", found)
		if line_start < 0:
			line_start = 0
		else:
			line_start += 1
		var line_end := source.find("\n", found)
		if line_end < 0:
			line_end = source.length()
		var line := source.substr(line_start, line_end - line_start)
		if line.find("_debug_keys_on()") >= 0:
			return true
		at = found + needle.length()
	return false


func player_line_unguarded(source: String, needle: String) -> bool:
	var at := 0
	var saw := false
	while true:
		var found := source.find(needle, at)
		if found < 0:
			return saw
		saw = true
		var line_start := source.rfind("\n", found)
		if line_start < 0:
			line_start = 0
		else:
			line_start += 1
		var line_end := source.find("\n", found)
		if line_end < 0:
			line_end = source.length()
		var line := source.substr(line_start, line_end - line_start)
		if line.find("_debug_keys_on()") >= 0:
			return false
		at = found + needle.length()
	return saw


func _initialize() -> void:
	call_deferred("go")


func go() -> void:
	game = load("res://scenes/main.tscn").instantiate()
	get_root().add_child(game)
	await process_frame

	check(OS.is_debug_build(), "the headless test runner is a debug build")
	check(game._debug_keys_on(), "_debug_keys_on() is true in the test runner")
	check(not KickConstants.debug_unlock_all_kickers, "debug_unlock_all_kickers stays false")

	var source := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(source.find("func _debug_keys_on() -> bool:") >= 0 and source.find("return OS.is_debug_build()") >= 0, "main.gd has the _debug_keys_on helper")

	check(guarded_line(source, "key.keycode == KEY_F9"), "Character Select F9 is guarded")
	check(guarded_line(source, "key.keycode == KEY_U and key.shift_pressed"), "Character Select Shift+U is guarded")
	check(guarded_line(source, "key.keycode == KEY_U:"), "Character Select U is guarded")
	check(guarded_line(source, "key.keycode == KEY_Y"), "Y is guarded")
	check(guarded_line(source, "key.keycode == KEY_V"), "V is guarded")
	check(guarded_line(source, "key.keycode == KEY_B"), "B is guarded")
	check(guarded_line(source, "key.keycode == KEY_H"), "H is guarded")
	check(guarded_line(source, "key.keycode == KEY_J"), "J is guarded")
	check(guarded_line(source, "key.keycode == KEY_K"), "K is guarded")
	check(guarded_line(source, "key.keycode == KEY_L"), "L is guarded")
	check(guarded_line(source, "key.keycode == KEY_W"), "W is guarded")
	check(guarded_line(source, "key.keycode == KEY_C"), "kick and shop C are guarded")
	check(source.find("_debug_keys_on() and key.shift_pressed and run.phase") >= 0, "Shift+0 through Shift+9 weather keys are guarded")
	check(source.find("_debug_keys_on() and not key.shift_pressed and run.phase") >= 0, "N and G boss force keys are guarded")
	check(source.find("key.keycode == KEY_C") >= 0 and source.find("KEY_F9") >= 0 and source.find("KEY_W") >= 0, "debug key names stay in the source")

	var cash_hits := 0
	var cash_guarded := 0
	var at := 0
	while true:
		var found := source.find("key.keycode == KEY_C", at)
		if found < 0:
			found = source.find("key != null and key.keycode == KEY_C", at)
		if found < 0:
			break
		cash_hits += 1
		var line_start := source.rfind("\n", found)
		if line_start < 0:
			line_start = 0
		else:
			line_start += 1
		var line_end := source.find("\n", found)
		if line_end < 0:
			line_end = source.length()
		if source.substr(line_start, line_end - line_start).find("_debug_keys_on()") >= 0:
			cash_guarded += 1
		at = found + 8
	check(cash_hits >= 2 and cash_guarded == cash_hits, "both C branches include the guard")

	check(player_line_unguarded(source, "Settings.pressed_event(event, \"confirm\")"), "confirm is not guarded")
	check(player_line_unguarded(source, "key.keycode == KEY_LEFT"), "Left is not guarded")
	check(player_line_unguarded(source, "key.keycode == KEY_RIGHT"), "Right is not guarded")
	check(player_line_unguarded(source, "Settings.pressed_event(event, \"choose_1\")"), "choose 1 is not guarded")
	check(player_line_unguarded(source, "key.keycode == KEY_4 or key.keycode == KEY_KP_4"), "Character Select 4 is not guarded")
	check(player_line_unguarded(source, "key.keycode == KEY_8 or key.keycode == KEY_KP_8"), "Character Select 8 is not guarded")
	check(player_line_unguarded(source, "Settings.pressed_event(event, \"skip\")"), "S skip is not guarded")
	check(player_line_unguarded(source, "Settings.pressed_event(event, \"shop_reroll\")"), "F shop reroll is not guarded")
	check(player_line_unguarded(source, "Settings.pressed_event(event, \"offer_reroll\")"), "R offer reroll is not guarded")
	check(player_line_unguarded(source, "key.keycode == KEY_R"), "R restart is not guarded")
	check(player_line_unguarded(source, "key.keycode == KEY_M"), "M mulligan is not guarded")
	check(player_line_unguarded(source, "Settings.pressed_event(event, \"practice\")"), "P practice is not guarded")
	check(player_line_unguarded(source, "Settings.pressed_event(event, \"belt_z\")"), "Z belt is not guarded")
	check(player_line_unguarded(source, "Settings.pressed_event(event, \"belt_x\")"), "X belt is not guarded")
	check(player_line_unguarded(source, "Settings.pressed_event(event, \"trophy\")"), "T trophy is not guarded")
	check(player_line_unguarded(source, "Settings.pressed_event(event, \"back\")"), "Esc back is not guarded")
	check(player_line_unguarded(source, "key.keycode == KEY_ENTER"), "Enter is not guarded")
	check(player_line_unguarded(source, "key.keycode == KEY_BRACKETLEFT"), "[ Two-a-Days picker is not guarded")
	check(player_line_unguarded(source, "key.keycode == KEY_BRACKETRIGHT"), "] Two-a-Days picker is not guarded")

	# Debug keys still work in this debug runner.
	game.open_select()
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	var f9 := InputEventKey.new()
	f9.keycode = KEY_F9
	f9.physical_keycode = KEY_F9
	f9.pressed = true
	game._taking_pictures = false
	game.loading_instant = true
	game._unhandled_input(f9)
	check(game.save_note != "", "F9 still shows a note in the debug runner")

	game.confirm_kicker()
	for i in 10:
		await process_frame
	game.run.awaiting_rung = false
	game.logic.phase = KickLogic.Phase.AIMING
	var cash_before: int = game.run.cash
	var c_key := InputEventKey.new()
	c_key.keycode = KEY_C
	c_key.physical_keycode = KEY_C
	c_key.pressed = true
	game._unhandled_input(c_key)
	check(game.run.cash == cash_before + 10, "C still adds $10 in the debug runner")
	var wind_before: float = game.run.wind_speed
	var w_key := InputEventKey.new()
	w_key.keycode = KEY_W
	w_key.physical_keycode = KEY_W
	w_key.pressed = true
	game._unhandled_input(w_key)
	check(game.run.wind_speed != wind_before or game.run.wind_speed == 10.0, "W still sets debug wind in the debug runner")

	if game != null:
		game.queue_free()
	await process_frame
	print("SR2 checks: %d passed, %d failed" % [passes, failures])
	if failures == 0:
		print("SR2 ALL TESTS PASSED")
		quit(0)
	else:
		print("SR2 FAILED %d CHECKS" % failures)
		quit(1)
