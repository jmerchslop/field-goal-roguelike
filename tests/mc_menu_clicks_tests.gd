extends SceneTree

# MC: menu click sounds for the presses that were silent.
#   godot --headless --path . --script res://tests/mc_menu_clicks_tests.gd

var failures := 0
var passes := 0
var sfx
var game


func check(ok: bool, label: String) -> void:
	if ok:
		passes += 1
		print("PASS  MC ", label)
	else:
		failures += 1
		print("FAIL  MC ", label)


func key(code: Key) -> InputEventKey:
	var e := InputEventKey.new()
	e.keycode = code
	e.physical_keycode = code
	e.pressed = true
	return e


func click(at: Vector2) -> InputEventMouseButton:
	var e := InputEventMouseButton.new()
	e.button_index = MOUSE_BUTTON_LEFT
	e.pressed = true
	e.position = at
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
	sfx.played.clear()


func start_run() -> void:
	game.open_select()
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	for i in 10:
		await process_frame
	game.run.awaiting_rung = false
	game.logic.phase = KickLogic.Phase.AIMING
	sfx.played.clear()


func clicks_since(n: int) -> int:
	var count := 0
	for i in range(n, sfx.played.size()):
		var pool := str(sfx.played[i]["pool"])
		if (pool == "menu" or pool == "ui") and str(sfx.played[i]["file"]).begins_with("menuclick"):
			count += 1
	return count


func press(ev: InputEvent) -> int:
	var n: int = sfx.played.size()
	game._unhandled_input(ev)
	return clicks_since(n)


func _initialize() -> void:
	call_deferred("go")


func go() -> void:
	sfx = get_root().get_node("Sfx")
	var records = get_root().get_node("SaveData")
	records.file_path = "user://mc_menu_clicks_save.cfg"
	var settings = get_root().get_node("Settings")
	settings.file_path = "user://mc_menu_clicks_settings.cfg"

	# One click voice.
	check(sfx.player_bus("menu") == "SFX" and sfx.player_bus("ui") == "SFX", "menu and in-game clicks are on the SFX bus")
	var menu_player = null
	var ui_player = null
	for child in sfx.get_children():
		if child.name == "menu":
			menu_player = child
		elif child.name == "ui":
			ui_player = child
	var shared: bool = ui_player == null or ui_player == menu_player
	if not shared:
		# The ui pool may point at the menu player; ask through a play.
		sfx.play_pool("menu")
		var was: bool = menu_player.playing
		sfx.play_pool("ui")
		shared = was and menu_player.playing and not ui_player.playing
	check(shared, "menu and in-game clicks share one voice, so a new click restarts the last one")
	check(menu_player != null and is_equal_approx(menu_player.pitch_scale, 1.0) and is_zero_approx(menu_player.volume_db), "the click voice stays at pitch 1.0 and 0 dB")

	# Pause.
	await fresh()
	await start_run()
	check(press(key(KEY_ESCAPE)) == 1 and game.paused, "Esc opening pause clicks once")
	check(press(key(KEY_DOWN)) == 0 and game.pause_index == 1, "moving the pause highlight does not click")
	check(press(key(KEY_SPACE)) == 1 and game.help_open, "pause How To Play clicks once")
	var pages: int = HowToPlay.page_count()
	check(press(key(KEY_RIGHT)) == (1 if pages > 1 else 0), "How To Play next page clicks when the page turns")
	if pages > 1:
		game.help_page = 0
		check(press(key(KEY_LEFT)) == 0, "How To Play previous on the first page does not click")
	check(press(key(KEY_ESCAPE)) == 1 and not game.help_open and game.paused, "How To Play close clicks once")
	check(press(key(KEY_ESCAPE)) == 1 and not game.paused, "Esc resuming pause clicks once")

	await fresh()
	await start_run()
	press(key(KEY_ESCAPE))
	var btns: Array = game._hud._pause_buttons()
	check(press(click((btns[0] as Rect2).get_center())) == 1 and not game.paused, "mouse Resume clicks once")
	press(key(KEY_ESCAPE))
	check(press(click((btns[1] as Rect2).get_center())) == 1 and game.help_open, "mouse How To Play clicks once")
	var hb: Dictionary = game._hud.help_book_rects()
	if pages > 1:
		check(press(click((hb["next"] as Rect2).get_center())) == 1, "mouse How To Play next clicks")
	check(press(click((hb["back"] as Rect2).get_center())) == 1 and not game.help_open, "mouse How To Play back clicks once")
	game.pause_index = 3
	check(press(key(KEY_SPACE)) == 1 and not game.paused and game.front.screen == FrontEnd.Screen.MAIN, "pause Save & Quit clicks once")

	# Rung pick.
	await fresh()
	await start_run()
	game.run.awaiting_rung = true
	var picked: int = press(key(KEY_1))
	check(not game.run.awaiting_rung and picked == 1, "picking a rung clicks once")
	check(press(key(KEY_2)) == 0, "a key after the rung is picked does not add a click")

	# Continue / New Run gate.
	await fresh()
	game.front.screen = FrontEnd.Screen.MAIN
	game.front.gate = "choose"
	game.front.gate_index = 1
	check(press(key(KEY_SPACE)) == 1 and game.front.gate == "confirm", "New Run on the gate clicks once")
	check(press(key(KEY_ESCAPE)) == 1 and game.front.gate == "choose", "Esc on the confirm gate clicks once")
	check(press(key(KEY_ESCAPE)) == 1 and game.front.gate == "", "Esc closing the gate clicks once")

	# Character Select card flip.
	await fresh()
	game.open_select()
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	sfx.played.clear()
	var flip := 0
	for attempt in 3:
		flip = press(key(KEY_SPACE))
		if game.select_flip_age >= 0.0:
			break
	check(game.select_flip_age >= 0.0 and flip == 1, "flipping a kicker card to its back clicks once")
	for i in 60:
		await process_frame
	check(game.select_back_showing(), "the card back is showing")
	check(press(key(KEY_ESCAPE)) == 1, "flipping the card back clicks once")
	for i in 60:
		await process_frame

	# Options How To Play already clicked before this change; it must still click exactly once.
	await fresh()
	game.front.screen = FrontEnd.Screen.OPTIONS
	game.front.focus = game.front.focus_index("help")
	sfx.played.clear()
	check(press(key(KEY_SPACE)) == 1 and game.help_open, "Options How To Play still clicks exactly once")
	check(press(key(KEY_ESCAPE)) == 1 and not game.help_open, "closing How To Play from Options clicks once")

	# Presses that already clicked still click exactly once.
	await fresh()
	check(press(key(KEY_SPACE)) == 1, "title Space still clicks exactly once")
	check(press(key(KEY_ESCAPE)) == 1, "main menu Esc still clicks exactly once")
	await fresh()
	await start_run()
	game.run.phase = RunLogic.Phase.GAME_OVER
	game.end_age = 10.0
	check(press(click(Vector2(500, 574))) == 1, "end screen Play Again still clicks exactly once")
	await fresh()
	await start_run()
	game.run.phase = RunLogic.Phase.GAME_OVER
	game.end_age = 10.0
	check(press(click(Vector2(770, 574))) == 1, "end screen Main Menu still clicks exactly once")

	# Practice Swing stays silent (an older check says the practice key is not a click cue).
	await fresh()
	await start_run()
	game.run.practice_left = 1
	game.run.stats.practice_per_quarter = maxi(1, game.run.stats.practice_per_quarter)
	var prac: int = press(key(KEY_P))
	check(prac == 0, "starting Practice Swing stays silent (practicing=%s)" % str(game.run.practicing))

	# Gameplay inputs stay silent.
	await fresh()
	await start_run()
	check(press(key(KEY_SPACE)) == 0, "the kick meter press does not click")
	check(press(key(KEY_RIGHT)) == 0, "aiming does not click")

	if game != null:
		game.queue_free()
	await process_frame
	print("MC checks: %d passed, %d failed" % [passes, failures])
	if failures == 0:
		print("MC ALL TESTS PASSED")
		quit(0)
	else:
		print("MC FAILED %d CHECKS" % failures)
		quit(1)
