extends Node

# Saves pictures of this same game. main.gd only adds this node when FG_SHOTS=1.

var board
var shot_dir := "/opt/cursor/artifacts"


func _ready() -> void:
	var made := DirAccess.make_dir_recursive_absolute(shot_dir)
	if made != OK and made != ERR_ALREADY_EXISTS:
		print("Could not create ", shot_dir)
		get_tree().quit(1)
		return
	if OS.get_environment("FG_SHOT_PART") == "night":
		if not await _capture_night_sky():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "extras":
		if not await _capture_sideline_extras():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "castle":
		if not await _capture_castle_field():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "drive":
		if not await _capture_drive_lid():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "visor":
		if not await _capture_wind_visor():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "precip":
		if not await _capture_precip():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "sky":
		if not await _capture_sky():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "stands":
		if not await _capture_stands():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "gear":
		if not await _capture_gear():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "broadcast":
		if not await _capture_broadcast():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "stamps":
		if not await _capture_stamps():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "trail":
		if not await _capture_trail():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "c3":
		if not await _capture_c3():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "c3b":
		if not await _capture_c3b():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "f2":
		if not await _capture_f2():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "b5":
		if not await _capture_b5():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "b5b":
		if not await _capture_b5b():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "b5c":
		if not await _capture_b5c():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "e3":
		if not await _capture_e3():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "au1":
		if not await _capture_au1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "f3":
		if not await _capture_f3():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "ui1":
		if not await _capture_ui1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "pk2a":
		if not await _capture_pk2a():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "pk2b":
		if not await _capture_pk2b():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "cam1":
		if not await _capture_cam1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "pace1":
		if not await _capture_pace1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "pace2":
		if not await _capture_pace2():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "pace3":
		if not await _capture_pace3():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "pt37a":
		if not await _capture_pt37a():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "pt37e1":
		if not await _capture_pt37e1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "pt37e2":
		if not await _capture_pt37e2():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "pt37f":
		if not await _capture_pt37f():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "tenicons":
		if not await _capture_ten_icons():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "drawbridge":
		if not await _capture_draw_bridge():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "tradecard":
		if not await _capture_trade_card():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "ring1a":
		if not await _capture_ring1a():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "ring1b":
		if not await _capture_ring1b():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "en1":
		if not await _capture_en1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "luck1":
		if not await _capture_luck1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "clean1":
		if not await _capture_clean1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "mtr1":
		if not await _capture_mtr1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "sk1":
		if not await _capture_sk1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "sk2":
		if not await _capture_sk2():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "ui5b":
		if not await _capture_ui5b():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "ui5a":
		if not await _capture_ui5a():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "mtr2":
		if not await _capture_mtr2():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "ui4b":
		if not await _capture_ui4b():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "bug1":
		if not await _capture_bug1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "end":
		if not await _capture_end():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "tr3a":
		if not await _capture_tr3a():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "tr3b":
		if not await _capture_tr3b():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "amb2b":
		if not await _capture_amb2b():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "amb2a":
		if not await _capture_amb2a():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "amb1":
		if not await _capture_amb1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "lb1":
		if not await _capture_lb1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "tr2":
		if not await _capture_tr2():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "tr1":
		if not await _capture_tr1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "ui6":
		if not await _capture_ui6():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "ui4":
		if not await _capture_ui4():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "ui2":
		if not await _capture_ui2():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "ui3":
		if not await _capture_ui3():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "rs1":
		if not await _capture_rs1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "fx1":
		if not await _capture_fx1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "bl1":
		if not await _capture_bl1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "tw1":
		if not await _capture_tw1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "as2":
		if not await _capture_as2():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "as1":
		if not await _capture_as1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "mf1":
		if not await _capture_mf1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "pk1":
		if not await _capture_pk1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "boss2":
		if not await _capture_boss2():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "rt1":
		if not await _capture_rt1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "boss1":
		if not await _capture_boss1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "b5e":
		if not await _capture_b5e():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "b5d":
		if not await _capture_b5d():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "rw1":
		if not await _capture_rw1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "rw2":
		if not await _capture_rw2():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "c4":
		if not await _capture_c4():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "r2":
		if not await _capture_r2():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "r1":
		if not await _capture_r1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "g6":
		if not await _capture_g6():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "g5":
		if not await _capture_g5():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "cone5":
		if not await _capture_cone5():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "cone":
		if not await _capture_cone():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "icons":
		if not await _capture_icons():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "pause":
		if not await _capture_pause():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "shell":
		if not await _capture_shell():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "t1b":
		if not await _capture_t1b():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "t1":
		if not await _capture_t1():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	if OS.get_environment("FG_SHOT_PART") == "menu":
		if not await _capture_menu_and_rerolls():
			get_tree().quit(1)
			return
		get_tree().quit(0)
		return
	board.front.screen = FrontEnd.Screen.SELECT
	board.selecting = true
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	if not await _capture("kicker_select.png"):
		get_tree().quit(1)
		return
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	if not await _capture("view_rest.png"):
		get_tree().quit(1)
		return
	board.logic.press_space()
	board.logic.advance(0.42)
	board._approach_time = 0.42
	if not await _capture("view_runup.png"):
		get_tree().quit(1)
		return
	board.load_current_kick()
	_swing_meter(70.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration * 0.58)
	board._approach_time = 0.8
	if not await _capture("view_flight.png"):
		get_tree().quit(1)
		return
	board.logic.advance(board.logic.flight_duration)
	board.run.resolve_kick(board.logic.result_text, board.logic.offset_yards, board.logic.perfect)
	if not await _capture("view_result.png"):
		get_tree().quit(1)
		return
	var guard := 0
	while board.run.kick_number < 10 and guard < 40:
		if not board.run.last_result_made:
			board.run.phase = RunLogic.Phase.PLAYING
			board.run.kick_resolved = false
			board.script_good_kick()
		if not board.advance_run():
			break
		board.script_good_kick()
		guard += 1
	board.force_spot_side(1)
	board.advance_run()
	if not await _capture("view_wide.png"):
		get_tree().quit(1)
		return
	board.restart_run()
	board.run.resolve_kick("GOOD", 0.0, true)
	board.run.force_offer(["deep_bench", "big_leg", "steady_plant"])
	board.run.roll_offer()
	if not await _capture("walk_on_reroll.png"):
		get_tree().quit(1)
		return
	if not await _capture("offer_cards.png"):
		get_tree().quit(1)
		return
	board.run.pick_card(0)
	board.advance_run()
	if not await _capture("hud_upgrades.png"):
		get_tree().quit(1)
		return
	board.run.give(Loadout.PINPOINT, 1)
	if not await _capture("sweet_spot_meter.png"):
		get_tree().quit(1)
		return
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.confirm_kicker()
	if not await _capture("big_bruce_play.png"):
		get_tree().quit(1)
		return
	board.run.attempts = 2
	_finish_centered_power(4.0)
	board.run.resolve_kick(board.logic.result_text, board.logic.offset_yards, board.logic.perfect)
	if not await _capture("short_result.png"):
		get_tree().quit(1)
		return
	board.restart_run()
	board.logic.aim_degrees = rad_to_deg(atan(3.08 / 35.0))
	_finish_centered_power(80.0)
	board._bank_time = 0.15
	board.run.resolve_kick(board.logic.result_text, board.logic.offset_yards, board.logic.perfect)
	if not await _capture("bank_shot.png"):
		get_tree().quit(1)
		return
	board.restart_run()
	board.run.attempts = 2
	board.script_good_kick()
	board.advance_run()
	board.run.resolve_kick("SHORT", 0.0, false)
	if not await _capture("miss_same_kick.png"):
		get_tree().quit(1)
		return
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.attempts = 2
	_finish_centered_power(20.0)
	board.run.resolve_kick(board.logic.result_text, board.logic.offset_yards, board.logic.perfect)
	if not await _capture("power_20_short.png"):
		get_tree().quit(1)
		return
	board.restart_run()
	_finish_centered_power(50.0)
	board.run.resolve_kick(board.logic.result_text, board.logic.offset_yards, board.logic.perfect)
	if not await _capture("power_50_good.png"):
		get_tree().quit(1)
		return
	board.restart_run()
	_lock_full_power_straight()
	# In the air, past the posts and past where a P=50 kick lands.
	var flight: float = board.logic.flight_duration
	board.logic.advance(flight * (58.0 / _shown_yards()))
	if not await _capture("power_100_long.png"):
		get_tree().quit(1)
		return
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.resolve_kick("GOOD", 0.0, false)
	board.run.roll_offer()
	if not await _capture("upgrade_after_make.png"):
		get_tree().quit(1)
		return
	board.restart_run()
	board.run.attempts = 2
	var same_spot: float = board.run.spot_yards
	var same_wind: int = board.run.wind_speed
	board.run.resolve_kick("SHORT", 0.0, false)
	board.run.begin_retry()
	board.load_current_kick()
	if not await _capture("miss_no_upgrade.png"):
		get_tree().quit(1)
		return
	if board.run.kick_number != 1 or board.run.awaiting_offer or absf(board.run.spot_yards - same_spot) > 0.01 or board.run.wind_speed != same_wind:
		print("miss retry drifted")
		get_tree().quit(1)
		return
	board.run.give(Loadout.CANNON, 3)
	if not await _capture("big_leg_stacks.png"):
		get_tree().quit(1)
		return
	board.restart_run()
	if not await _capture("calm_kick.png"):
		get_tree().quit(1)
		return
	board.set_wind(10.0, 90.0)
	var stats: KickerStats = board.logic.stats
	board.logic.press_space()
	board.logic.advance(55.0 / stats.power_speed)
	board.logic.press_space()
	board.logic.advance(board.logic.power / stats.accuracy_speed)
	board.logic.press_space()
	var to_posts: float = board.logic.flight_duration * (34.0 / _shown_yards())
	board.logic.advance(to_posts)
	if not await _capture("wind_curve.png"):
		get_tree().quit(1)
		return
	board.load_current_kick()
	board.set_wind(10.0, 90.0)
	board.run.give(Loadout.WIND_VISOR, 2)
	board.logic.aim_degrees = 4.0
	if not await _capture("flag_laser.png"):
		get_tree().quit(1)
		return
	board.run.give(Loadout.STORM_CHASER, 1)
	board.load_current_kick()
	board.set_wind(10.0, 90.0)
	_finish_centered_power(50.0)
	board.run.resolve_kick(board.logic.result_text, board.logic.offset_yards, board.logic.perfect)
	if not await _capture("storm_score.png"):
		get_tree().quit(1)
		return
	board.open_select()
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	if not await _capture("select_headshots.png"):
		get_tree().quit(1)
		return
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	_log_posts("center")
	if not await _capture("stadium_center.png"):
		get_tree().quit(1)
		return
	board.cycle_spot()
	_log_posts("right_hash")
	if not await _capture("spot_right_hash.png"):
		get_tree().quit(1)
		return
	board.cycle_spot()
	_log_posts("right_wide")
	if not await _capture("spot_right_wide.png"):
		get_tree().quit(1)
		return
	board.cycle_spot()
	_log_posts("left_wide")
	if not await _capture("spot_left_wide.png"):
		get_tree().quit(1)
		return
	board.cycle_spot()
	_log_posts("left_hash")
	if not await _capture("spot_left_hash.png"):
		get_tree().quit(1)
		return
	board.cycle_spot()
	board.run.attempts = 2
	_finish_centered_power(20.0)
	board.run.resolve_kick(board.logic.result_text, board.logic.offset_yards, board.logic.perfect)
	if not await _capture("kick_short.png"):
		get_tree().quit(1)
		return
	board.load_current_kick()
	_finish_centered_power(55.0)
	print("GOOD? ", board.logic.result_text, " range ", board.logic.max_range)
	if not await _capture("kick_good.png"):
		get_tree().quit(1)
		return
	board.load_current_kick()
	board.set_wind(12.0, 90.0)
	var curve_stats: KickerStats = board.logic.stats
	board.logic.press_space()
	board.logic.advance(60.0 / curve_stats.power_speed)
	board.logic.press_space()
	board.logic.advance(board.logic.power / curve_stats.accuracy_speed)
	board.logic.press_space()
	board.logic.advance(board.logic.flight_duration * (32.0 / _shown_yards()))
	if not await _capture("windy_curve.png"):
		get_tree().quit(1)
		return
	board.load_current_kick()
	board.run.spot_yards = 6.0
	board.logic.kick_distance = 72.0
	board.logic.start_lateral_yards = 6.0
	board.refresh_view()
	_log_posts("long_right")
	if not await _capture("long_kick.png"):
		get_tree().quit(1)
		return
	board.run.spot_yards = 0.0
	board.load_current_kick()
	board.force_weather(RunLogic.RAIN)
	if not await _capture("weather_rain.png"):
		get_tree().quit(1)
		return
	board.force_weather(RunLogic.SNOW)
	if not await _capture("weather_snow.png"):
		get_tree().quit(1)
		return
	board.force_weather(RunLogic.MUD)
	if not await _capture("weather_mud.png"):
		get_tree().quit(1)
		return
	board.force_weather(RunLogic.THIN_AIR)
	if not await _capture("weather_thin_air.png"):
		get_tree().quit(1)
		return
	board.force_weather(RunLogic.ICED)
	_set_accuracy_needle(70.0, 0.12)
	if not await _capture("iced_needle_fade.png"):
		get_tree().quit(1)
		return
	_set_accuracy_needle(70.0, 0.55)
	if not await _capture("iced_needle_back.png"):
		get_tree().quit(1)
		return
	board.force_weather(RunLogic.CLEAR)
	_set_accuracy_needle(70.0, 0.35)
	if not await _capture("needle_always_visible.png"):
		get_tree().quit(1)
		return
	board.load_current_kick()
	board.pose_for_shot("idle")
	if not await _capture("anim_walk_idle.png"):
		get_tree().quit(1)
		return
	board.pose_for_shot("power")
	if not await _capture("anim_walk_power.png"):
		get_tree().quit(1)
		return
	board.pose_for_shot("high")
	if not await _capture("anim_walk_high.png"):
		get_tree().quit(1)
		return
	board.pose_for_shot("run")
	if not await _capture("anim_walk_run.png"):
		get_tree().quit(1)
		return
	board.pose_for_shot("plant")
	if not await _capture("anim_walk_plant.png"):
		get_tree().quit(1)
		return
	board.pose_for_shot("follow")
	if not await _capture("anim_walk_follow.png"):
		get_tree().quit(1)
		return
	board.load_current_kick()
	board.pose_for_shot("idle")
	if not await _capture("anim_walk_next.png"):
		get_tree().quit(1)
		return
	board.pose_for_shot("early")
	if not await _capture("anim_walk_early.png"):
		get_tree().quit(1)
		return
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.confirm_kicker()
	board.pose_for_shot("idle")
	if not await _capture("anim_bruce_idle.png"):
		get_tree().quit(1)
		return
	board.pose_for_shot("run")
	if not await _capture("anim_bruce_run.png"):
		get_tree().quit(1)
		return
	board.pose_for_shot("plant")
	if not await _capture("anim_bruce_plant.png"):
		get_tree().quit(1)
		return
	board.pose_for_shot("follow")
	if not await _capture("anim_bruce_follow.png"):
		get_tree().quit(1)
		return
	board.load_current_kick()
	board.pose_for_shot("idle")
	if not await _capture("anim_bruce_next.png"):
		get_tree().quit(1)
		return
	board.logic.phase = KickLogic.Phase.AIMING
	board.meter_time = 0.0
	board.force_weather(RunLogic.SQUEEZE)
	_log_posts("squeeze")
	if not await _capture("weather_squeeze.png"):
		get_tree().quit(1)
		return
	board.force_weather(RunLogic.MONSOON)
	if not await _capture("weather_monsoon.png"):
		get_tree().quit(1)
		return
	board.run.give(Loadout.CANNON, 1)
	board.force_weather(RunLogic.BIG_GAME)
	if not await _capture("weather_big_game.png"):
		get_tree().quit(1)
		return
	if not await _capture_records_story():
		get_tree().quit(1)
		return
	if not await _capture_range_hotfix():
		get_tree().quit(1)
		return
	if not await _capture_vitamin_shop():
		get_tree().quit(1)
		return
	if not await _capture_meter_row():
		get_tree().quit(1)
		return
	if not await _capture_needle():
		get_tree().quit(1)
		return
	if not await _capture_menus():
		get_tree().quit(1)
		return
	if not await _capture_modes():
		get_tree().quit(1)
		return
	if not await _capture_imported_art():
		get_tree().quit(1)
		return
	if not await _capture_clean_meter():
		get_tree().quit(1)
		return
	if not await _capture_roster():
		get_tree().quit(1)
		return
	if not await _capture_shank_meter():
		get_tree().quit(1)
		return
	if not await _capture_m2_kickers():
		get_tree().quit(1)
		return
	if not await _capture_ball_sprites():
		get_tree().quit(1)
		return
	if not await _capture_menu_and_rerolls():
		get_tree().quit(1)
		return
	if not await _capture_wind_visor():
		get_tree().quit(1)
		return
	if not await _capture_drive_lid():
		get_tree().quit(1)
		return
	get_tree().quit()


func _capture_records_story() -> bool:
	SaveData.reset_save()
	board.open_select()
	board.showing_records = true
	board.save_note = ""
	if not await _capture("records_empty.png"):
		return false
	board.showing_records = false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	if not await _capture("slots_empty.png"):
		return false
	_finish_centered_power(50.0)
	board.run.resolve_kick(board.logic.result_text, board.logic.offset_yards, board.logic.perfect)
	if not await _capture("trophy_extra_point.png"):
		return false
	board.run.force_offer([
		{"id": Loadout.SCOUT_LID, "slot": Loadout.HELMET, "kind": Loadout.EQUIPMENT, "rank": 1},
		{"id": Loadout.HERO_BALL, "slot": Loadout.PERK, "kind": Loadout.PERK, "rank": 1},
		{"id": Loadout.ICED, "slot": Loadout.CURSE, "kind": Loadout.CURSE, "rank": 1},
	])
	board.run.roll_offer()
	if not await _capture("loadout_offer.png"):
		return false
	if not await _capture("offer_sprite.png"):
		return false
	board.run.pick_card(0)
	if not await _capture("hud_scout.png"):
		return false
	board._hud.pinned_slot = 1
	board.refresh_view()
	if not await _capture("hud_tooltip.png"):
		return false
	board._hud.pinned_slot = -1
	board.run.force_offer([
		{"id": Loadout.SCOUT_LID, "slot": Loadout.HELMET, "kind": Loadout.EQUIPMENT, "rank": 2},
		{"id": Loadout.HERO_BALL, "slot": Loadout.PERK, "kind": Loadout.PERK, "rank": 1},
		{"id": Loadout.HEAVY, "slot": Loadout.CURSE, "kind": Loadout.CURSE, "rank": 1},
	])
	board.run.roll_offer()
	board.run.pick_card(0)
	if not await _capture("hud_scout_ii.png"):
		return false
	board.run.force_offer([
		{"id": Loadout.DOINK_CAP, "slot": Loadout.HELMET, "kind": Loadout.EQUIPMENT, "rank": 1},
		{"id": Loadout.HERO_BALL, "slot": Loadout.PERK, "kind": Loadout.PERK, "rank": 1},
		{"id": Loadout.ICED, "slot": Loadout.CURSE, "kind": Loadout.CURSE, "rank": 1},
	])
	board.run.roll_offer()
	var before_helmet: String = str(board.run.helmet_id)
	var before_rank: int = int(board.run.helmet_rank)
	board.run.skip_offer()
	if board.run.helmet_id != before_helmet or board.run.helmet_rank != before_rank or board.run.perks.size() != 0:
		print("skip changed a slot")
		return false
	if not await _capture("skip_slots.png"):
		return false
	board.run.force_offer([
		{"id": Loadout.CANNON, "slot": Loadout.CLEATS, "kind": Loadout.EQUIPMENT, "rank": 1},
		{"id": Loadout.DEEP_BENCH, "slot": Loadout.PERK, "kind": Loadout.PERK, "rank": 1},
		{"id": Loadout.ICED, "slot": Loadout.CURSE, "kind": Loadout.CURSE, "rank": 1},
	])
	board.run.roll_offer()
	board.run.pick_card(0)
	board.load_current_kick()
	if not await _capture("cannon_cleats_hud.png"):
		return false
	board.run.force_offer([
		{"id": Loadout.CANNON, "slot": Loadout.CLEATS, "kind": Loadout.EQUIPMENT, "rank": 2},
		{"id": Loadout.HOT_STREAK, "slot": Loadout.PERK, "kind": Loadout.PERK, "rank": 1},
		{"id": Loadout.SHAKY, "slot": Loadout.CURSE, "kind": Loadout.CURSE, "rank": 1},
	])
	board.run.roll_offer()
	if not await _capture("cannon_rankup_offer.png"):
		return false
	board.run.skip_offer()
	board.advance_run()
	if not await _capture("skip_no_curse.png"):
		return false
	board.run.give(Loadout.ICED)
	board.load_current_kick()
	board.logic.press_space()
	board.meter_time = 0.5
	if not await _capture("iced_hidden_meter.png"):
		return false
	board.run.resolve_kick("GOOD", 2.0, false)
	board.logic.result_text = "GOOD"
	board.logic.power = 50.0
	board.logic.max_range = 49.5
	board.logic.kick_distance = board.run.distance_yards()
	board.logic.phase = KickLogic.Phase.RESULT
	if not await _capture("iced_mult.png"):
		return false
	board.run.give(Loadout.DEEP_BENCH, 1)
	board.run.give(Loadout.HOT_STREAK, 1)
	board.run.force_offer([
		{"id": Loadout.CANNON, "slot": Loadout.CLEATS, "kind": Loadout.EQUIPMENT, "rank": 2},
		{"id": Loadout.DEEP_BENCH, "slot": Loadout.PERK, "kind": Loadout.PERK, "rank": 2},
		{"id": Loadout.NARROW, "slot": Loadout.CURSE, "kind": Loadout.CURSE, "rank": 1},
	])
	board.run.roll_offer()
	if not await _capture("two_perk_lock.png"):
		return false
	board.run.skip_offer()
	board.load_current_kick()
	if not await _capture("loadout_hud_slots.png"):
		return false
	board.run.attempts = 1
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.resolve_kick("SHORT", 0.0, false)
	board.open_select()
	board.showing_records = true
	if not await _capture("records_after_run.png"):
		return false
	SaveData.load_file()
	if not await _capture("persist_reload.png"):
		return false
	board.showing_records = false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	if not await _capture("slots_empty_again.png"):
		return false
	board.run.resolve_kick("GOOD", 0.0, true)
	board.advance_run()
	board.run.resolve_kick("GOOD", 0.0, true)
	board.run.attempts = 1
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.resolve_kick("SHORT", 0.0, false)
	if not await _capture("new_record.png"):
		return false
	board.open_select()
	board.showing_records = true
	board.tap_f9()
	if not await _capture("f9_warning.png"):
		return false
	board.tap_f9()
	if not await _capture("f9_reset.png"):
		return false
	return true


func _capture_range_hotfix() -> bool:
	board.showing_records = false
	board.save_note = ""
	board._note_time = 0.0
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.confirm_kicker()
	if not await _shoot_power_result(19, "bruce_p100_kick19_short.png", "SHORT", 70.0):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	if not await _shoot_power_result(14, "walkon_p100_kick14_short.png", "SHORT", 55.0):
		return false
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.confirm_kicker()
	board.run.give(Loadout.CANNON, 1)
	if not await _shoot_power_result(18, "bruce_cannon_kick18_good.png", "GOOD", 76.0):
		return false
	if not await _shoot_power_result(20, "bruce_cannon_kick20_good.png", "GOOD", 76.0):
		return false
	board.run.give(Loadout.CANNON, 5)
	board.load_current_kick()
	if not await _capture("cannon_rank_v.png"):
		return false
	board.run.give(Loadout.CANNON, 6)
	board.load_current_kick()
	if not await _capture("cannon_rank_vi.png"):
		return false
	board.run.give(Loadout.HOT_STREAK, 3)
	board.load_current_kick()
	if not await _capture("perk_rank_iii.png"):
		return false
	board.run.kick_number = 19
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = true
	board.run.last_result_made = true
	board.run.force_offer([
		{"id": Loadout.TWO_MINUTE, "slot": Loadout.PERK, "kind": Loadout.PERK, "rank": 1},
		{"id": Loadout.STORM_CHASER, "slot": Loadout.PERK, "kind": Loadout.PERK, "rank": 1},
		{"id": Loadout.SHAKY, "slot": Loadout.CURSE, "kind": Loadout.CURSE, "rank": 1},
	])
	board.run.roll_offer()
	if board.run.offer.size() != 3:
		print("two minute offer missing")
		return false
	if not await _capture("two_minute_offer.png"):
		return false
	board.run.skip_offer()
	board.run.helmet_id = Loadout.WIND_VISOR
	board.run.helmet_rank = 6
	board.run.gloves_id = Loadout.IRON_GRIP
	board.run.gloves_rank = 6
	board.run.perks = [{"id": Loadout.HOT_STREAK, "rank": 3}, {"id": Loadout.TWO_MINUTE, "rank": 3}]
	board.run.curse_ids = [Loadout.HEAVY, Loadout.SHANKY]
	board.run.rebuild_stats()
	board.run.kick_number = 19
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = true
	board.run.last_result_made = true
	board.run.roll_offer()
	if not board.run.awaiting_offer or board.run.offer.size() != 0:
		print("empty offer did not stay open, cards ", board.run.offer.size())
		return false
	if not await _capture("offer_empty_skip.png"):
		return false
	if board.run.pick_card(0) or board.run.pick_card(1) or board.run.pick_card(2):
		print("empty offer accepted a number key")
		return false
	if not board.run.skip_offer():
		print("empty offer did not skip")
		return false
	return true


func _capture_meter_row() -> bool:
	board.showing_records = false
	board.save_note = ""
	board.run.trophy_name = ""
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.cash_popup = ""
	board.run.vitamin_note = ""
	if not await _capture("meter_row_fresh.png"):
		return false
	board.logic.phase = KickLogic.Phase.POWER
	board.logic.needle = 48.0
	board.logic.power = 48.0
	board.logic.fill_power = 48.0
	board.logic.windup_left = 0.0
	board.logic.needle_angle = MeterGauge.power_angle(48.0)
	board.meter_time = 0.2
	if not await _capture("meter_power_mid.png"):
		return false
	board.logic.needle = 97.0
	board.logic.power = 97.0
	board.logic.fill_power = 97.0
	board.logic.needle_angle = MeterGauge.power_angle(97.0)
	if not await _capture("meter_power_redtip.png"):
		return false
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 80.0
	board.logic.fill_power = 80.0
	board.logic.needle = 6.0
	board.logic.needle_angle = MeterGauge.angle_from_error(6.0)
	if not await _capture("meter_accuracy_good.png"):
		return false
	board.logic.needle = 0.0
	board.logic.needle_angle = MeterGauge.angle_from_error(0.0)
	if not await _capture("meter_accuracy_perfect.png"):
		return false
	board.run.give(Loadout.PINPOINT, 4)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 80.0
	board.logic.fill_power = 80.0
	board.logic.needle = 0.0
	board.logic.needle_angle = MeterGauge.angle_from_error(0.0)
	if not await _capture("meter_pinpoint_wide.png"):
		return false
	board.run.give(Loadout.TIGHT)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 80.0
	board.logic.fill_power = 80.0
	board.logic.needle = 0.0
	board.logic.needle_angle = MeterGauge.angle_from_error(0.0)
	if not await _capture("meter_tight_window.png"):
		return false
	board.run.force_offer([
		{"id": Loadout.SCOUT_LID, "slot": Loadout.HELMET, "kind": Loadout.EQUIPMENT, "rank": 1},
		{"id": Loadout.HERO_BALL, "slot": Loadout.PERK, "kind": Loadout.PERK, "rank": 1},
		{"id": Loadout.SHANKY, "slot": Loadout.CURSE, "kind": Loadout.CURSE, "rank": 1},
	])
	board.run.roll_offer()
	if not await _capture("meter_offer_sprites.png"):
		return false
	board.run.skip_offer()
	board.run.give(Loadout.CANNON, 1)
	board.run.give(Loadout.SCOUT_LID, 1)
	board.run.give(Loadout.HERO_BALL, 1)
	board.run.give(Loadout.SHANKY)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	if not await _capture("meter_row_filled.png"):
		return false
	board.run.give(Loadout.SCOUT_LID, 2)
	board.load_current_kick()
	if not await _capture("meter_rank_badge.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.give(Loadout.ICED)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.POWER
	board.logic.needle = 40.0
	board.logic.power = 40.0
	board.meter_time = 0.5
	if not await _capture("meter_iced_curse_hidden.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.confirm_kicker()
	var step_guard := 0
	while board.run.kick_number < 5 and step_guard < 20:
		board.run.phase = RunLogic.Phase.PLAYING
		board.run.kick_resolved = false
		board.run.resolve_kick("GOOD", 2.0, false)
		board.run.leave_shop()
		if not board.advance_run():
			break
		step_guard += 1
	board.force_weather(RunLogic.ICED)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 80.0
	board.logic.fill_power = 80.0
	board.logic.needle = 11.4
	board.logic.needle_angle = MeterGauge.angle_from_error(11.4)
	board.meter_time = 0.3
	if not await _capture("meter_iced_boss_needle.png"):
		return false
	return true


func _capture_vitamin_shop() -> bool:
	board.showing_records = false
	board.save_note = ""
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.cash_popup = ""
	if not await _capture("shop_hud_zero.png"):
		return false
	board.script_good_kick()
	board.logic.result_text = "GOOD"
	board.logic.phase = KickLogic.Phase.RESULT
	if board.run.cash < 3 or board.run.cash_popup == "":
		print("cash popup missing ", board.run.cash, " ", board.run.cash_popup)
		return false
	if not await _capture("shop_cash_popup.png"):
		return false
	board.run.kick_number = 5
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = true
	board.run.last_result_made = true
	board.run.cash = 18
	board.run.set_seed(3)
	board.run.standard_bosses[10] = RunLogic.SQUEEZE
	board.run.kick10_boss = RunLogic.SQUEEZE
	board.run.open_shop()
	board.run.shop_stock = [Vitamins.PROTEIN, Vitamins.LUTEIN, Vitamins.TART]
	if board.run.next_boss_line() != "Next boss: The Squeeze":
		print("missing squeeze line")
		return false
	if not await _capture("shop_kick5.png"):
		return false
	board.run.buy_shelf(0)
	if str(board.run.belt[0]) != Vitamins.PROTEIN or str(board.run.shop_stock[0]) != "":
		print("buy did not fill Z")
		return false
	if not await _capture("shop_bought.png"):
		return false
	board.run.buy_shelf(1)
	board.run.buy_shelf(2)
	if board.run.shop_note != "Belt full: sell first":
		print("belt full note missing ", board.run.shop_note)
		return false
	if not await _capture("shop_belt_full.png"):
		return false
	board.run.sell_belt(0)
	if not await _capture("shop_after_sell.png"):
		return false
	board.run.leave_shop()
	board.run.kick_number = 10
	board.run.last_result_made = true
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.open_shop()
	if not await _capture("shop_kick10.png"):
		return false
	board.run.leave_shop()
	board.run.kick_number = 15
	board.run.last_result_made = true
	board.run.open_shop()
	if not await _capture("shop_kick15.png"):
		return false
	board.run.leave_shop()
	board.run.kick_number = 1
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.last_result_made = false
	board.run.trophy_name = ""
	board.run.cash_popup = ""
	board.run.belt = [Vitamins.PROTEIN, ""]
	board.run.cash_popup = ""
	board.run.vitamin_note = ""
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	if not board.run.use_belt(0):
		print("protein was not used")
		return false
	board.apply_live_vitamins()
	if not await _capture("shop_protein_used.png"):
		return false
	board.run.belt = [Vitamins.LUTEIN, ""]
	board.run.vitamin_note = ""
	board.set_wind(10.0, 90.0)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.aim_degrees = 4.0
	if not board.run.use_belt(0):
		print("lutein was not used")
		return false
	board.apply_live_vitamins()
	if board.logic.stats.path_percent < 100.0 or not board.logic.stats.flag_reader:
		print("lutein path flags missing")
		return false
	if not await _capture("shop_lutein_path.png"):
		return false
	board.run._clear_ball_vitamins()
	board.run.give(Loadout.ICED)
	board.run.give(Loadout.SHANKY)
	board.run.belt = [Vitamins.TART, ""]
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	if not board.run.use_belt(0) or not board.run.curse_prompt:
		print("tart prompt missing")
		return false
	if not await _capture("shop_tart_prompt.png"):
		return false
	return true


func _shoot_power_result(kick_number: int, file_name: String, expect: String, expect_range: float) -> bool:
	board.run.kick_number = kick_number
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.last_result_made = false
	board.run.awaiting_offer = false
	board.run.spot_yards = 0.0
	board.run.attempts = 3
	board.set_wind(0.0, 0.0)
	board.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	board.logic.set_seed(3)
	_finish_full_power()
	if board.logic.result_text != expect or absf(board.logic.max_range - expect_range) > 0.05:
		print(file_name, " got ", board.logic.result_text, " range ", board.logic.max_range, " power ", board.logic.power)
		return false
	return await _capture(file_name)


func _finish_full_power() -> void:
	_swing_meter(100.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)


func _set_accuracy_needle(power_value: float, along: float) -> void:
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = power_value
	board.logic.fill_power = power_value
	var error := 15.0 - clampf(along, 0.0, 1.0) * 30.0
	board.logic.needle = error
	board.logic.needle_angle = MeterGauge.angle_from_error(error)


func _log_posts(tag: String) -> void:
	var tee: Vector2 = board.world_to_screen(board._tee_position())
	var left: Vector2 = board.world_to_screen(Vector3(-board.run.post_half_gap(), 5.0, 0.0))
	var right: Vector2 = board.world_to_screen(Vector3(board.run.post_half_gap(), 5.0, 0.0))
	print(tag, " spot ", board.logic.start_lateral_yards, " tee_x ", tee.x, " post_x ", left.x, " ", right.x, " label ", RunLogic.spot_label(board.run.spot_yards))


func _lock_full_power_straight() -> void:
	for seed_value in 40:
		board.load_current_kick()
		board.logic.set_seed(seed_value)
		_swing_meter(99.0, 0.0)
		if board.logic.result_text == "GOOD" and absf(board.logic.offset_yards) < 1.5:
			return


func _finish_centered_power(power_value: float) -> void:
	_swing_meter(power_value, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)


func _swing_meter(power_value: float, error_value: float) -> void:
	board.logic.press_space()
	if board.logic.windup_left > 0.0:
		board.logic.advance(board.logic.windup_left)
	if power_value >= KickConstants.METER_MAX - 0.001:
		board.logic.take_power_press(board.logic.seconds_to_power(power_value))
	elif power_value > 0.0:
		board.logic.advance(board.logic.seconds_to_power(power_value))
		if board.logic.phase == KickLogic.Phase.POWER:
			board.logic.press_space()
	if board.logic.phase == KickLogic.Phase.ACCURACY:
		var wait: float = board.logic.seconds_until_error(error_value)
		if wait > 0.0:
			board.logic.advance(wait)
		if board.logic.phase == KickLogic.Phase.ACCURACY:
			board.logic.press_space()


func _capture_needle() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.showing_records = false
	board.save_note = ""
	board.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.needle_angle = MeterGauge.MAX_ANGLE
	board.meter_time = 0.0
	if not await _capture("needle_rest.png"):
		return false
	board.logic.press_space()
	board.logic.advance(MeterGauge.WINDUP_SEC)
	board.meter_time = MeterGauge.WINDUP_SEC
	print("NEEDLE windup angle ", board.logic.needle_angle, " P ", board.logic.power_true)
	if not await _capture("needle_windup.png"):
		return false
	board.logic.advance(0.5)
	board.meter_time = MeterGauge.WINDUP_SEC + 0.5
	print("NEEDLE power mid t=0.50s after POWER P=", board.logic.power_true, " angle ", board.logic.needle_angle)
	if not await _capture("needle_power_mid.png"):
		return false
	var locked: float = board.logic.needle_angle
	board.logic.press_space()
	board.logic.advance(0.15)
	print("NEEDLE lock continue fill ", board.logic.fill_power, " from angle ", locked, " to ", board.logic.needle_angle)
	if not await _capture("needle_power_lock_continue.png"):
		return false
	board.logic.advance(board.logic.seconds_until_error(6.0))
	print("NEEDLE good wedge e ", board.logic.needle, " angle ", board.logic.needle_angle)
	if not await _capture("needle_accuracy_good.png"):
		return false
	board.logic.advance(board.logic.seconds_until_error(0.0))
	board.logic.press_space()
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	board.run.resolve_kick(board.logic.result_text, board.logic.offset_yards, board.logic.perfect)
	print("NEEDLE perfect result ", board.logic.result_text, " perfect ", board.logic.perfect, " e ", board.logic.accuracy_error)
	if not await _capture("needle_accuracy_perfect.png"):
		return false
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(0.45)
	board.logic.press_space()
	board.logic.advance(board.logic.seconds_until_error(-15.0) + 0.02)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("NEEDLE timeout e ", board.logic.accuracy_error, " result ", board.logic.result_text, " angle ", board.logic.needle_angle)
	if not await _capture("needle_accuracy_timeout.png"):
		return false
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.take_power_press(board.logic.seconds_to_power(100.0))
	print("NEEDLE p100 P ", board.logic.power, " fill ", board.logic.fill_power, " angle ", board.logic.needle_angle, " phase ", board.logic.phase)
	if not await _capture("needle_p100_redtip.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.give(Loadout.HERO_BALL, 1)
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(0.5)
	print("NEEDLE hero t=0.50s P=", board.logic.power_true, " speed ", board.logic.stats.power_speed, " (plain would be 50)")
	if not await _capture("needle_hero_slow.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.give(Loadout.STONE)
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(0.5)
	print("NEEDLE stone toe t=0.50s P=", board.logic.power_true, " speed ", board.logic.stats.power_speed, " (plain would be 50)")
	if not await _capture("needle_stone_toe_fast.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.RAIN)
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(0.55)
	board.logic.press_space()
	board.logic.advance(board.logic.seconds_until_error(15.0))
	board.logic.advance(0.75)
	print("NEEDLE rain t=0.75s after MAX e=", board.logic.needle, " (clear would be about -7.5) angle ", board.logic.needle_angle)
	if not await _capture("needle_rain_acc_fast.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.give(Loadout.ICED)
	board.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(0.2)
	board.meter_time = 0.5
	print("NEEDLE iced curse fade ", board.run.needle_fades())
	if not await _capture("needle_iced_curse.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	var step_guard := 0
	while board.run.kick_number < 5 and step_guard < 20:
		board.run.phase = RunLogic.Phase.PLAYING
		board.run.kick_resolved = false
		board.run.resolve_kick("GOOD", 2.0, false)
		board.run.leave_shop()
		if not board.advance_run():
			break
		step_guard += 1
	board.force_weather(RunLogic.ICED)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 80.0
	board.logic.fill_power = 80.0
	board.logic.needle = 11.4
	board.logic.needle_angle = MeterGauge.angle_from_error(11.4)
	board.meter_time = 0.3
	print("NEEDLE iced boss fade ", RunLogic.iced_needle_alpha(board.run.needle_fades(), true, 80.0, 11.4))
	if not await _capture("needle_iced_boss.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.run.give(Loadout.PINPOINT, 4)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 70.0
	board.logic.fill_power = 70.0
	board.logic.needle = 0.0
	board.logic.needle_angle = MeterGauge.angle_from_error(0.0)
	print("NEEDLE pinpoint perfect band ", board.logic.stats.perfect_band, " good ", board.logic.stats.good_band)
	if not await _capture("needle_pinpoint_wide.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.give(Loadout.TIGHT)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 70.0
	board.logic.fill_power = 70.0
	board.logic.needle = 0.0
	board.logic.needle_angle = MeterGauge.angle_from_error(0.0)
	print("NEEDLE tight window perfect band ", board.logic.stats.perfect_band, " good ", board.logic.stats.good_band)
	if not await _capture("needle_tight_window.png"):
		return false
	return true


func _capture_trail() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	if not await _capture("trail_aim.png"):
		return false
	board.logic.press_space()
	board.refresh_view()
	if not await _capture("trail_meter.png"):
		return false
	board.load_current_kick()
	board.lock_shown_flight(100.0)
	board.fly_and_sample(0.48)
	if not await _capture("trail_35_make.png"):
		return false
	board.fly_and_sample(1.0)
	board.result_age = 0.45
	board.refresh_view()
	if not await _capture("trail_stamp.png"):
		return false
	board.result_age = 0.9
	board.settle_kick()
	board.tick_trail(0.7)
	board.refresh_view()
	if not await _capture("trail_offer.png"):
		return false
	print("TRAIL offer ", board.run.awaiting_offer, " alpha ", board.trail_alpha())
	board.run.awaiting_offer = false
	board.run.kick_resolved = false
	board.load_current_kick()
	board.set_wind(16.0, 90.0)
	board.run.give(Loadout.WIND_VISOR, 6)
	board._sync_debug_loadout()
	board.lock_shown_flight(92.0)
	board.fly_and_sample(0.72)
	if not await _capture("trail_wind.png"):
		return false
	board.load_current_kick()
	board.run.helmet_id = ""
	board.run.helmet_rank = 0
	board.set_wind(0.0, 0.0)
	board._sync_debug_loadout()
	board.lock_shown_flight(22.0)
	board.fly_and_sample(1.0)
	board.result_age = 0.45
	board.refresh_view()
	if not await _capture("trail_short.png"):
		return false
	board.load_current_kick()
	board.logic._shank()
	board.fly_and_sample(1.0)
	board.result_age = 0.45
	board.refresh_view()
	if not await _capture("trail_shank.png"):
		return false
	board.load_current_kick()
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	board.lock_shown_flight(100.0)
	board.fly_and_sample(0.8)
	if not await _capture("trail_200.png"):
		return false
	board.load_current_kick()
	board.cycle_debug_distance()
	board.lock_shown_flight(100.0)
	board.fly_and_sample(0.8)
	if not await _capture("trail_500.png"):
		return false
	board.load_current_kick()
	board.cycle_debug_distance()
	board.lock_shown_flight(100.0)
	board.fly_and_sample(0.85)
	if not await _capture("trail_1000.png"):
		return false
	var attempts: int = board.run.attempts
	var kick_number: int = board.run.kick_number
	board.load_current_kick()
	board.cycle_debug_distance()
	if not await _capture("trail_back_real.png"):
		return false
	print("TRAIL back kick ", board.run.kick_number, " attempts ", board.run.attempts, " preview ", board.preview_step())
	if board.run.attempts != attempts or board.run.kick_number != kick_number or board.preview_step() != 0:
		print("distance preview did not restore the kick")
		return false
	board.force_weather(RunLogic.RAIN)
	board.lock_shown_flight(100.0)
	board.fly_and_sample(0.62)
	if not await _capture("trail_rain.png"):
		return false
	board.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	board.run.stats.practice_per_quarter = 1
	board.run.practice_left = 1
	if not board.run.start_practice():
		print("practice swing did not start")
		return false
	board.lock_shown_flight(90.0)
	board.fly_and_sample(0.5)
	if not await _capture("trail_practice.png"):
		return false
	board.load_current_kick()
	return board.trail_count() == 0


func _capture_c3() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.logic.start_lateral_yards = 0.0
	board.run.spot_yards = 0.0
	board.refresh_view()
	if not await _capture("c3_35_center.png"):
		return false
	board.cycle_debug_distance()
	board.logic.start_lateral_yards = -3.0
	board.run.spot_yards = -3.0
	board.refresh_view()
	if not await _capture("c3_75_left_hash.png"):
		return false
	board.cycle_debug_distance()
	board.logic.start_lateral_yards = 0.0
	board.run.spot_yards = 0.0
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.refresh_view()
	if not await _capture("c3_200.png"):
		return false
	board.logic.start_lateral_yards = -3.0
	board.run.spot_yards = -3.0
	board.refresh_view()
	if not await _capture("c3_200_left_hash.png"):
		return false
	board.logic.start_lateral_yards = 6.0
	board.run.spot_yards = 6.0
	board.refresh_view()
	if not await _capture("c3_200_wide.png"):
		return false
	board.logic.start_lateral_yards = 0.0
	board.run.spot_yards = 0.0
	board.force_weather(RunLogic.SQUEEZE)
	if not await _capture("c3_squeeze.png"):
		return false
	board.force_weather(RunLogic.CLEAR)
	board.cycle_debug_distance()
	board.refresh_view()
	if not await _capture("c3_500.png"):
		return false
	board.cycle_debug_distance()
	board.refresh_view()
	if not await _capture("c3_1000.png"):
		return false
	var attempts: int = board.run.attempts
	var kick_number: int = board.run.kick_number
	board.cycle_debug_distance()
	board.logic.start_lateral_yards = 0.0
	board.run.spot_yards = 0.0
	board.refresh_view()
	if not await _capture("c3_back_real.png"):
		return false
	print("C3 back kick ", board.run.kick_number, " attempts ", board.run.attempts, " preview ", board.preview_step(), " yards ", board.logic.kick_distance)
	if board.run.attempts != attempts or board.run.kick_number != kick_number or board.preview_step() != 0 or not is_equal_approx(board.logic.kick_distance, 35.0):
		print("distance preview did not restore the kick")
		return false
	return true


func _capture_b5() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	if board._shift_weather(KEY_9) != RunLogic.LIGHTS:
		print("Shift+9 did not map to Under the Lights")
		return false
	board.force_weather(RunLogic.LIGHTS)
	board.glare_time = 0.5
	board.refresh_view()
	if not await _capture("b5_aim.png"):
		return false
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left + 0.22)
	board.refresh_view()
	if board.logic.phase != KickLogic.Phase.POWER:
		print("meter did not start")
		return false
	if not await _capture("b5_meter.png"):
		return false
	board.load_current_kick()
	board.force_weather(RunLogic.LIGHTS)
	board.glare_time = 0.5
	_swing_meter(70.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration * 0.45)
	board.refresh_view()
	if board.logic.phase == KickLogic.Phase.RESULT:
		print("flight already finished")
		return false
	if not await _capture("b5_flight.png"):
		return false
	board.run.standard_bosses[10] = RunLogic.LIGHTS
	board.run.kick10_boss = RunLogic.LIGHTS
	board.run.kick_number = 5
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = true
	board.run.last_result_made = true
	board.run.cash = 20
	board.run.open_shop()
	if board.run.next_boss_line() != "Next boss: UNDER THE LIGHTS":
		print("shop preview ", board.run.next_boss_line())
		return false
	if not await _capture("b5_shop_preview.png"):
		return false
	board.run.leave_shop()
	board.run.run_mode = "endless"
	board.run.kick_number = 10
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.last_result_made = false
	board.run.weather_forced = false
	board.run.endless_bosses = {10: RunLogic.LIGHTS}
	board.run._roll_weather()
	board.load_current_kick()
	if board.run.weather != RunLogic.LIGHTS or not board.run.is_boss():
		print("endless lights ", board.run.weather, board.run.is_boss())
		return false
	board.glare_time = 0.5
	board.refresh_view()
	if not await _capture("b5_endless.png"):
		return false
	return true


func _capture_b5b() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.LIGHTS)
	board.glare_time = 0.5
	board.refresh_view()
	if not board.lights_show() or int(board.lights_look["beams"]) < 4:
		print("35 yard beams ", board.lights_look)
		return false
	if not await _capture("b5b_35_aim.png"):
		return false
	board.load_current_kick()
	board.force_weather(RunLogic.LIGHTS)
	board.glare_time = 0.5
	_swing_meter(72.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration * 0.42)
	board.refresh_view()
	if board.logic.phase != KickLogic.Phase.FLIGHT:
		print("b5b flight phase ", board.logic.phase)
		return false
	if not await _capture("b5b_flight.png"):
		return false
	board.run.spot_yards = -3.0
	board.cycle_debug_distance()
	board.glare_time = 0.5
	board.refresh_view()
	if absf(board.logic.kick_distance - 75.0) > 0.1 or absf(board.run.spot_yards - (-3.0)) > 0.05:
		print("75 hash ", board.logic.kick_distance, " spot ", board.run.spot_yards)
		return false
	if not await _capture("b5b_75_hash.png"):
		return false
	board.cycle_debug_distance()
	board.glare_time = 0.5
	board.refresh_view()
	if absf(board.logic.kick_distance - 200.0) > 0.1:
		print("200 yards ", board.logic.kick_distance)
		return false
	if not await _capture("b5b_200.png"):
		return false
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	board.glare_time = 0.5
	board.refresh_view()
	if absf(board.logic.kick_distance - 1000.0) > 0.1:
		print("1000 yards ", board.logic.kick_distance)
		return false
	if int(board.lights_look["beams"]) < 4 or int(board.lights_look["beams"]) > 8:
		print("1000 beams ", board.lights_look)
		return false
	if not await _capture("b5b_1000.png"):
		return false
	board.run.spot_yards = 0.0
	board.cycle_debug_distance()
	board.force_weather(RunLogic.CLEAR)
	board.glare_time = 0.0
	board.refresh_view()
	if board.lights_show() or int(board.lights_look["beams"]) != 0:
		print("normal kick still lit ", board.lights_look)
		return false
	if not await _capture("b5b_normal.png"):
		return false
	return true


func _capture_b5c() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.spot_yards = 0.0
	board.logic.start_lateral_yards = 0.0
	board.logic.sync_tee()
	board.force_weather(RunLogic.LIGHTS)
	board.glare_time = 0.5
	board.refresh_view()
	if not _beams_on_tee("35 center"):
		return false
	if not await _capture("b5c_35_center.png"):
		return false
	board.run.spot_yards = -3.0
	board.cycle_debug_distance()
	board.glare_time = 0.5
	board.refresh_view()
	if absf(board.logic.kick_distance - 75.0) > 0.1 or absf(board.run.spot_yards - (-3.0)) > 0.05:
		print("75 left ", board.logic.kick_distance, " spot ", board.run.spot_yards)
		return false
	if not _beams_on_tee("75 left"):
		return false
	if not await _capture("b5c_75_left.png"):
		return false
	board.run.spot_yards = 0.0
	board.cycle_debug_distance()
	board.glare_time = 0.5
	board.refresh_view()
	if absf(board.logic.kick_distance - 200.0) > 0.1:
		print("200 yards ", board.logic.kick_distance)
		return false
	if not _beams_on_tee("200"):
		return false
	if not await _capture("b5c_200.png"):
		return false
	board.cycle_debug_distance()
	board.glare_time = 0.5
	board.refresh_view()
	if absf(board.logic.kick_distance - 500.0) > 0.1:
		print("500 yards ", board.logic.kick_distance)
		return false
	if not _beams_on_tee("500"):
		return false
	if not await _capture("b5c_500.png"):
		return false
	board.cycle_debug_distance()
	board.glare_time = 0.5
	board.refresh_view()
	if absf(board.logic.kick_distance - 1000.0) > 0.1:
		print("1000 yards ", board.logic.kick_distance)
		return false
	if not _beams_on_tee("1000"):
		return false
	if not await _capture("b5c_1000.png"):
		return false
	return true


func _capture_rw2() -> bool:
	board.open_select()
	board.highlight = Kickers.slot_for(Kickers.GARY)
	board.save_note = str(Kickers.get_def(Kickers.GARY).get("ball_description", ""))
	board.refresh_view()
	if board.save_note.find("3%") < 0 or board.save_note.find("+25%") < 0 or board.save_note.find("miss") < 0:
		print("lucky text ", board.save_note)
		return false
	if not await _capture("rw2_lucky_ball_text.png"):
		return false
	board.save_note = ""
	board.open_select()
	board.highlight = Kickers.slot_for(Kickers.VEX)
	var had_vex: bool = SaveData.has_unlock(Kickers.VEX)
	SaveData.unlocks[Kickers.VEX] = false
	board.save_note = ""
	board.refresh_view()
	if SelectCard.unlock_line(Kickers.VEX) != "MAKE A 500 YARD FIELD GOAL IN ENDLESS":
		print("vex unlock ", SelectCard.unlock_line(Kickers.VEX))
		SaveData.unlocks[Kickers.VEX] = had_vex
		return false
	if str(Kickers.get_def(Kickers.VEX).get("ball_description", "")).find("11 mph") < 0:
		print("vex ball ", Kickers.get_def(Kickers.VEX).get("ball_description", ""))
		SaveData.unlocks[Kickers.VEX] = had_vex
		return false
	if not await _capture("rw2_vex_card.png"):
		SaveData.unlocks[Kickers.VEX] = had_vex
		return false
	SaveData.unlocks[Kickers.VEX] = had_vex
	board.save_note = ""
	board.selecting = false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.run.set_wind(0.0, 0.0)
	board.run.attempts = 2
	board.run.resolve_kick("SHORT", 0.0, false)
	if not board.run.begin_retry():
		print("walk-on retry did not start")
		return false
	board.load_current_kick()
	board.refresh_view()
	if board.run.is_first_ball or absf(board.logic.max_range_at_full_power() - 61.0) > 0.05:
		print("clutch range ", board.logic.max_range_at_full_power(), " first ", board.run.is_first_ball)
		return false
	if not await _capture("rw2_walkon_clutch.png"):
		return false
	return true


func _capture_rw1() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.run.set_wind(0.0, 0.0)
	if not _offer_card(Loadout.IRON_GRIP, 6, Loadout.GLOVES):
		return false
	if Loadout.effect_line(Loadout.IRON_GRIP, 6).find("+5 yd") < 0:
		print("iron grip card ", Loadout.effect_line(Loadout.IRON_GRIP, 6))
		return false
	if not await _capture("rw1_iron_grip_vi_card.png"):
		return false
	if not _offer_card(Loadout.HEAVY, 1, Loadout.CURSE):
		return false
	if Loadout.effect_line(Loadout.HEAVY, 1).find("2%") < 0:
		print("heavy card ", Loadout.effect_line(Loadout.HEAVY, 1))
		return false
	if not await _capture("rw1_heavy_ball_card.png"):
		return false
	if not _offer_card(Loadout.WIND_VISOR, 4, Loadout.HELMET):
		return false
	var visor_line := Loadout.effect_line(Loadout.WIND_VISOR, 4)
	if visor_line.find("20%") < 0 or visor_line.find("40%") < 0:
		print("visor card ", visor_line)
		return false
	if not await _capture("rw1_visor_iv_card.png"):
		return false
	board.run.awaiting_offer = false
	board.run.offer = []
	board.run.give(Loadout.HEAVY)
	board.load_current_kick()
	board.run.set_wind(0.0, 0.0)
	board.logic.wind_speed = 0
	board.logic.wind_direction = 0.0
	var guard := 0
	while absf(board.logic.kick_distance - 500.0) > 0.1 and guard < 6:
		board.cycle_debug_distance()
		guard += 1
	board.refresh_view()
	if absf(board.logic.kick_distance - 500.0) > 0.1 or not board.logic.heavy_ball:
		print("heavy 500 ", board.logic.kick_distance, " heavy ", board.logic.heavy_ball)
		return false
	var plain := KickLogic.new()
	plain.kick_distance = 500.0
	plain.stats = board.logic.stats
	plain.heavy_ball = false
	plain.wind_speed = 0
	var bare_travel := float(plain.carry_plan(100.0, 0.0)["travel"])
	var heavy_travel := float(board.logic.max_range_at_full_power())
	var hit := bare_travel - heavy_travel
	if absf(hit - 10.0) > 0.05:
		print("heavy penalty ", hit)
		return false
	if not await _capture("rw1_heavy_500.png"):
		return false
	return true


func _offer_card(id: String, rank: int, slot: String) -> bool:
	var kind := Loadout.kind_of(id)
	board.run.force_offer([{"id": id, "rank": rank, "kind": kind, "slot": slot}])
	board.run.roll_offer()
	board.run.awaiting_offer = true
	board.refresh_view()
	if board.run.offer.is_empty() or str(board.run.offer[0].get("id", "")) != id:
		print("offer missed ", id)
		return false
	return true


func _capture_e3() -> bool:
	var saved_wins := SaveData.wins
	var saved_trophy := SaveData.has_trophy("season_complete")
	SaveData.wins = 0
	SaveData.trophies["season_complete"] = false
	board.selecting = false
	board.showing_records = false
	board.front.screen = FrontEnd.Screen.MAIN
	board.front.lock_message = ""
	board.front.menu_index = 0
	board.refresh_view()
	if not await _capture("e3_endless_locked.png"):
		return false
	SaveData.wins = 1
	board.front.menu_index = 1
	board.front.lock_message = ""
	board.refresh_view()
	print("E3 painting ", MenuLayout.find_texture_path(["main_menu_endless_unlocked.png"]), " unlocked ", board.front.endless_unlocked())
	if not await _capture("e3_endless_unlocked.png"):
		return false
	board.front.menu_index = 0
	board.refresh_view()
	if not await _capture("e3_hitboxes.png"):
		return false
	SaveData.wins = saved_wins
	SaveData.trophies["season_complete"] = saved_trophy
	return true


func _capture_au1() -> bool:
	await get_tree().create_timer(1.2).timeout
	if not await _capture("au1_menu_music.png"):
		return false
	Settings.set_volume("music", 50, false)
	Settings.set_volume("crowd", 50, false)
	board.front.screen = FrontEnd.Screen.OPTIONS
	board.front.focus = 0
	board.selecting = false
	board.refresh_view()
	if not await _capture("au1_options_sliders.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.open_select()
	board.confirm_kicker()
	await get_tree().create_timer(1.2).timeout
	if not await _capture("au1_crowd_run.png"):
		return false
	return true


func _capture_f3() -> bool:
	var saved := {}
	for id in [Kickers.PHIL, Kickers.GARY, Kickers.VEX, Kickers.COLE, Kickers.WILLOW, Kickers.CARLOS]:
		saved[id] = SaveData.has_unlock(id)
		SaveData.unlocks[id] = false
	SaveData.save_file()
	board.front.run_mode = "standard"
	SaveData.kickers[Kickers.WALK_ON]["tad_unlocked"] = 3
	SaveData.set_tad_selected(Kickers.WALK_ON, 2)
	board.open_select()
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.refresh_view()
	if not await _capture("f3_bruce.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.refresh_view()
	if not await _capture("f3_walk_on.png"):
		return false
	SaveData.unlocks[Kickers.CARLOS] = true
	board.highlight = Kickers.slot_for(Kickers.CARLOS)
	board.refresh_view()
	if not await _capture("f3_unlocked_third.png"):
		return false
	SaveData.unlocks[Kickers.CARLOS] = false
	board.highlight = Kickers.slot_for(Kickers.PHIL)
	board.refresh_view()
	if not await _capture("f3_locked.png"):
		return false
	for id in saved.keys():
		SaveData.unlocks[id] = bool(saved[id])
	SaveData.save_file()
	return true


func _capture_fx1() -> bool:
	board._taking_pictures = true
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.unlock_toast = "Willow Reed unlocked"
	board._unlock_seen = ""
	board.refresh_view()
	if not await _capture("fx1_unlock_toast_on.png"):
		return false
	board.run.unlock_toast = ""
	board.refresh_view()
	if not await _capture("fx1_unlock_toast_gone.png"):
		return false
	board.run.give(Loadout.CANNON, 1)
	board.run.give(Loadout.GEAR_MANAGER, 1)
	board.run.force_offer([
		{"id": Loadout.GEAR_MANAGER, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
		{"id": Loadout.HOT_STREAK, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
		{"id": Loadout.CANNON, "rank": 2, "kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS},
	])
	board.run.roll_offer()
	board._hud.pinned_slot = 3
	if not await _capture("fx1_em_card.png"):
		return false
	board.run.skip_offer()
	board._hud.pinned_slot = 3
	board.run.awaiting_offer = true
	board.run.offer = [
		{"id": Loadout.PINPOINT, "rank": 1, "kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS, "gm_second": true},
		{"id": Loadout.HOT_STREAK, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
		{"id": Loadout.CANNON, "rank": 2, "kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS},
	]
	if not await _capture("fx1_em_offer_second_card.png"):
		return false
	board.run.skip_offer()
	board._hud.pinned_slot = -1
	board.run.streak = 2
	board.run.give(Loadout.SUDDEN_DEATH)
	board.run.prepare_kick_stats()
	board._copy_run_onto_kick()
	if board.run.kick_mult_preview() < 7.0:
		print("fx1 mult ", board.run.kick_mult_preview())
		return false
	if not await _capture("fx1_mult_sudden_death.png"):
		return false
	board.run.run_mode = "endless"
	board.run.perks = [{"id": Loadout.STORM_CHASER, "rank": 6}]
	board.run.wind_speed = 40
	board.run.wind_direction = 90.0
	board.run.rebuild_stats()
	board.run.prepare_kick_stats()
	board._copy_run_onto_kick()
	if not await _capture("fx1_mult_wide_value.png"):
		return false
	board.run.curse_ids = []
	board.run.perks = []
	board.run.rebuild_stats()
	board.run.cash = 40
	board.run.kick_number = 5
	board.run.last_result_made = true
	board.run.open_shop()
	board.run.shop_stock = [Vitamins.PROTEIN, Vitamins.MAGNESIUM, Vitamins.PICKLE]
	board._shop_click(board._hud.shop_shelf_frames()[0].get_center())
	if str(board.run.shop_stock[0]) != "" or str(board.run.belt[0]) != Vitamins.PROTEIN:
		print("fx1 buy ", board.run.shop_stock, " ", board.run.belt)
		return false
	if not await _capture("fx1_shop_click_buy.png"):
		return false
	board.run.cash = 0
	board._shop_click(board._hud.shop_price_plate(board._hud.shop_shelf_frames()[1]).get_center())
	if board.run.shop_flash != "1":
		print("fx1 flash ", board.run.shop_flash)
		return false
	if not await _capture("fx1_shop_click_broke.png"):
		return false
	board.run.leave_shop()
	board.run.weather = RunLogic.CLEAR
	board.run.wind_speed = 18
	board.run.wind_direction = 90.0
	board.logic.wind_speed = 18
	board.logic.wind_direction = 90.0
	board.load_current_kick()
	board._place_ribbons()
	if not await _capture("fx1_wind_flags_red.png"):
		return false
	board.force_weather(RunLogic.LIGHTS)
	board.load_current_kick()
	board._place_ribbons()
	if not await _capture("fx1_wind_flags_red_lights.png"):
		return false
	board.force_weather(RunLogic.SNOW)
	board.load_current_kick()
	if not await _capture("fx1_snow_first_kick.png"):
		return false
	return true


func _capture_pk2b() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board._taking_pictures = true
	board.run.force_offer([
		{"id": Loadout.SUDDEN_DEATH, "rank": 1, "kind": Loadout.CURSE, "slot": Loadout.CURSE},
		{"id": Loadout.HOT_STREAK, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
		{"id": Loadout.CANNON, "rank": 1, "kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS},
	])
	board.run.roll_offer()
	if not await _capture("pk2b_offer_curse.png"):
		return false
	board.run.skip_offer()
	board.run.attempts = 3
	board.run.attempt_cap = 3
	board.run.give(Loadout.SUDDEN_DEATH)
	board.run.kick_resolved = false
	board.run.resolve_kick("GOOD", 2.0, false)
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.result_text = "GOOD"
	board.logic.offset_yards = 2.0
	board.logic.perfect = false
	board.logic.shanked = false
	board.logic.power = 80.0
	board.result_age = 0.5
	board.run.awaiting_offer = false
	if board.run.attempts != 1 or board.run.attempt_cap != 1 or board.run.score_line.find("× 5") < 0:
		print("pk2b sudden ", board.run.attempts, " ", board.run.attempt_cap, " ", board.run.score_line)
		return false
	if not await _capture("pk2b_sudden_death_hud.png"):
		return false
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.reset_kick()
	board.run.curse_ids = [Loadout.NO_HUDDLE]
	board.run.weather = RunLogic.CLEAR
	board.run.rebuild_stats()
	board.load_current_kick()
	board._arm_boss_twist()
	if board.clock_digit() != 5:
		print("pk2b clock ", board.clock_digit())
		return false
	if not await _capture("pk2b_no_huddle_clock.png"):
		return false
	board.run.force_weather(RunLogic.CLOCK)
	board._arm_boss_twist()
	if board.clock_digit() != 4:
		print("pk2b boss clock ", board.clock_digit(), " ", board.run.clock_seconds())
		return false
	if not await _capture("pk2b_no_huddle_boss.png"):
		return false
	board.logic.phase = KickLogic.Phase.AIMING
	board.run.weather = RunLogic.CLEAR
	board.run.curse_ids = [Loadout.ALL_NATURAL]
	board.run.rebuild_stats()
	board.run.belt = [Vitamins.PROTEIN, ""]
	board.run.use_belt(0)
	board._arm_boss_twist()
	if board.run.vitamin_note != "All natural" or str(board.run.belt[0]) != Vitamins.PROTEIN:
		print("pk2b belt ", board.run.vitamin_note, " ", board.run.belt)
		return false
	if not await _capture("pk2b_all_natural_belt.png"):
		return false
	board.run.vitamin_note = ""
	board.run.curse_ids = [Loadout.TRAINING_CAMP]
	board.run.camp_makes = 1
	board.run.rebuild_stats()
	board._hud.pinned_slot = 5
	board.refresh_view()
	if board.run.lived_effect_line(Loadout.TRAINING_CAMP, 1).find("Makes 1 of 3.") < 0:
		print("pk2b camp ", board.run.lived_effect_line(Loadout.TRAINING_CAMP, 1))
		return false
	if not await _capture("pk2b_camp_active.png"):
		return false
	board.run.camp_makes = 3
	board.run.rebuild_stats()
	board.load_current_kick()
	board._hud.pinned_slot = 5
	if board.run.lived_effect_line(Loadout.TRAINING_CAMP, 1) != "Training done. +10 yd":
		print("pk2b done ", board.run.lived_effect_line(Loadout.TRAINING_CAMP, 1))
		return false
	if not await _capture("pk2b_camp_done.png"):
		return false
	return true


func _capture_pk2a() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.force_offer([
		{"id": Loadout.HYPE_MAN, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
		{"id": Loadout.GEAR_MANAGER, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
		{"id": Loadout.TEAM_DOCTOR, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
	])
	board.run.roll_offer()
	if not await _capture("pk2a_offer_perks.png"):
		return false
	board.run.skip_offer()
	board.run.perks = []
	board.run.give(Loadout.HYPE_MAN, 1)
	board.run.give(Loadout.HOT_STREAK, 1)
	board.run.awaiting_offer = true
	board.run.last_result_made = true
	board.run.offer = [
		{"id": Loadout.HYPE_MAN, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
		{"id": Loadout.HOT_STREAK, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
	]
	board._hud.pinned_slot = 4
	board.refresh_view()
	if not await _capture("pk2a_hype_hotstreak.png"):
		return false
	board._hud.pinned_slot = -1
	board.run.perks = []
	board.run.gm_passes = 0
	board.run.gm_second_slots = []
	board.run.awaiting_offer = false
	board.run.offer = []
	board.run.give(Loadout.CANNON, 1)
	board.run.give(Loadout.WIND_VISOR, 1)
	board.run.give(Loadout.IRON_GRIP, 1)
	board.run.give(Loadout.GEAR_MANAGER, 1)
	board.run.awaiting_offer = true
	board.run.offer = [{"id": Loadout.PINPOINT, "rank": 1, "kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS, "gm_second": true}]
	if not board.run.pick_card(0):
		print("pk2a could not take Pinpoint")
		return false
	board.run.helmet2_id = Loadout.SCOUT_LID
	board.run.helmet2_rank = 1
	board.run.awaiting_offer = false
	board._sync_debug_loadout()
	if board.run.cleats2_id != Loadout.PINPOINT or board.run.helmet2_id != Loadout.SCOUT_LID:
		print("pk2a rail setup ", board.run.cleats2_id, " ", board.run.helmet2_id)
		return false
	if not await _capture("pk2a_gm_rail.png"):
		return false
	board.run.pk2_grants.append({"id": Loadout.GEAR_MANAGER, "rank": 1})
	board.run.debug_pk2(true)
	board._sync_debug_loadout()
	if board.run.gm_live() or board.run.cleats2_id != Loadout.PINPOINT:
		print("pk2a bench ", board.run.gm_live(), " ", board.run.cleats2_id)
		return false
	if not await _capture("pk2a_gm_benched.png"):
		return false
	board.run.perks = [{"id": Loadout.TEAM_DOCTOR, "rank": 1}]
	board.run.cash = 30
	board.run.kick_number = 5
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.last_result_made = true
	board.run.rebuild_stats()
	board.run.open_shop()
	board.run.shop_stock = [Vitamins.PROTEIN, Vitamins.MAGNESIUM, Vitamins.PICKLE]
	if board.run.vitamin_line(Vitamins.PROTEIN) != "+9 yd this kick":
		print("pk2a shop line ", board.run.vitamin_line(Vitamins.PROTEIN))
		return false
	if not await _capture("pk2a_doctor_shop.png"):
		return false
	return true


func _capture_ui1() -> bool:
	board.front.run_mode = "endless"
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.run_mode = "endless"
	board.run.cleats_id = Loadout.CANNON
	board.run.helmet_id = Loadout.TRUE_LID
	board.run.perks = [{"id": Loadout.HOT_STREAK, "rank": 2}]
	board.run.curse_ids = [Loadout.STONE]
	var names := {1: "i", 4: "iv", 12: "xii", 18: "xviii", 24: "xxiv"}
	for rank in [1, 4, 12, 18, 24]:
		board.run.cleats_rank = rank
		board.run.helmet_rank = 24 if rank == 18 else rank
		board._sync_debug_loadout()
		var file_name := "ui1_belt_%s.png" % str(names[rank])
		if not await _capture(file_name):
			return false
	board.run.cleats_rank = 18
	board.run.helmet_rank = 24
	board._sync_debug_loadout()
	if not await _capture_rail_closeup("ui1_belt_closeup.png"):
		return false
	board._hud.pinned_slot = 0
	board.refresh_view()
	if not await _capture("ui1_hover.png"):
		return false
	board._hud.pinned_slot = -1
	board.run.run_mode = "standard"
	board.run.cleats_rank = 6
	board.run.helmet_id = ""
	board.run.helmet_rank = 0
	board.run.perks = [{"id": Loadout.HOT_STREAK, "rank": 3}]
	board._sync_debug_loadout()
	if not await _capture("ui1_standard_vi_max.png"):
		return false
	board.run.force_offer([
		{"id": Loadout.TRUE_LID, "rank": 2, "kind": Loadout.EQUIPMENT, "slot": Loadout.HELMET},
		{"id": Loadout.HOT_STREAK, "rank": 1},
		{"id": Loadout.ICED, "rank": 1},
	])
	board.run.roll_offer()
	if not await _capture("ui1_offer_card.png"):
		return false
	return true


func _capture_rail_closeup(file_name: String) -> bool:
	board.refresh_view()
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var image: Image = board.get_viewport().get_texture().get_image()
	var hits: Array = board._hud.slot_hits
	if hits.size() < 2:
		print("UI1 rail closeup missed the slots")
		return false
	var first: Rect2 = hits[0]["rect"]
	var second: Rect2 = hits[1]["rect"]
	var box := Rect2i(int(first.position.x) - 4, int(first.position.y) - 4, int(second.end.x - first.position.x) + 8, int(first.size.y) + 8)
	box = box.intersection(Rect2i(0, 0, image.get_width(), image.get_height()))
	if box.size.x < 8:
		return false
	var part := image.get_region(box)
	part.resize(part.get_width() * 4, part.get_height() * 4, Image.INTERPOLATE_NEAREST)
	var err: Error = part.save_png(shot_dir.path_join(file_name))
	if err != OK:
		print("FAILED to save ", file_name, " error ", err)
		return false
	print("Saved ", shot_dir.path_join(file_name), " ", part.get_width(), "x", part.get_height())
	return true


func _capture_bl1() -> bool:
	board.front.run_mode = "standard"
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.refresh_view()
	var ball_px := float(board.sprite_screen_height(board._ball))
	var kicker_px := float(board.sprite_screen_height(board._kicker_sprite))
	print("BL1 tee ball px ", ball_px, " kicker px ", kicker_px, " ratio ", ball_px / maxf(kicker_px, 0.001), " height yd ", board.BALL_TEE_HEIGHT_YD)
	if not await _capture("bl1_tee_35.png"):
		return false
	if not await _capture_ball_closeup("bl1_tee_closeup.png"):
		return false
	if not _lock_flight(80.0):
		print("BL1 flight did not start")
		return false
	if not await _capture_tumble_strip("bl1_tumble_strip.png"):
		return false
	_set_flight_fraction(0.42)
	print("BL1 apex h ", board._ball.position.y, " shadow ", board._shadow.scale, " alpha ", board._shadow_mat.albedo_color.a)
	if not await _capture("bl1_apex_35.png"):
		return false
	board.logic.shanked = true
	board.logic.result_text = "SHANK"
	_set_flight_fraction(0.35)
	if not await _capture("bl1_shank.png"):
		return false
	for dist in [200.0, 500.0, 1000.0]:
		board.logic.shanked = false
		board.logic.result_text = ""
		board.logic.kick_distance = dist
		board.logic.travel_yards = dist
		board.logic.reached_uprights = true
		board.logic.flight_duration = 1.6
		board.logic.flight_elapsed = 0.0
		board.logic.phase = KickLogic.Phase.FLIGHT
		board._clear_trail()
		_fly_to(0.85)
		var shown := float(board.sprite_screen_height(board._ball))
		print("BL1 far ", dist, " ball y ", board._ball.position.y, " screen px ", shown, " trail ", board._trail_points.size())
		var name := "bl1_%d.png" % int(dist)
		if not await _capture(name):
			return false
	board.logic.kick_distance = 35.0
	board.logic.travel_yards = 40.0
	board.logic.reached_uprights = true
	board.force_weather(RunLogic.RAIN)
	board.logic.phase = KickLogic.Phase.FLIGHT
	_set_flight_fraction(0.4)
	if not await _capture("bl1_rain.png"):
		return false
	return true


func _lock_flight(power: float) -> bool:
	board.logic.press_space()
	if board.logic.windup_left > 0.0:
		board.logic.advance(board.logic.windup_left)
	board.logic.take_power_press(board.logic.seconds_to_power(power))
	if board.logic.phase == KickLogic.Phase.ACCURACY:
		var wait := float(board.logic.seconds_until_error(0.0))
		if wait > 0.0:
			board.logic.advance(wait)
		if board.logic.phase == KickLogic.Phase.ACCURACY:
			board.logic.press_space()
	board.refresh_view()
	return board.logic.phase == KickLogic.Phase.FLIGHT


func _fly_to(fraction: float) -> void:
	var end := float(board.logic.flight_duration) * fraction
	var guard := 0
	while float(board.logic.flight_elapsed) < end - 0.0001 and board.logic.phase == KickLogic.Phase.FLIGHT and guard < 80:
		var step := minf(0.05, end - float(board.logic.flight_elapsed))
		if step <= 0.0:
			break
		board.logic.advance(step)
		board._sample_trail()
		guard += 1
	board.refresh_view()


func _set_flight_fraction(fraction: float) -> void:
	board.logic.phase = KickLogic.Phase.FLIGHT
	board.logic.flight_elapsed = board.logic.flight_duration * fraction
	board.logic._update_ball()
	board.refresh_view()


func _capture_ball_closeup(file_name: String) -> bool:
	board.refresh_view()
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var image: Image = board.get_viewport().get_texture().get_image()
	var at: Vector2 = board.world_to_screen(board._ball.global_position)
	var crop := 36
	var box := Rect2i(int(at.x) - crop, int(at.y) - crop, crop * 2, crop * 2)
	box = box.intersection(Rect2i(0, 0, image.get_width(), image.get_height()))
	if box.size.x < 8 or box.size.y < 8:
		print("BL1 closeup missed ", at)
		return false
	var part := image.get_region(box)
	part.resize(part.get_width() * 4, part.get_height() * 4, Image.INTERPOLATE_NEAREST)
	var err: Error = part.save_png(shot_dir.path_join(file_name))
	if err != OK:
		print("FAILED to save ", file_name, " error ", err)
		return false
	print("Saved ", shot_dir.path_join(file_name), " ", part.get_width(), "x", part.get_height())
	return true


func _capture_tumble_strip(file_name: String) -> bool:
	var frames: Array[Image] = []
	for fraction in [0.02, 0.08, 0.14, 0.22, 0.30, 0.40]:
		_set_flight_fraction(fraction)
		var sy := float(board._ball.scale.y)
		print("BL1 tumble t ", fraction, " sy ", sy, " roll ", board._ball.rotation.y)
		await get_tree().process_frame
		await RenderingServer.frame_post_draw
		var image: Image = board.get_viewport().get_texture().get_image()
		frames.append(image.duplicate())
	if frames.is_empty():
		return false
	var frame: Image = frames[0]
	var sheet := Image.create(frame.get_width() * frames.size(), frame.get_height(), false, frame.get_format())
	for index in frames.size():
		var pic: Image = frames[index]
		sheet.blit_rect(pic, Rect2i(0, 0, pic.get_width(), pic.get_height()), Vector2i(index * frame.get_width(), 0))
	var err: Error = sheet.save_png(shot_dir.path_join(file_name))
	if err != OK:
		print("FAILED to save ", file_name, " error ", err)
		return false
	print("Saved ", shot_dir.path_join(file_name), " ", sheet.get_width(), "x", sheet.get_height())
	return true


func _capture_tw1() -> bool:
	var path := str(SaveData.file_path)
	var had_file := FileAccess.file_exists(path)
	var backup := PackedByteArray()
	if had_file:
		backup = FileAccess.get_file_as_bytes(path)
	board.front.run_mode = "standard"
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.confirm_kicker()
	board.run.belt = [Vitamins.PROTEIN, ""]
	board.apply_live_vitamins()
	var short := float(board.logic.max_range_at_full_power()) + 2.0
	board.logic.kick_distance = short
	board.logic.sync_tee()
	board.consider_too_weak()
	if board.too_weak_age >= 0.0:
		print("TW1 shake should have saved the kick")
		_restore_as2_save(had_file, path, backup)
		return false
	print("TW1 shake max ", board.logic.max_range_at_full_power(), " need ", board.logic.kick_distance)
	if not await _capture("tw1_shake_saves.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	board.run.belt = ["", ""]
	board.logic.kick_distance = board.run.distance_yards()
	board.apply_live_vitamins()
	board.logic.kick_distance = board.run.distance_yards()
	board.logic.sync_tee()
	board.too_weak_debug = ""
	board.debug_too_weak(true)
	print("TW1 breakdown ", board.too_weak_debug)
	if board.too_weak_debug == "":
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _capture("tw1_breakdown.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.debug_too_weak(false)
	if board.too_weak_age < 0.0:
		print("TW1 Y did not fire")
		_restore_as2_save(had_file, path, backup)
		return false
	board.too_weak_age = RunLogic.TOO_WEAK_BEAT + 0.2
	board.refresh_view()
	if not await _capture("tw1_stamp.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	board._finish_too_weak()
	if not await _capture("tw1_run_over.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	board.front.run_mode = "endless"
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.score = 80
	board.run.longest_make = 64.0
	board.run.kicks_made = 2
	board.debug_too_weak(false)
	if board.too_weak_age < 0.0:
		print("TW1 endless did not fire")
		_restore_as2_save(had_file, path, backup)
		return false
	board._finish_too_weak()
	print("TW1 endless score ", board.run.score, " long ", board.run.longest_make)
	if board.run.score != 80 or not is_equal_approx(board.run.longest_make, 64.0):
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _capture("tw1_endless_over.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	_restore_as2_save(had_file, path, backup)
	return true


func _capture_as2() -> bool:
	var path := str(SaveData.file_path)
	var had_file := FileAccess.file_exists(path)
	var backup := PackedByteArray()
	if had_file:
		backup = FileAccess.get_file_as_bytes(path)
	SaveData.unlocks[Kickers.PHIL] = true
	SaveData.kickers[Kickers.WALK_ON]["tad_unlocked"] = 5
	SaveData.kickers[Kickers.WALK_ON]["tad_selected"] = 4
	board.front.run_mode = "standard"
	board.open_select()
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.tad_picker_slot = -1
	board.refresh_view()
	var cards: Array = SelectCard.grid_rects()
	for pair in [[Kickers.WALK_ON, Kickers.slot_for(Kickers.WALK_ON)], [Kickers.PHIL, Kickers.slot_for(Kickers.PHIL)]]:
		var id := str(pair[0])
		var card: Rect2 = cards[int(pair[1])]
		var layout: Dictionary = SelectCard.picker_layout(card)
		var labels: Dictionary = SelectCard.label_boxes(card, id)
		print("AS2 boxes ", id, " picker ", layout["union"], " badge ", layout["badge"], " name ", labels["name"], " ball ", labels["ball"], " kit ", labels["kit"], " rank_tl ", labels["rank_tl"], " rank_br ", labels["rank_br"], " face ", labels["face"])
	if not await _capture("as2_browse.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	board.tad_picker_slot = Kickers.slot_for(Kickers.WALK_ON)
	board.refresh_view()
	if board._hud.tad_wheel.size.x < 1.0:
		print("AS2 picker did not open")
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _capture("as2_picker.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _capture_region("as2_picker_closeup.png", cards[Kickers.slot_for(Kickers.WALK_ON)].grow(6.0)):
		_restore_as2_save(had_file, path, backup)
		return false
	SaveData.kickers[Kickers.WALK_ON]["tad_unlocked"] = 10
	SaveData.kickers[Kickers.WALK_ON]["tad_selected"] = 6
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	var found := false
	for seed in 80:
		board.run._offer_rng.seed = seed + 1
		board.run.roll_offer()
		if board.run.offer.size() == 3 and _as2_curse_count(board.run.offer) == 1:
			found = true
			break
	if not found:
		print("AS2 no TAD 6 curse offer")
		_restore_as2_save(had_file, path, backup)
		return false
	var shown: Array = []
	for offer_card in board.run.offer:
		shown.append("%s:%s" % [str(offer_card.get("id", "")), str(offer_card.get("kind", ""))])
	print("AS2 tad6 offer ", shown)
	if not await _capture("as2_tad6_offer.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	board.open_select()
	SaveData.kickers[Kickers.WALK_ON]["tad_selected"] = 7
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	print("AS2 tad7 level ", board.run.tad_level, " power ", board.run.stats.power_speed, " omega ", board.logic._power_omega(), " base ", MeterGauge.omega_base())
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left + 0.18)
	if not await _capture("as2_tad7_meter.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	board.open_select()
	SaveData.kickers[Kickers.WALK_ON]["tad_selected"] = 8
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	var before := int(board.run.attempts)
	board.run.resolve_kick("GOOD", 0.0, false)
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.result_text = "GOOD"
	board.logic.shanked = false
	print("AS2 tad8 attempts ", before, " -> ", board.run.attempts, " cap ", board.run.attempt_cap)
	if int(board.run.attempts) != before:
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _capture("as2_tad8_attempts.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	board.open_select()
	SaveData.kickers[Kickers.WALK_ON]["tad_selected"] = 9
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	print("AS2 tad9 weather ", board.run.weather)
	if board.run.weather != RunLogic.RAIN and board.run.weather != RunLogic.SNOW and board.run.weather != RunLogic.MUD:
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _capture("as2_tad9_weather.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	board.open_select()
	SaveData.kickers[Kickers.WALK_ON]["tad_selected"] = 10
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board._twist_time = 1.0
	board._apply_post_slide()
	var left_x := 0.0
	var right_x := 0.0
	if board._post_l != null:
		left_x = board._post_l.position.x
		right_x = board._post_r.position.x
	print("AS2 tad10 weather ", board.run.weather, " armed ", board._twist_armed, " slide ", RunLogic.post_slide(board._twist_time), " posts ", left_x, right_x)
	if not board.run.posts_move() or absf(RunLogic.post_slide(board._twist_time)) < 2.5:
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _capture("as2_tad10_posts.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	_restore_as2_save(had_file, path, backup)
	return true


func _as2_curse_count(offer: Array) -> int:
	var count := 0
	for card in offer:
		if str(card.get("kind", "")) == Loadout.CURSE:
			count += 1
	return count


func _restore_as2_save(had_file: bool, path: String, backup: PackedByteArray) -> void:
	if not had_file:
		return
	var restored := FileAccess.open(path, FileAccess.WRITE)
	if restored == null:
		return
	restored.store_buffer(backup)
	restored.close()
	SaveData.load_file()


func _capture_region(file_name: String, region: Rect2) -> bool:
	board.refresh_view()
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var image: Image = board.get_viewport().get_texture().get_image()
	var box := Rect2i(int(region.position.x), int(region.position.y), int(region.size.x), int(region.size.y))
	box = box.intersection(Rect2i(0, 0, image.get_width(), image.get_height()))
	if box.size.x < 2 or box.size.y < 2:
		print("AS2 crop missed ", region)
		return false
	var crop := image.get_region(box)
	var err: Error = crop.save_png(shot_dir.path_join(file_name))
	if err != OK:
		print("FAILED to save ", file_name, " error ", err)
		return false
	print("Saved ", shot_dir.path_join(file_name), " ", crop.get_width(), "x", crop.get_height())
	return true


func _capture_as1() -> bool:
	board.front.run_mode = "standard"
	SaveData.kickers[Kickers.WALK_ON]["tad_unlocked"] = 3
	SaveData.set_tad_selected(Kickers.WALK_ON, 3)
	board.open_select()
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.refresh_view()
	if not await _capture("as1_select_tad.png"):
		return false
	board.confirm_kicker()
	board.load_current_kick()
	print("AS1 tad3 distance ", board.run.distance_yards(), " posts ", board.run.post_width(), " wind ", board.run.wind_speed)
	if board.run.tad_level != 3:
		print("tad level ", board.run.tad_level)
		return false
	if not await _capture("as1_hud_tad.png"):
		return false
	if not await _capture("as1_tad3_posts.png"):
		return false
	board.run.tad_level = 4
	board.load_current_kick()
	print("AS1 tad4 distance ", board.run.distance_yards(), " posts ", board.run.post_width())
	if not await _capture("as1_tad4_posts.png"):
		return false
	board.run.phase = RunLogic.Phase.WIN
	board.run.tad_toast = "TAD 1 UNLOCKED"
	board.refresh_view()
	if not await _capture("as1_unlock_toast.png"):
		return false
	return true


func _capture_mf1() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.take_power_press(board.logic.seconds_to_power(107.0))
	var before := float(board.logic.needle_angle)
	board.logic.advance(0.08)
	var after := float(board.logic.needle_angle)
	print("MF1 overpower ", board.logic.meter_popup, " ", before, " -> ", after)
	if str(board.logic.meter_popup) != "OVERPOWER" or after >= before - 1.0:
		print("overpower popup missed")
		return false
	if not await _capture("mf1_overpower_popup.png"):
		return false
	board.logic.reset_kick()
	board._apply_conditions()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.take_power_press(board.logic.seconds_to_power(80.0))
	board.logic.advance(board.logic.seconds_until_error(0.0))
	board.logic.press_space()
	board.logic.advance(0.08)
	print("MF1 perfect ", board.logic.meter_popup, " flight ", board.logic.flight_elapsed)
	if str(board.logic.meter_popup) != "PERFECT":
		print("perfect popup missed")
		return false
	if not await _capture("mf1_perfect_popup.png"):
		return false
	board.logic.reset_kick()
	board.run.give(Loadout.SECOND_LOOK, 1)
	board.run.second_look_bank = 3
	board.run.force_offer([
		{"id": Loadout.DEEP_BENCH, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
		{"id": Loadout.HOT_STREAK, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
		{"id": Loadout.GLASS_LEG, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
	])
	board.run.roll_offer()
	board.run.awaiting_offer = true
	board.refresh_view()
	if not board.run.free_reroll_ready() or board.run.second_look_bank != 3:
		print("free rerolls not ready")
		return false
	if not await _capture("mf1_free_rerolls.png"):
		return false
	return true


func _capture_pk1() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.give(Loadout.RAIN_DANCE, 1)
	board.run.force_weather(RunLogic.CLEAR)
	board._apply_conditions()
	var clear_max := float(board.logic.max_range_at_full_power())
	board.run.force_weather(RunLogic.RAIN)
	board._apply_conditions()
	var rain_max := float(board.logic.max_range_at_full_power())
	print("PK1 rain dance clear ", clear_max, " rain ", rain_max, " delta ", rain_max - clear_max)
	if not await _capture("pk1_rain_dance.png"):
		return false
	board.run.give(Loadout.SECOND_LOOK, 1)
	board.run.second_look_bank = 1
	board._apply_conditions()
	board.run.force_offer([
		{"id": Loadout.DEEP_BENCH, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
		{"id": Loadout.HOT_STREAK, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
		{"id": Loadout.GLASS_LEG, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
	])
	board.run.roll_offer()
	board.run.awaiting_offer = true
	board.refresh_view()
	if not board.run.free_reroll_ready():
		print("pk1 free reroll was not ready")
		return false
	if not await _capture("pk1_second_look.png"):
		return false
	board.run.skip_offer()
	board.run.perks = [{"id": Loadout.CHAIN_GANG, "rank": 1}]
	board.run.rebuild_stats()
	board.run.streak = 0
	board.run.force_weather(RunLogic.CLEAR)
	board._apply_conditions()
	var streak0 := float(board.logic.max_range_at_full_power())
	board.run.streak = 3
	board._apply_conditions()
	var streak3 := float(board.logic.max_range_at_full_power())
	print("PK1 chain gang streak 0 ", streak0, " streak 3 ", streak3, " delta ", streak3 - streak0)
	if not await _capture("pk1_chain_gang.png"):
		return false
	return true


func _capture_boss2() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	var first := ""
	var second := ""
	var first_seed := 0
	var second_seed := 0
	for seed_value in range(1, 40):
		board.run.set_seed(seed_value)
		board.run.new_run()
		board.run.kicker_id = Kickers.WALK_ON
		board.run.rebuild_stats()
		var boss := str(board.run.standard_bosses[5])
		if first == "":
			first = boss
			first_seed = seed_value
		elif boss != first:
			second = boss
			second_seed = seed_value
			break
	if first == "" or second == "":
		print("boss2 seeds did not differ")
		return false
	board.run.set_seed(first_seed)
	board.run.new_run()
	board.run.kicker_id = Kickers.WALK_ON
	board.run.rebuild_stats()
	board.run.kick_number = 5
	board.run._roll_weather()
	board.load_current_kick()
	if board.run.weather != first:
		print("run a ", board.run.weather, " ", first)
		return false
	if not await _capture("boss2_run_a.png"):
		return false
	board.run.set_seed(second_seed)
	board.run.new_run()
	board.run.kicker_id = Kickers.WALK_ON
	board.run.rebuild_stats()
	board.run.kick_number = 5
	board.run._roll_weather()
	board.load_current_kick()
	if board.run.weather != second:
		print("run b ", board.run.weather, " ", second)
		return false
	if not await _capture("boss2_run_b.png"):
		return false
	board.run.kick_number = 5
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = true
	board.run.last_result_made = true
	board.run.cash = 20
	board.run.open_shop()
	if not await _capture("boss2_shop_preview.png"):
		return false
	return true


func _capture_rt1() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(board.logic.seconds_to_power(107.0))
	if board.logic.power_true <= 100.0 or board.logic.phase != KickLogic.Phase.POWER:
		print("band ", board.logic.power_true, " ", board.logic.phase)
		return false
	if not await _capture("rt1_red_band.png"):
		return false
	board.load_current_kick()
	board.run.give(Loadout.IRON_GRIP, 6)
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(board.logic.seconds_to_power(110.0))
	if board.logic.stats.overpower_width < 20.0:
		print("wide ", board.logic.stats.overpower_width)
		return false
	if not await _capture("rt1_iron_grip_wide_band.png"):
		return false
	board.load_current_kick()
	board.run.gloves_id = ""
	board.run.gloves_rank = 0
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.take_power_press(board.logic.seconds_to_power(107.0))
	if not board.logic.overpower_paid or board.logic.overpower_hold <= 0.0:
		print("lock ", board.logic.overpower_paid, " ", board.logic.overpower_hold, " ", board.logic.power)
		return false
	if not await _capture("rt1_overpower_lock.png"):
		return false
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(board.logic.seconds_to_power(100.0 + board.logic.stats.overpower_width) + 0.03)
	if not board.logic.shanked:
		print("shank ", board.logic.phase, " ", board.logic.power_true)
		return false
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	board.result_age = 0.3
	board._pose = "follow"
	if not await _capture("rt1_shank_past_band.png"):
		return false
	return true


func _capture_boss1() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLOCK)
	board.logic.phase = KickLogic.Phase.AIMING
	board._arm_boss_twist()
	board.refresh_view()
	if board.clock_digit() != 4 or board.run.weather != RunLogic.CLOCK:
		print("clock ", board.clock_digit(), " ", board.run.weather)
		return false
	if not await _capture("boss1_kick_clock.png"):
		return false
	board.force_weather(RunLogic.MOVING)
	board._twist_time = 1.0
	board._twist_armed = true
	board.logic.phase = KickLogic.Phase.AIMING
	board.refresh_view()
	var center_a := float(board._post_l.position.x + board._post_r.position.x) * 0.5
	if center_a < 2.5:
		print("posts a ", center_a)
		return false
	if not await _capture("boss1_moving_posts_a.png"):
		return false
	board._twist_time = 3.0
	board.refresh_view()
	var center_b := float(board._post_l.position.x + board._post_r.position.x) * 0.5
	if center_b > -2.5:
		print("posts b ", center_b)
		return false
	if not await _capture("boss1_moving_posts_b.png"):
		return false
	return true


func _capture_b5e() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.spot_yards = 0.0
	board.logic.start_lateral_yards = 0.0
	board.logic.sync_tee()
	board.force_weather(RunLogic.LIGHTS)
	board.glare_time = 0.5
	board.refresh_view()
	if not _beams_on_tee("b5e 35"):
		return false
	if not await _capture("b5e_35.png"):
		return false
	board.run.spot_yards = 0.0
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	board.glare_time = 0.5
	board.refresh_view()
	if absf(board.logic.kick_distance - 200.0) > 0.1:
		print("b5e 200 ", board.logic.kick_distance)
		return false
	if not _beams_on_tee("b5e 200"):
		return false
	if not await _capture("b5e_200.png"):
		return false
	board.cycle_debug_distance()
	board.glare_time = 0.5
	board.refresh_view()
	if absf(board.logic.kick_distance - 500.0) > 0.1:
		print("b5e 500 ", board.logic.kick_distance)
		return false
	if not _beams_on_tee("b5e 500"):
		return false
	if not await _capture("b5e_500.png"):
		return false
	board.cycle_debug_distance()
	board.glare_time = 0.5
	board.refresh_view()
	if absf(board.logic.kick_distance - 1000.0) > 0.1:
		print("b5e 1000 ", board.logic.kick_distance)
		return false
	if not _beams_on_tee("b5e 1000"):
		return false
	if not await _capture("b5e_1000.png"):
		return false
	return true


func _capture_b5d() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.spot_yards = 0.0
	board.logic.start_lateral_yards = 0.0
	board.logic.sync_tee()
	board.force_weather(RunLogic.LIGHTS)
	board.glare_time = 0.5
	board.refresh_view()
	if not _beams_on_tee("b5d 35"):
		return false
	if not await _capture("b5d_35.png"):
		return false
	board.run.spot_yards = 0.0
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	board.glare_time = 0.5
	board.refresh_view()
	if absf(board.logic.kick_distance - 200.0) > 0.1:
		print("b5d 200 ", board.logic.kick_distance)
		return false
	if not _beams_on_tee("b5d 200"):
		return false
	if not await _capture("b5d_200.png"):
		return false
	board.cycle_debug_distance()
	board.glare_time = 0.5
	board.refresh_view()
	if absf(board.logic.kick_distance - 500.0) > 0.1:
		print("b5d 500 ", board.logic.kick_distance)
		return false
	if not _beams_on_tee("b5d 500"):
		return false
	if not await _capture("b5d_500.png"):
		return false
	board.cycle_debug_distance()
	board.glare_time = 0.5
	board.refresh_view()
	if absf(board.logic.kick_distance - 1000.0) > 0.1:
		print("b5d 1000 ", board.logic.kick_distance)
		return false
	if not _beams_on_tee("b5d 1000"):
		return false
	if not await _capture("b5d_1000.png"):
		return false
	return true


func _beams_on_tee(label: String) -> bool:
	if not board.lights_show() or int(board.lights_look["beams"]) < 2:
		print(label, " lights ", board.lights_look)
		return false
	var tee: Vector3 = board._tee_position()
	var pools := 0
	for child in board._beams.get_children():
		if not str(child.name).begins_with("Pool"):
			continue
		pools += 1
		var at: Vector3 = (child as Node3D).position
		if Vector2(at.x - tee.x, at.z - tee.z).length() > 4.0:
			print(label, " pool ", at, " tee ", tee)
			return false
	if pools < 4:
		print(label, " pools ", pools)
		return false
	return true


func _capture_c4() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.run.wind_speed = 0
	board.run.wind_direction = 0.0
	board.load_current_kick()
	var attempts: int = board.run.attempts
	var kick_number: int = board.run.kick_number
	if not await _capture("c4_35_center.png"):
		return false
	board.run.kick_number = 13
	board.run.spot_yards = 6.0
	board.load_current_kick()
	if not is_equal_approx(board.logic.kick_distance, 62.0):
		print("kick 13 is ", board.logic.kick_distance)
		return false
	if not await _capture("c4_62_right_wide.png"):
		return false
	board.run.kick_number = 1
	board.run.spot_yards = 0.0
	board.load_current_kick()
	board.cycle_debug_distance()
	var guard := 0
	while absf(board.run.spot_yards - (-3.0)) > 0.05 and guard < 6:
		board.cycle_spot()
		guard += 1
	if absf(board.logic.kick_distance - 75.0) > 0.1 or absf(board.run.spot_yards - (-3.0)) > 0.05:
		print("75 left hash ", board.logic.kick_distance, " spot ", board.run.spot_yards)
		return false
	if not await _capture("c4_75_left_hash.png"):
		return false
	board.run.spot_yards = 0.0
	board.logic.start_lateral_yards = 0.0
	board.logic.sync_tee()
	board.cycle_debug_distance()
	board.refresh_view()
	if not await _capture("c4_200.png"):
		return false
	board.cycle_debug_distance()
	board.refresh_view()
	if not await _capture("c4_500.png"):
		return false
	board.cycle_debug_distance()
	board.refresh_view()
	if not await _capture("c4_1000.png"):
		return false
	board.cycle_debug_distance()
	board.refresh_view()
	if board.preview_step() != 0 or board.run.attempts != attempts or board.run.kick_number != kick_number:
		print("C4 back kick ", board.run.kick_number, " attempts ", board.run.attempts, " preview ", board.preview_step())
		return false
	return true


func _capture_r2() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.run.attempts = 3
	board.run.give(Loadout.DRIVE_LID, 1)
	if not board.run.arm_debug_ring():
		print("ring debug did not arm")
		return false
	board.run.wind_speed = 0
	board.run.wind_direction = 0.0
	board.load_current_kick()
	var center: float = board.logic.ring_center
	var dist: float = board.logic.kick_distance
	var aim: float = rad_to_deg(atan((center - board.logic.start_lateral_yards) / dist))
	board.logic.aim_degrees = aim
	board.logic.aim_base = aim
	_swing_meter(80.0, 0.0)
	if board.logic.phase != KickLogic.Phase.FLIGHT:
		print("flight did not start ", board.logic.phase)
		return false
	board.logic.advance(board.logic.flight_duration * 0.55)
	board.refresh_view()
	if not board._ring.visible or board.logic.ball_forward_yards >= board.logic.kick_distance:
		print("ring hidden in flight ", board._ring.visible, " ball ", board.logic.ball_forward_yards)
		return false
	if not await _capture("r2_flight_ring.png"):
		return false
	board.load_current_kick()
	board.run.attempts = 3
	var away := -8.0 if center > 0.0 else 8.0
	board.logic.aim_degrees = away
	board.logic.aim_base = away
	_swing_meter(80.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	if board.logic.result_text == "BONUS RING":
		print("the miss threaded the ring")
		return false
	board.result_age = 0.9
	board.settle_kick()
	if not board.run.ring_showing() or not board._ring.visible:
		print("ring missing after the miss")
		return false
	if not await _capture("r2_miss_retry.png"):
		return false
	board.load_current_kick()
	board.run.attempts = 3
	center = board.logic.ring_center
	dist = board.logic.kick_distance
	aim = rad_to_deg(atan((center - board.logic.start_lateral_yards) / dist))
	board.logic.aim_degrees = aim
	board.logic.aim_base = aim
	_swing_meter(90.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	if board.logic.result_text != "BONUS RING":
		print("collect missed ", board.logic.result_text, " offset ", board.logic.offset_yards, " center ", center)
		return false
	board.refresh_view()
	board._tick_ring(0.3)
	board.result_age = 0.9
	board.settle_kick()
	if not board.run.awaiting_offer:
		print("ring offer did not open")
		return false
	for card in board.run.offer:
		if str(card.get("id", "")) == Loadout.DRIVE_LID or int(card.get("rank", 0)) > 1:
			print("offer repeated Drive Lid ", card)
			return false
	if not await _capture("r2_ring_offer.png"):
		return false
	var helmet_card := -1
	for i in board.run.offer.size():
		if str(board.run.offer[i].get("slot", "")) == Loadout.HELMET:
			helmet_card = i
	if helmet_card < 0 or not board.run.pick_card(helmet_card):
		print("no second helmet to pick")
		return false
	board._after_cards()
	if board.run.helmet_id != Loadout.DRIVE_LID or board.run.helmet2_id == "":
		print("second helmet missing ", board.run.helmet_id, board.run.helmet2_id)
		return false
	if not await _capture("r2_two_helmets.png"):
		return false
	return true


func _capture_r1() -> bool:
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	if not board.run.arm_debug_ring():
		print("debug B did not arm a ring on kick 1")
		return false
	board.refresh_view()
	if not board._ring.visible:
		print("debug ring is not on kick 1")
		return false
	if not await _capture("r1_debug_kick1.png"):
		return false
	board.run.kick_number = 12
	board.load_current_kick()
	if board.run.ring_showing():
		print("kick 12 showed a ring")
		return false
	board.run.kick_number = 13
	board.run.wind_speed = 0
	board.run.wind_direction = 0.0
	board.run.weather_forced = true
	board.run.weather = RunLogic.CLEAR
	board.run.spot_yards = 6.0
	board.run.streak = 2
	board.load_current_kick()
	if not board.run.ring_showing() or not board._ring.visible:
		print("kick 13 ring missing")
		return false
	if not await _capture("r1_kick13_ring.png"):
		return false
	board.run.kick_number = 14
	board.load_current_kick()
	if board.run.ring_showing():
		print("kick 14 showed a ring")
		return false
	board.run.kick_number = 13
	board.run.spot_yards = -3.0
	board.run.wind_speed = 0
	board.load_current_kick()
	if not board._ring.visible:
		print("hash ring missing")
		return false
	if not await _capture("r1_hash_reachable.png"):
		return false
	board.run.spot_yards = 6.0
	board.load_current_kick()
	var center: float = board.logic.ring_center
	var aim := rad_to_deg(atan((center - board.logic.start_lateral_yards) / board.logic.kick_distance))
	board.logic.aim_degrees = aim
	board.logic.aim_base = aim
	board.run.attempts = 3
	var attempts: int = board.run.attempts
	_swing_meter(100.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("RING result ", board.logic.result_text, " offset ", board.logic.offset_yards, " center ", center, " aim ", aim)
	if board.logic.result_text != "BONUS RING":
		return false
	board.refresh_view()
	board._tick_ring(0.3)
	board.result_age = 0.30
	board._step_kick_pose(0.0)
	board.refresh_view()
	if board._ring.visible:
		print("ring stayed up after the collect")
		return false
	if not await _capture("r1_bonus_stamp.png"):
		return false
	board.result_age = 0.9
	board.settle_kick()
	if not board.run.awaiting_offer or board.run.offer.size() != 3 or board.run.attempts != attempts - 1:
		print("offer ", board.run.awaiting_offer, " cards ", board.run.offer.size(), " attempts ", board.run.attempts, " skipped ", board.run.ring_offer_skipped)
		return false
	if not await _capture("r1_bonus_offer.png"):
		return false
	if not board.run.skip_offer():
		print("ring offer did not skip")
		return false
	board._after_cards()
	if board.run.kick_number != 13 or board.run.ring_showing() or board.run.attempts != attempts - 1:
		print("retry ", board.run.kick_number, " ring ", board.run.ring_showing(), " attempts ", board.run.attempts)
		return false
	if not await _capture("r1_kick13_retry.png"):
		return false
	board.run.run_mode = "endless"
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_number = 16
	board.load_current_kick()
	if board.run.ring_showing():
		print("endless kick 16 showed a ring")
		return false
	board.run.kick_number = 17
	board.run.wind_speed = 0
	board.run.spot_yards = 0.0
	board.load_current_kick()
	if not board.run.ring_showing() or absf(board.run.distance_yards() - 100.0) > 0.1:
		print("kick 17 ", board.run.distance_yards(), " ring ", board.run.ring_showing())
		return false
	if not await _capture("r1_endless_100.png"):
		return false
	board.run.kick_number = 18
	board.load_current_kick()
	if board.run.ring_showing():
		print("endless kick 18 showed a ring")
		return false
	board.run.kick_number = 17
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.load_current_kick()
	board.run.practice_left = 1
	board.run.stats.practice_per_quarter = 1
	if not board.run.start_practice():
		print("practice did not start")
		return false
	board.refresh_view()
	if board.run.ring_showing() or board._ring.visible:
		print("practice showed the ring")
		return false
	board.run.end_practice()
	board.load_current_kick()
	if not board.run.ring_showing():
		print("ring did not return after practice")
		return false
	board.run.attempts = 1
	board.logic.result_text = "BONUS RING"
	board.run.resolve_kick("BONUS RING", board.logic.ring_center, false)
	if board.run.phase != RunLogic.Phase.GAME_OVER or board.run.awaiting_offer or board.run.ring_offer_pending:
		print("last-attempt ring opened an offer")
		return false
	return true


func _capture_g6() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.force_weather(RunLogic.CLEAR)
	board.refresh_view()
	if not await _capture("g6_35_center.png"):
		return false
	if not await _capture_roof("g6_roof_crop.png"):
		return false
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	board.refresh_view()
	if not await _capture("g6_200.png"):
		return false
	board.logic.start_lateral_yards = -3.0
	board.run.spot_yards = -3.0
	board.logic.sync_tee()
	board.refresh_view()
	if not await _capture("g6_200_hash.png"):
		return false
	board.logic.start_lateral_yards = 6.0
	board.run.spot_yards = 6.0
	board.logic.sync_tee()
	board.refresh_view()
	if not await _capture("g6_200_wide.png"):
		return false
	board.logic.start_lateral_yards = 0.0
	board.run.spot_yards = 0.0
	board.logic.sync_tee()
	board.cycle_debug_distance()
	board.refresh_view()
	if not await _capture("g6_500.png"):
		return false
	if not await _capture("g6_mix.png"):
		return false
	board.cycle_debug_distance()
	board.refresh_view()
	if not await _capture("g6_1000.png"):
		return false
	var attempts: int = board.run.attempts
	var kick_number: int = board.run.kick_number
	board.cycle_debug_distance()
	board.force_weather(RunLogic.CLEAR)
	board.refresh_view()
	if board.preview_step() != 0 or board.run.attempts != attempts or board.run.kick_number != kick_number:
		print("J did not restore the kick")
		return false
	if not await _capture("g6_back_real.png"):
		return false
	board.force_weather(RunLogic.RAIN)
	board.refresh_view()
	if not await _capture("g6_rain.png"):
		return false
	board.force_weather(RunLogic.CLEAR)
	return true


func _capture_roof(file_name: String) -> bool:
	board.refresh_view()
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var image: Image = board.get_viewport().get_texture().get_image()
	# Left sideline roof, where the gantry should clear the stands.
	var box := Rect2i(0, 0, 240, 160)
	var crop: Image = image.get_region(box)
	var path := shot_dir.path_join(file_name)
	var err: Error = crop.save_png(path)
	if err != OK:
		print("FAILED to save ", path, " error ", err)
		return false
	print("Saved ", path, " ", crop.get_width(), "x", crop.get_height())
	return true


func _show_reaction(result: String, age: float, shanked: bool) -> void:
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.result_text = result
	board.logic.shanked = shanked
	board.logic.perfect = false
	board.logic.power = 80.0
	board.logic.offset_yards = 1.5
	board.logic.accuracy_error = 6.0
	board.logic.bank_shot = false
	board.logic.insured = false
	board.run.practicing = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.awaiting_offer = false
	board.result_age = age
	board._step_kick_pose(0.0)
	board.refresh_view()


func _capture_g5() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	_show_reaction("GOOD", 0.25, false)
	if board._pose != "react_up":
		print("make did not reach the fist, pose ", board._pose)
		return false
	if not await _capture("g5_walkon_make_up.png"):
		return false
	_show_reaction("GOOD", 0.55, false)
	if not await _capture("g5_walkon_make_down.png"):
		return false
	_show_reaction("SHORT", 0.55, false)
	if not await _capture("g5_walkon_miss_slump.png"):
		return false
	board.run.kicker_id = Kickers.BIG_BRUCE
	_show_reaction("GOOD", 0.25, false)
	if board._kicker_art_path().find("big-bruce") < 0:
		print("Bruce used ", board._kicker_art_path())
		return false
	if not await _capture("g5_bruce_make.png"):
		return false
	board.run.kicker_id = Kickers.COLE
	_show_reaction("GOOD", 0.05, false)
	if board._kicker_art_path().find("cole/") < 0:
		print("Cole used ", board._kicker_art_path())
		return false
	if not await _capture("g5_cole_hands.png"):
		return false
	board.run.kicker_id = Kickers.WALK_ON
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	_show_reaction("GOOD", 0.25, false)
	if not await _capture("g5_200_or_1000.png"):
		return false
	var attempts: int = board.run.attempts
	var kick_number: int = board.run.kick_number
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	if board.preview_step() != 0 or board.run.attempts != attempts or board.run.kick_number != kick_number:
		print("J did not restore the kick")
		return false
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.result_text = "GOOD"
	board.logic.shanked = false
	board.logic.perfect = false
	board.logic.power = 80.0
	board.logic.offset_yards = 1.5
	board.logic.accuracy_error = 6.0
	board.logic.bank_shot = false
	board.logic.insured = false
	board.run.practicing = false
	board.run.kick_resolved = false
	board.run.awaiting_offer = false
	board.result_age = 0.9
	board.settle_kick()
	if not board.run.awaiting_offer:
		print("offer did not open after the stamp hold")
		return false
	if not await _capture("g5_offer_after.png"):
		return false
	board.run.awaiting_offer = false
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.attempts = 3
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.result_text = "WIDE LEFT"
	board.logic.shanked = false
	board.result_age = 0.9
	board.settle_kick()
	board._place_world()
	if board._pose != "idle":
		print("retry did not return to idle, pose ", board._pose)
		return false
	if not await _capture("g5_retry_idle.png"):
		return false
	board.run.practicing = true
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.result_text = "GOOD"
	board.result_age = 0.4
	board._swinging = true
	board._swing_time = 0.4
	board._early_swing = false
	board._step_kick_pose(0.0)
	if board._pose.begins_with("react_"):
		print("practice played a reaction")
		return false
	if not await _capture("g5_practice_swing.png"):
		return false
	return true


func _lock_roster(vex_open: bool) -> void:
	for id in Kickers.UNLOCKABLE:
		board.get_node("/root/SaveData").unlocks[id] = id == Kickers.VEX and vex_open


func _capture_slot(file_name: String, slot: int) -> bool:
	board.refresh_view()
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var image: Image = board.get_viewport().get_texture().get_image()
	var rect: Rect2 = board._hud.kicker_rects[slot]
	var box := Rect2i(int(rect.position.x) - 12, int(rect.position.y) - 12, int(rect.size.x) + 28, int(rect.size.y) + 28)
	box = box.intersection(Rect2i(0, 0, image.get_width(), image.get_height()))
	var crop: Image = image.get_region(box)
	var path := shot_dir.path_join(file_name)
	var err: Error = crop.save_png(path)
	if err != OK:
		print("FAILED to save ", path, " error ", err)
		return false
	print("Saved ", path, " ", crop.get_width(), "x", crop.get_height())
	return true


func _capture_f2() -> bool:
	_lock_roster(false)
	board.open_select()
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.refresh_view()
	if not await _capture("f2_select_fresh.png"):
		return false
	if not await _capture_slot("f2_walkon_card.png", 1):
		return false
	if not await _capture_slot("f2_phil_locked.png", 2):
		return false
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.refresh_view()
	if not await _capture("f2_highlight.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	if board.selecting or board.run.kicker_id != Kickers.WALK_ON:
		print("Walk-On did not start")
		return false
	if not await _capture("f2_walkon_kick.png"):
		return false
	_lock_roster(true)
	board.open_select()
	board.highlight = Kickers.slot_for(Kickers.VEX)
	board.refresh_view()
	if not await _capture_slot("f2_vex_card.png", 4):
		return false
	_lock_roster(false)
	return true


func _go_to_spot(yards: float) -> void:
	var guard := 0
	while absf(board.run.spot_yards - yards) > 0.05 and guard < 6:
		board.cycle_spot()
		guard += 1


func _capture_c3b() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	_go_to_spot(0.0)
	board.refresh_view()
	if not await _capture("c3b_35_center.png"):
		return false
	board.cycle_debug_distance()
	_go_to_spot(-3.0)
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.refresh_view()
	if not await _capture("c3b_75_left_hash.png"):
		return false
	_go_to_spot(6.0)
	board.refresh_view()
	if not await _capture("c3b_75_right_wide.png"):
		return false
	_go_to_spot(0.0)
	board.cycle_debug_distance()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.refresh_view()
	if not await _capture("c3b_200.png"):
		return false
	_go_to_spot(-3.0)
	board.refresh_view()
	if not await _capture("c3b_200_left_hash.png"):
		return false
	_go_to_spot(6.0)
	board.refresh_view()
	if not await _capture("c3b_200_wide.png"):
		return false
	_go_to_spot(0.0)
	board.force_weather(RunLogic.SQUEEZE)
	if not await _capture("c3b_squeeze.png"):
		return false
	board.force_weather(RunLogic.CLEAR)
	board.cycle_debug_distance()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.refresh_view()
	if not await _capture("c3b_500.png"):
		return false
	board.cycle_debug_distance()
	board.refresh_view()
	if not await _capture("c3b_1000.png"):
		return false
	var attempts: int = board.run.attempts
	var kick_number: int = board.run.kick_number
	board.cycle_debug_distance()
	_go_to_spot(0.0)
	board.refresh_view()
	if not await _capture("c3b_back_real.png"):
		return false
	print("C3B back kick ", board.run.kick_number, " attempts ", board.run.attempts, " preview ", board.preview_step(), " yards ", board.logic.kick_distance)
	if board.run.attempts != attempts or board.run.kick_number != kick_number or board.preview_step() != 0 or not is_equal_approx(board.logic.kick_distance, 35.0):
		print("distance preview did not restore the kick")
		return false
	var ball_x: float = board._ball_position().x
	var tee_x: float = board._tee_position().x
	if absf(ball_x - tee_x) > 0.05:
		print("ball left the tee on the way back, ball ", ball_x, " tee ", tee_x)
		return false
	return true


func _capture_cone5() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.logic.start_lateral_yards = 0.0
	board.run.spot_yards = 0.0
	board.refresh_view()
	if not await _capture("cone5_35_center.png"):
		return false
	board.logic.aim_degrees = -8.0
	board.logic.aim_base = -8.0
	board.refresh_view()
	if not await _capture("cone5_aim_left.png"):
		return false
	board.logic.aim_degrees = 8.0
	board.logic.aim_base = 8.0
	board.refresh_view()
	if not await _capture("cone5_aim_right.png"):
		return false
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.logic.start_lateral_yards = 3.0
	board.run.spot_yards = 3.0
	board.refresh_view()
	if not await _capture("cone5_hash.png"):
		return false
	board.logic.start_lateral_yards = 0.0
	board.run.spot_yards = 0.0
	board.force_weather(RunLogic.SQUEEZE)
	if not await _capture("cone5_squeeze.png"):
		return false
	board.force_weather(RunLogic.CLEAR)
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.refresh_view()
	if not await _capture("cone5_200.png"):
		return false
	board.cycle_debug_distance()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.refresh_view()
	if not await _capture("cone5_500.png"):
		return false
	board.cycle_debug_distance()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.refresh_view()
	if not await _capture("cone5_1000.png"):
		return false
	var attempts: int = board.run.attempts
	var kick_number: int = board.run.kick_number
	board.cycle_debug_distance()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.refresh_view()
	if not await _capture("cone5_back_real.png"):
		return false
	print("CONE5 back kick ", board.run.kick_number, " attempts ", board.run.attempts, " preview ", board.preview_step(), " length ", board.aim_corridor["length"])
	if board.run.attempts != attempts or board.run.kick_number != kick_number or board.preview_step() != 0:
		print("distance preview did not restore the kick")
		return false
	board.set_wind(14.0, 90.0)
	board.run.give(Loadout.WIND_VISOR, 6)
	board._sync_debug_loadout()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.refresh_view()
	if not await _capture("cone5_visor.png"):
		return false
	board.run.helmet_id = ""
	board.run.helmet_rank = 0
	board.set_wind(0.0, 0.0)
	board._sync_debug_loadout()
	board.load_current_kick()
	board.logic.press_space()
	board.refresh_view()
	if board.trail_count() != 0:
		print("trail showed during the meter")
		return false
	return await _capture("cone5_meter.png")


func _capture_cone() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.logic.start_lateral_yards = 0.0
	board.run.spot_yards = 0.0
	board.refresh_view()
	if not await _capture("cone_35_center.png"):
		return false
	board.logic.aim_degrees = -8.0
	board.logic.aim_base = -8.0
	board.refresh_view()
	if not await _capture("cone_aim_left.png"):
		return false
	board.logic.aim_degrees = 8.0
	board.logic.aim_base = 8.0
	board.refresh_view()
	if not await _capture("cone_aim_right.png"):
		return false
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.logic.start_lateral_yards = 3.0
	board.run.spot_yards = 3.0
	board.refresh_view()
	if not await _capture("cone_hash_aim0.png"):
		return false
	var cover := rad_to_deg(atan2(-3.0, board.logic.kick_distance))
	board.logic.aim_degrees = cover
	board.logic.aim_base = cover
	board.refresh_view()
	if not await _capture("cone_hash_on_posts.png"):
		return false
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.logic.start_lateral_yards = 0.0
	board.run.spot_yards = 0.0
	board.force_weather(RunLogic.SQUEEZE)
	if not await _capture("cone_squeeze.png"):
		return false
	board.force_weather(RunLogic.CLEAR)
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.refresh_view()
	if not await _capture("cone_200.png"):
		return false
	board.cycle_debug_distance()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.refresh_view()
	if not await _capture("cone_500.png"):
		return false
	board.cycle_debug_distance()
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board.refresh_view()
	if not await _capture("cone_1000.png"):
		return false
	var attempts: int = board.run.attempts
	var kick_number: int = board.run.kick_number
	board.cycle_debug_distance()
	board.run.give(Loadout.WIND_VISOR, 6)
	board.run.wind_speed = 12
	board.run.wind_direction = 90.0
	board.logic.wind_speed = 12
	board.logic.wind_direction = 90.0
	board.logic.aim_degrees = 0.0
	board.logic.aim_base = 0.0
	board._sync_debug_loadout()
	if not await _capture("cone_visor.png"):
		return false
	board.run.helmet_id = ""
	board.run.helmet_rank = 0
	board.run.wind_speed = 0
	board.run.wind_direction = 0.0
	board._sync_debug_loadout()
	print("CONE back kick ", board.run.kick_number, " attempts ", board.run.attempts, " preview ", board.preview_step())
	if board.run.attempts != attempts or board.run.kick_number != kick_number or board.preview_step() != 0:
		print("distance preview did not restore the kick")
		return false
	return await _capture("cone_back_real.png")


func _capture_icons() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "endless"
	board.confirm_kicker()
	board.run.run_mode = "endless"
	board.load_current_kick()
	var attempts: int = board.run.attempts
	var kick_number: int = board.run.kick_number
	var styles := ["true_lid", "shelter_lid", "guide_gloves", "patient_gloves", "hush_gloves"]
	for style_name in styles:
		board.run.cycle_style_fixture()
		board._sync_debug_loadout()
		print("ICON ", style_name, " helmet ", Loadout.sprite_path(board.run.helmet_id), " gloves ", Loadout.sprite_path(board.run.gloves_id))
		if not await _capture("icon_hud_%s.png" % style_name):
			return false
	board.run.force_offer([{"id": Loadout.DRIVE_LID, "rank": 2, "kind": Loadout.EQUIPMENT, "slot": Loadout.HELMET}])
	board.run.roll_offer()
	print("ICON CARD ", Loadout.sprite_path(Loadout.DRIVE_LID), " text ", Loadout.effect_line(Loadout.DRIVE_LID, 2))
	if not await _capture("icon_card_drive_lid.png"):
		return false
	board.run.awaiting_offer = false
	board.run.cycle_style_fixture()
	board._sync_debug_loadout()
	board.run.cycle_range_fixture()
	board.run.cycle_range_fixture()
	board.run.cycle_range_fixture()
	board._sync_debug_loadout()
	print("ICON DRIVE ", Loadout.sprite_path(board.run.helmet_id), " cleats ", Loadout.sprite_path(board.run.cleats_id))
	if not await _capture("icon_hud_drive_lid.png"):
		return false
	board.run.helmet_id = Loadout.WIND_VISOR
	board.run.helmet_rank = 1
	board._sync_debug_loadout()
	if not await _capture("icon_hud_wind_visor.png"):
		return false
	board.run.cycle_range_fixture()
	board._sync_debug_loadout()
	print("ICON BACK attempts ", board.run.attempts, " kick ", board.run.kick_number, " helmet ", board.run.helmet_id)
	if board.run.attempts != attempts or board.run.kick_number != kick_number:
		print("debug grants changed the kick")
		return false
	return await _capture("icon_back_real.png")


func _capture_pause() -> bool:
	var records = get_tree().root.get_node("SaveData")
	var kept_path := str(records.file_path)
	records.file_path = "user://fg_pause_shot.cfg"
	board.showing_records = false
	board.selecting = false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.kick_number = 2
	board.load_current_kick()
	board._open_pause()
	if not await _capture("pause_panel.png"):
		return false
	board._save_and_quit()
	board.front.gate = "choose"
	board.front.gate_index = 0
	board.front.run_mode = "standard"
	if not await _capture("pause_continue_standard.png"):
		return false
	board.front.gate = "confirm"
	board.front.gate_index = 0
	if not await _capture("pause_confirm_standard.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.front.run_mode = "endless"
	board.front.gate = ""
	board.confirm_kicker()
	board.run.kick_number = 8
	board.load_current_kick()
	board._save_and_quit()
	board.front.screen = FrontEnd.Screen.MAIN
	board.front.run_mode = "endless"
	board.front.gate = "choose"
	board.front.gate_index = 0
	if not await _capture("pause_continue_endless.png"):
		return false
	board.front.gate = "confirm"
	if not await _capture("pause_confirm_endless.png"):
		return false
	records.clear_run_slot("standard")
	board.front.gate = ""
	board.front.run_mode = "standard"
	board.selecting = false
	board._apply_menu_choice("select")
	if not await _capture("pause_standard_fresh.png"):
		return false
	records.file_path = kept_path
	records.load_file()
	return true


func _capture_shell() -> bool:
	board.showing_records = false
	board.selecting = false
	var saved_wins := SaveData.wins
	var saved_trophy := SaveData.has_trophy("season_complete")
	SaveData.wins = 0
	SaveData.trophies["season_complete"] = false
	board.front.screen = FrontEnd.Screen.MAIN
	board.front.lock_message = ""
	board.front.menu_index = 1
	if not await _capture("shell_endless_locked.png"):
		return false
	board.front.menu_index = 0
	if not await _capture("shell_standard.png"):
		return false
	board.front.menu_index = 2
	if not await _capture("shell_trophy.png"):
		return false
	board.front.menu_index = 3
	if not await _capture("shell_options.png"):
		return false
	SaveData.wins = 1
	board.front.menu_index = 1
	board.front.lock_message = ""
	print("SHELL unlocked ", board.front.endless_unlocked(), " painting ", MenuLayout.find_texture_path(["endless_unlocked.png", "main_menu_unlocked.png"]))
	if not await _capture("shell_endless_unlocked.png"):
		return false
	var started: String = board.front.confirm_menu()
	print("SHELL confirm ", started, " mode ", board.front.run_mode)
	if started != "select" or board.front.run_mode != "endless":
		print("unlocked Endless did not start")
		return false
	board.front.screen = FrontEnd.Screen.RECORDS
	board.showing_records = true
	if not await _capture("shell_trophy_room.png"):
		return false
	SaveData.wins = saved_wins
	SaveData.trophies["season_complete"] = saved_trophy
	return true


func _capture_menus() -> bool:
	board.showing_records = false
	board.selecting = false
	board.front.screen = FrontEnd.Screen.TITLE
	board.front.menu_index = 0
	board.front.lock_message = ""
	board.front.notice = ""
	board.front.rebinding = ""
	if not await _capture("title_press_start.png"):
		return false
	board.front.confirm_title()
	board.front.menu_index = 0
	if not await _capture("menu_standard_highlight.png"):
		return false
	var saved_wins := SaveData.wins
	var saved_trophy := SaveData.has_trophy("season_complete")
	SaveData.wins = 0
	SaveData.trophies["season_complete"] = false
	board.front.menu_index = 1
	board.front.confirm_menu()
	print("MENU endless locked ", board.front.lock_message, " screen ", board.front.screen)
	if not await _capture("menu_endless_locked.png"):
		return false
	board.front.lock_message = ""
	board.front.menu_index = 2
	if not await _capture("menu_trophy_highlight.png"):
		return false
	board.front.menu_index = 3
	if not await _capture("menu_options_highlight.png"):
		return false
	board.front.menu_index = 0
	board.front.confirm_menu()
	board.selecting = true
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	if not await _capture("select_from_standard.png"):
		return false
	board.selecting = false
	board.front.open_records(FrontEnd.Screen.MAIN)
	if not await _capture("trophy_room.png"):
		return false
	board.front.back_records()
	board.front.screen = FrontEnd.Screen.OPTIONS
	board.front.focus = 3
	board.front.notice = ""
	board.front.rebinding = ""
	Settings.reset_controls()
	Settings.set_volume("music", 100, false)
	Settings.set_volume("crowd", 100, false)
	Settings.set_volume("sfx", 100, false)
	if not await _capture("options_default.png"):
		return false
	Settings.set_volume("music", 40)
	board.front.focus = 0
	if not await _capture("options_music_40.png"):
		return false
	Settings.try_rebind("aim_left", KEY_A)
	board.front.focus = 4
	if not await _capture("options_rebind_aim.png"):
		return false
	board.front.focus = 3
	board.front.notice = FrontEnd.USED_TEXT
	board.front.notice_left = 2.0
	if not await _capture("options_already_used.png"):
		return false
	Settings.reset_controls()
	board.front.notice = ""
	board.front.focus = 4
	if not await _capture("options_reset.png"):
		return false
	SaveData.wins = 1
	board.front.screen = FrontEnd.Screen.MAIN
	board.front.menu_index = 1
	board.front.lock_message = ""
	board.selecting = false
	print("MENU endless unlocked ", board.front.endless_unlocked())
	if not await _capture("menu_endless_unlocked.png"):
		return false
	SaveData.wins = saved_wins
	SaveData.trophies["season_complete"] = saved_trophy
	board.front.screen = FrontEnd.Screen.PLAY
	board.selecting = false
	board.showing_records = false
	board.run.phase = RunLogic.Phase.GAME_OVER
	board.run.score = 42
	board.run.kicks_made = 3
	if not await _capture("game_over_main_menu.png"):
		return false
	return true


func _capture_modes() -> bool:
	board.showing_records = false
	board.front.screen = FrontEnd.Screen.PLAY
	board.selecting = false
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.front.run_mode = "endless"
	board.confirm_kicker()
	board.run.run_mode = "endless"
	board.run.set_wind(0.0, 0.0)
	board.run.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	print("ENDLESS kick 1 ", board.run.distance_yards(), " boss ", board.run.is_boss())
	if not await _capture("endless_kick1_20.png"):
		return false
	board.run.kick_number = 2
	board.load_current_kick()
	print("ENDLESS kick 2 ", board.run.distance_yards())
	if not await _capture("endless_kick2_25.png"):
		return false
	board.run.kick_number = 5
	board.run.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	print("ENDLESS kick 5 boss ", board.run.is_boss(), " dist ", board.run.distance_yards())
	if not await _capture("endless_kick5_not_boss.png"):
		return false
	board.run.kick_number = 10
	board.run.weather_forced = false
	board.run.endless_bosses = {}
	board.run._weather_rng.seed = 4
	board.run._roll_weather()
	board.load_current_kick()
	print("ENDLESS kick 10 ", board.run.weather, " dist ", board.run.distance_yards())
	if not await _capture("endless_kick10_boss.png"):
		return false
	board.run.kick_number = 15
	board.run.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	print("ENDLESS kick 15 boss ", board.run.is_boss())
	if not await _capture("endless_kick15_not_boss.png"):
		return false
	board.run.kick_number = 20
	board.run.weather_forced = false
	board.run._weather_rng.seed = 9
	board.run._roll_weather()
	board.load_current_kick()
	print("ENDLESS kick 20 ", board.run.weather, " phase ", board.run.phase)
	if not await _capture("endless_kick20_boss.png"):
		return false
	board.run.kick_number = 5
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.last_result_made = true
	board.run.kick_resolved = true
	board.run.endless_bosses = {}
	board.run._weather_rng.seed = 4
	board.run.open_shop()
	print("ENDLESS shop preview ", board.run.next_boss_line())
	if not await _capture("endless_shop5_preview.png"):
		return false
	board.run.leave_shop()
	board.run.force_weather(RunLogic.CLEAR)
	board.run.set_wind(0.0, 0.0)
	board.run.give(Loadout.CANNON, 7)
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.awaiting_shop = false
	board.load_current_kick()
	print("ENDLESS cannon rank ", board.run.cleats_rank)
	if not await _capture("endless_rank_vii.png"):
		return false
	board.run.give(Loadout.HOT_STREAK, 4)
	board.load_current_kick()
	print("ENDLESS hot streak ", board.run._perk_rank(Loadout.HOT_STREAK))
	if not await _capture("endless_perk_iv.png"):
		return false
	board.front.run_mode = "standard"
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.kick_resolved = true
	board.run.last_result_made = true
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.roll_offer()
	var high := false
	for card in board.run.offer:
		var rank := int(card.get("rank", 1))
		var id := str(card.get("id", ""))
		if Loadout.kind_of(id) == Loadout.PERK and rank > 3:
			high = true
		if Loadout.kind_of(id) == Loadout.EQUIPMENT and rank > 6:
			high = true
	print("STANDARD offer high ranks ", high, " cards ", board.run.offer.size())
	if high:
		return false
	if not await _capture("standard_no_high_ranks.png"):
		return false
	board.run.skip_offer()
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.confirm_kicker()
	board.run.kick_number = 11
	board.run.run_mode = "endless"
	board.run.set_wind(0.0, 0.0)
	board.run.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	_swing_meter(100.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	board.run.resolve_kick(board.logic.result_text, board.logic.offset_yards, board.logic.perfect)
	print("ENDLESS 70yd ", board.logic.result_text, " range ", board.logic.max_range, " dist ", board.run.distance_yards())
	if board.logic.result_text != "SHORT":
		return false
	if not await _capture("endless_bruce_70_short.png"):
		return false
	board.run.kick_number = 37
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.run_mode = "endless"
	board.run.give(Loadout.CANNON, 12)
	board.run.give(Loadout.HIGH_AIR, 12)
	board.run.give(Loadout.GLASS_LEG, 6)
	board.run.give(Loadout.STONE)
	board.run.give(Loadout.SHAKY)
	board.run.set_wind(0.0, 0.0)
	board.run.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	_swing_meter(100.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("ENDLESS 200 ", board.logic.result_text, " range ", board.logic.max_range)
	if board.logic.result_text != "GOOD":
		return false
	board.run.resolve_kick(board.logic.result_text, board.logic.offset_yards, board.logic.perfect)
	if not await _capture("endless_200_good.png"):
		return false
	SaveData.trophies["season_complete"] = false
	board.run.kick_number = 20
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.run_mode = "endless"
	board.run.attempts = 3
	board.run.resolve_kick("GOOD", 0.0, true)
	print("ENDLESS kick 20 phase ", board.run.phase, " season ", SaveData.has_trophy("season_complete"))
	board.showing_records = true
	board.front.screen = FrontEnd.Screen.RECORDS
	if not await _capture("endless_no_season_complete.png"):
		return false
	board.showing_records = false
	board.front.screen = FrontEnd.Screen.PLAY
	board.run.kick_number = 197
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.run_mode = "endless"
	board.run.resolve_kick("GOOD", 0.0, false)
	print("ENDLESS far phase ", board.run.phase, " dist ", board.run.distance_yards())
	if not await _capture("endless_thats_far_enough.png"):
		return false
	board.front.screen = FrontEnd.Screen.SELECT
	board.selecting = true
	board.showing_records = false
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	if not await _capture("bruce_select_kit.png"):
		return false
	board.confirm_kicker()
	board.run.kick_number = 5
	board.run.set_wind(0.0, 0.0)
	board.run.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	_swing_meter(20.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("BRUCE floor 48 ", board.logic.power, " range ", board.logic.max_range, " ", board.logic.result_text)
	if not await _capture("bruce_floor_low_p.png"):
		return false
	board.load_current_kick()
	board.run.kick_number = 16
	board.run.set_wind(0.0, 0.0)
	board.run.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	_swing_meter(20.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("BRUCE floor 60 ", board.run.distance_yards(), " ", board.logic.result_text, " range ", board.logic.max_range)
	if not await _capture("bruce_floor_60_short.png"):
		return false
	board.run.kick_number = 1
	board.load_current_kick()
	_swing_meter(90.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("BRUCE p90 ", board.logic.power, " range ", board.logic.max_range)
	if not await _capture("bruce_p90.png"):
		return false
	board.run.kick_number = 17
	board.run.set_wind(0.0, 0.0)
	board.run.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	_swing_meter(100.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("BRUCE p100 ", board.logic.max_range, " dist ", board.run.distance_yards(), " ", board.logic.result_text)
	if not await _capture("bruce_p100_65.png"):
		return false
	board.run.set_wind(10.0, 90.0)
	board.load_current_kick()
	_swing_meter(80.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration * 0.7)
	print("BRUCE wind drift ", board.logic.drift_yards)
	if not await _capture("bruce_farm_ball_wind.png"):
		return false
	board.run.kick_number = 1
	board.run.set_wind(0.0, 0.0)
	board.run.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	board.logic.aim_degrees = rad_to_deg(atan(3.08 / 35.0))
	_swing_meter(94.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("BRUCE doink ", board.logic.result_text, " range ", board.logic.max_range, " offset ", board.logic.offset_yards)
	if board.logic.result_text != "DOINK":
		return false
	if not await _capture("bruce_doink_no_bank.png"):
		return false
	board.front.screen = FrontEnd.Screen.SELECT
	board.selecting = true
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	if not await _capture("walkon_unchanged.png"):
		return false
	return true


func _capture_imported_art() -> bool:
	board.showing_records = false
	board.selecting = false
	board.front.screen = FrontEnd.Screen.PLAY
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.awaiting_shop = false
	board.run.awaiting_offer = false
	board.run.awaiting_mulligan = false
	board.run.curse_prompt = false
	board.run.cash_popup = ""
	board.run.vitamin_note = ""
	board.run.shop_note = ""
	var rows: Array = [
		[Loadout.CANNON, Loadout.WIND_VISOR, Loadout.IRON_GRIP, "art_hud_cannon_visor_grip.png"],
		[Loadout.PINPOINT, Loadout.ICE_CAGE, Loadout.REPLAY_GLOVES, "art_hud_pinpoint_cage_replay.png"],
		[Loadout.ANCHOR, Loadout.SCOUT_LID, Loadout.HIGH_AIR, "art_hud_anchor_scout_high_air.png"],
		[Loadout.STICKER, Loadout.DOINK_CAP, Loadout.WEATHER_WRAPS, "art_hud_sticker_doink_wraps.png"],
	]
	for row in rows:
		board.run.cleats_id = str(row[0])
		board.run.cleats_rank = 1
		board.run.helmet_id = str(row[1])
		board.run.helmet_rank = 1
		board.run.gloves_id = str(row[2])
		board.run.gloves_rank = 1
		board.run.perks = [{"id": Loadout.HERO_BALL, "rank": 1}]
		board.run.curse_ids = [Loadout.SHANKY]
		board.run.belt = ["", ""]
		board.force_weather(RunLogic.CLEAR)
		board.load_current_kick()
		board.logic.phase = KickLogic.Phase.AIMING
		board.pose_for_shot("idle")
		if not await _capture(str(row[3])):
			return false
	board.run.perks = []
	board.run.curse_ids = []
	board.run.cleats_id = ""
	board.run.helmet_id = ""
	board.run.gloves_id = ""
	board.run.force_offer([
		{"id": Loadout.CANNON, "rank": 1},
		{"id": Loadout.WIND_VISOR, "rank": 1},
		{"id": Loadout.REPLAY_GLOVES, "rank": 1},
	])
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.roll_offer()
	if board.run.offer.size() != 3:
		print("offer art cards missing ", board.run.offer)
		return false
	if not await _capture("art_offer_new_sprites.png"):
		return false
	board.run.skip_offer()
	board.run.kick_number = 5
	board.run.last_result_made = true
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.cash = 40
	board.run.attempts = 2
	board.run.open_shop()
	board.run.shop_stock = [Vitamins.PICKLE, Vitamins.OMEGA, Vitamins.MAGNESIUM]
	board.run.belt = [Vitamins.VITAMIN_D, Vitamins.LUTEIN]
	board.run.shop_b12_bought = false
	if not await _capture("art_shop_bottles.png"):
		return false
	board.run.leave_shop()
	board.run.kick_number = 6
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.awaiting_offer = false
	board.run.awaiting_shop = false
	board.run.cleats_id = Loadout.STICKER
	board.run.cleats_rank = 2
	board.run.helmet_id = Loadout.SCOUT_LID
	board.run.helmet_rank = 1
	board.run.gloves_id = Loadout.WEATHER_WRAPS
	board.run.gloves_rank = 1
	board.run.perks = [{"id": Loadout.TWO_MINUTE, "rank": 1}]
	board.run.curse_ids = [Loadout.HEAVY]
	board.run.belt = [Vitamins.B12, Vitamins.PROTEIN]
	board.run.cash = 12
	board.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.pose_for_shot("idle")
	if not await _capture("art_belt_filled.png"):
		return false
	return true


func _capture_clean_meter() -> bool:
	board.showing_records = false
	board.selecting = false
	board.front.screen = FrontEnd.Screen.PLAY
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.awaiting_shop = false
	board.run.awaiting_offer = false
	board.run.awaiting_mulligan = false
	board.run.curse_prompt = false
	board.front.run_mode = "standard"
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.confirm_kicker()
	board.run.set_wind(0.0, 0.0)
	board.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.needle_angle = MeterGauge.MAX_ANGLE
	board._pose = "idle"
	var bruce := KickLogic.new()
	Kickers.apply_to(bruce.stats, Kickers.BIG_BRUCE)
	bruce.press_space()
	bruce.advance(bruce.windup_left)
	var bruce_time := 0.0
	while bruce.phase == KickLogic.Phase.POWER and bruce_time < 3.0:
		bruce.advance(0.0002)
		bruce_time += 0.0002
	var walk := KickLogic.new()
	Kickers.apply_to(walk.stats, Kickers.WALK_ON)
	walk.press_space()
	walk.advance(walk.windup_left)
	var walk_time := 0.0
	while walk.phase == KickLogic.Phase.POWER and walk_time < 3.0:
		walk.advance(0.0002)
		walk_time += 0.0002
	print("CLEAN METER POWER to MAX Bruce ", bruce_time, " Walk-On ", walk_time)
	if not await _capture("meter_clean_idle.png"):
		return false
	if not await _capture_gauge_crop("meter_clean_idle_close.png"):
		return false
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(board.logic.seconds_to_power(55.0))
	board._pose = "run"
	if not await _capture("meter_clean_power_mid.png"):
		return false
	board.logic.press_space()
	board.logic.advance(board.logic.seconds_until_error(4.0))
	board._pose = "run"
	if not await _capture("meter_clean_accuracy.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.needle_angle = MeterGauge.MAX_ANGLE
	board._pose = "idle"
	if not await _capture("meter_clean_walkon_idle.png"):
		return false
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(0.35)
	board._pose = "run"
	if not await _capture("meter_clean_walkon_sweep.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.confirm_kicker()
	board.run.belt = [Vitamins.MAGNESIUM, ""]
	if not board.run.use_belt(0):
		print("clean meter magnesium was not used")
		return false
	board.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(0.5)
	print("CLEAN METER magnesium P ", board.logic.power_true, " speed ", board.logic.stats.power_speed)
	board._pose = "run"
	if not await _capture("meter_clean_magnesium.png"):
		return false
	return true


func _capture_roster() -> bool:
	SaveData.reset_save()
	board.showing_records = false
	board.selecting = true
	board.front.screen = FrontEnd.Screen.SELECT
	board.highlight = Kickers.slot_for(Kickers.PHIL)
	if not await _capture("select_locked.png"):
		return false
	SaveData.try_unlock(Kickers.PHIL)
	SaveData.try_unlock(Kickers.GARY)
	SaveData.try_unlock(Kickers.VEX)
	board.highlight = Kickers.slot_for(Kickers.VEX)
	if not await _capture("select_unlocked.png"):
		return false
	board.showing_records = true
	board.front.screen = FrontEnd.Screen.RECORDS
	if not await _capture("records_five_kickers.png"):
		return false
	board.showing_records = false
	var roster: Array = [
		[0, "bruce"],
		[1, "walkon"],
		[2, "phil"],
		[3, "gary"],
		[4, "vex"],
	]
	for entry in roster:
		board.highlight = int(entry[0])
		board.confirm_kicker()
		board.force_weather(RunLogic.CLEAR)
		board.run.set_wind(0.0, 0.0)
		board.load_current_kick()
		board.logic.phase = KickLogic.Phase.AIMING
		board.logic.needle_angle = MeterGauge.MAX_ANGLE
		board._pose = "idle"
		if not await _capture("field_%s_idle.png" % str(entry[1])):
			return false
		board._pose = "run"
		board._run_time = 0.2
		if not await _capture("field_%s_run.png" % str(entry[1])):
			return false
		board._pose = "plant"
		if not await _capture("field_%s_plant.png" % str(entry[1])):
			return false
		board._pose = "follow"
		if not await _capture("field_%s_follow.png" % str(entry[1])):
			return false
		board.logic.phase = KickLogic.Phase.ACCURACY
		board.logic.power = 50.0
		board.logic.fill_power = 50.0
		board.logic.needle = 0.0
		board.logic.needle_angle = MeterGauge.angle_from_error(0.0)
		board._pose = "idle"
		if not await _capture("meter_band_%s.png" % str(entry[1])):
			return false
		if not await _capture_gauge_crop("meter_band_%s_close.png" % str(entry[1])):
			return false
	board.highlight = Kickers.slot_for(Kickers.PHIL)
	board.confirm_kicker()
	board.run.cash = 12
	board.run.kick_number = 5
	board.run.last_result_made = true
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.open_shop()
	board.run.shop_stock = [Vitamins.PROTEIN, Vitamins.OMEGA, Vitamins.MAGNESIUM]
	board.run.shop_b12_bought = false
	board.run.attempts = 2
	if not await _capture("phil_shop_free.png"):
		return false
	board.run.leave_shop()
	board.highlight = Kickers.slot_for(Kickers.GARY)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.run.set_wind(0.0, 0.0)
	board.load_current_kick()
	_swing_meter(50.0, 4.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("GARY result ", board.logic.result_text, " perfect ", board.logic.perfect, " e ", board.logic.accuracy_error)
	if not await _capture("gary_good_as_gold.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.VEX)
	board.confirm_kicker()
	board.run.kick_number = 1
	board.force_weather(RunLogic.CLEAR)
	board.run.set_wind(0.0, 0.0)
	board.load_current_kick()
	_swing_meter(90.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration * 0.55)
	print("VEX curve drift ", board.logic.drift_yards, " range ", board.logic.max_range)
	if not await _capture("vex_curve_left.png"):
		return false
	board.load_current_kick()
	_swing_meter(88.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("VEX 88 range ", board.logic.max_range, " ", board.logic.result_text)
	if not await _capture("vex_clear_88.png"):
		return false
	board.load_current_kick()
	_swing_meter(100.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("VEX 100 range ", board.logic.max_range, " ", board.logic.result_text)
	if not await _capture("vex_clear_100.png"):
		return false
	board.load_current_kick()
	_swing_meter(80.0, 0.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("VEX 80 range ", board.logic.max_range, " ", board.logic.result_text)
	if not await _capture("vex_short_80.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.belt = [Vitamins.MAGNESIUM, ""]
	if not board.run.use_belt(0):
		print("roster magnesium was not used")
		return false
	board.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(0.35)
	board._pose = "run"
	print("ROSTER magnesium P ", board.logic.power_true, " speed ", board.logic.stats.power_speed)
	if not await _capture("meter_magnesium_0_35s.png"):
		return false
	return true


func _capture_shank_meter() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.run.set_wind(0.0, 0.0)
	board.load_current_kick()
	board.logic.set_seed(4)
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(board.logic.seconds_to_power(100.0) + 0.02)
	print("SHANK phase ", board.logic.phase, " result ", board.logic.result_text, " offset ", board.logic.offset_yards, " power ", board.logic.power, " shanked ", board.logic.shanked)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration * 0.45)
	board.run.unlock_toast = "SHANK  %s" % board.logic.result_text
	board._pose = "follow"
	if not await _capture("meter_shank_flight.png"):
		return false
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration - board.logic.flight_elapsed)
	board._pose = "follow"
	if not await _capture("meter_shank_result.png"):
		return false
	board.run.unlock_toast = ""
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.take_power_press(board.logic.seconds_to_power(100.0))
	board.logic.advance(0.12)
	print("LOCK MAX phase ", board.logic.phase, " P ", board.logic.power, " angle ", board.logic.needle_angle, " shanked ", board.logic.shanked)
	board.run.unlock_toast = "P=100 lock"
	if not await _capture("meter_lock_at_max.png"):
		return false
	board.run.unlock_toast = ""
	board.load_current_kick()
	board.run.stats.practice_per_quarter = 1
	board.run.practice_left = 1
	if not board.run.start_practice():
		print("practice swing did not start")
		return false
	board.logic.set_seed(7)
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(board.logic.seconds_to_power(100.0) + 0.02)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("PRACTICE SHANK ", board.logic.result_text, " phase ", board.logic.phase, " practicing ", board.run.practicing)
	board.run.unlock_toast = "Practice swing  %s" % board.logic.result_text
	if not await _capture("meter_practice_shank.png"):
		return false
	board.run.unlock_toast = ""
	board.run.end_practice()
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 50.0
	board.logic.fill_power = 50.0
	board.logic.needle = 0.0
	board.logic.needle_angle = 45.0
	board._pose = "idle"
	board.run.unlock_toast = "POWER to MAX  0.700s"
	if not await _capture("meter_well_field.png"):
		return false
	if not await _capture_gauge_crop("meter_well_close.png"):
		return false
	board.run.unlock_toast = ""
	board.run.give(Loadout.PINPOINT, 1)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 50.0
	board.logic.fill_power = 50.0
	board.logic.needle_angle = 45.0
	board.logic.needle = 0.0
	print("PINPOINT bands ", board.logic.stats.perfect_band, board.logic.stats.good_band)
	if not await _capture_gauge_crop("meter_pinpoint_walkon_close.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.give(Loadout.TIGHT)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 50.0
	board.logic.fill_power = 50.0
	board.logic.needle_angle = 45.0
	board.logic.needle = 0.0
	print("TIGHT bands ", board.logic.stats.perfect_band, board.logic.stats.good_band)
	if not await _capture_gauge_crop("meter_tight_walkon_close.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	board.logic.press_space()
	board.logic.advance(board.logic.windup_left)
	board.logic.advance(0.35)
	board.run.unlock_toast = "0.35s of 0.700s POWER to MAX"
	board._pose = "run"
	print("TIMING P ", board.logic.power_true, " expected about 50")
	if not await _capture("meter_power_timing_0_35s.png"):
		return false
	board.run.unlock_toast = ""
	return true


func _capture_m2_kickers() -> bool:
	SaveData.reset_save()
	board.showing_records = false
	board.selecting = true
	board.front.screen = FrontEnd.Screen.SELECT
	board.highlight = Kickers.slot_for(Kickers.COLE)
	if not await _capture("select_eight_locked.png"):
		return false
	SaveData.try_unlock(Kickers.COLE)
	SaveData.try_unlock(Kickers.WILLOW)
	SaveData.try_unlock(Kickers.CARLOS)
	var cards: Array = [
		[5, "cole"],
		[6, "willow"],
		[7, "carlos"],
	]
	for card in cards:
		board.highlight = int(card[0])
		if not await _capture("select_%s_unlocked.png" % str(card[1])):
			return false
	var poses: Array = ["idle", "run", "plant", "follow"]
	for card in cards:
		board.highlight = int(card[0])
		board.confirm_kicker()
		board.force_weather(RunLogic.CLEAR)
		board.run.set_wind(0.0, 0.0)
		board.load_current_kick()
		for pose in poses:
			board.pose_for_shot(str(pose))
			if not await _capture("field_%s_%s.png" % [str(card[1]), str(pose)]):
				return false
	board.highlight = Kickers.slot_for(Kickers.COLE)
	board.confirm_kicker()
	board.run.kick_number = 5
	board.run.last_result_made = true
	board.run.kick_resolved = true
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.roll_offer()
	board.run.unlock_toast = "Loadout, then no shop"
	if not await _capture("cole_kick5_loadout.png"):
		return false
	board.run.skip_offer()
	board.run.unlock_toast = "No vitamin shop"
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	if not await _capture("cole_kick5_no_shop.png"):
		return false
	board.run.unlock_toast = ""
	board.highlight = Kickers.slot_for(Kickers.WILLOW)
	board.confirm_kicker()
	board.run.kick_number = 5
	board.run.last_result_made = true
	board.run.kick_resolved = true
	board.run.phase = RunLogic.Phase.PLAYING
	if board.run.follow_offer() != "shop":
		print("Willow shop did not open")
		return false
	print("WILLOW STOCK ", board.run.shop_stock)
	if not await _capture("willow_first_shop.png"):
		return false
	board.run.leave_shop()
	board.highlight = Kickers.slot_for(Kickers.CARLOS)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.run.set_wind(0.0, 0.0)
	board.load_current_kick()
	_swing_meter(100.0, 12.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration)
	print("CARLOS PERFECT ", board.logic.perfect, " e ", board.logic.accuracy_error, " ", board.logic.result_text)
	if not await _capture("carlos_numero_dos_perfect.png"):
		return false
	return true


func _ready_visor(slot: int, rank: int, wind: float, direction: float, endless_kick: int) -> void:
	board.highlight = slot
	board.confirm_kicker()
	board.showing_records = false
	board.selecting = false
	board.front.screen = FrontEnd.Screen.PLAY
	board.force_weather(RunLogic.CLEAR)
	board.run.run_mode = "standard"
	if endless_kick > 0:
		board.run.run_mode = "endless"
		board.run.kick_number = endless_kick
	if rank > 6:
		board.run.run_mode = "endless"
	board.run.give(Loadout.WIND_VISOR, rank)
	board.set_wind(wind, direction)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.aim_base = 0.0
	board.logic.aim_degrees = 0.0
	board._pose = "idle"
	print("VISOR ", Kickers.id_for_slot(slot), " rank ", rank, " path ", board.logic.stats.path_percent, " wind ", board.logic.wind_speed, " travel ", board.logic.preview_plan()["travel"])


func _lock_preview_power(power_value: float) -> void:
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.press_space()
	if board.logic.windup_left > 0.0:
		board.logic.advance(board.logic.windup_left)
	board.logic.advance(board.logic.seconds_to_power(power_value))
	if board.logic.phase == KickLogic.Phase.POWER:
		board.logic.press_space()
	board._pose = "idle"


func _capture_drive_lid() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.showing_records = false
	board.selecting = false
	board.front.screen = FrontEnd.Screen.PLAY
	board.force_weather(RunLogic.CLEAR)
	board.run.run_mode = "standard"
	board.run.kick_number = 1
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.force_offer([{"id": Loadout.DRIVE_LID, "rank": 1, "kind": Loadout.EQUIPMENT, "slot": Loadout.HELMET}])
	board.run.roll_offer()
	print("DRIVE CARD ", board.run.offer, " sprite ", Loadout.sprite_path(Loadout.DRIVE_LID))
	if not await _capture("drive_lid_card.png"):
		return false
	board.run.skip_offer()
	board.run.give(Loadout.DRIVE_LID, 1)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.run.awaiting_offer = false
	if not await _capture("drive_lid_hud.png"):
		return false
	board.run.force_offer([{"id": Loadout.DRIVE_LID, "rank": 2, "kind": Loadout.EQUIPMENT, "slot": Loadout.HELMET}, {"id": Loadout.HOT_STREAK, "rank": 1}, {"id": Loadout.ICED, "rank": 1}])
	board.run.roll_offer()
	print("DRIVE II ", board.run.offer)
	if not await _capture("drive_lid_rank2_offer.png"):
		return false
	board.run.skip_offer()
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.confirm_kicker()
	board.run.give(Loadout.DRIVE_LID, 1)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.run.awaiting_offer = false
	var yards: float = board.run.stats.range_base + board.run.stats.range_per_power * 100.0 + board.run.stats.range_bonus
	board.save_note = "Full power %s yd" % KickLogic.format_number(yards)
	print("BRUCE DRIVE YARDS ", yards)
	if not await _capture("drive_lid_bruce_69.png"):
		return false
	board.save_note = ""
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.run_mode = "endless"
	board.run.kick_number = 6
	board.run.power_item_seen = false
	board.run.offers_without_power = 2
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.offer = [
		{"id": Loadout.WIND_VISOR, "rank": 1, "kind": Loadout.EQUIPMENT, "slot": Loadout.HELMET},
		{"id": Loadout.HOT_STREAK, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
		{"id": Loadout.ICED, "rank": 1, "kind": Loadout.CURSE, "slot": Loadout.CURSE},
	]
	board.run._consider_power_safety()
	board.run.awaiting_offer = true
	print("ENDLESS FORCE ", board.run.offer, " seen ", board.run.power_item_seen)
	if not Loadout.offer_has_power(board.run.offer):
		print("Endless safety net did not add a power item")
		return false
	if not await _capture("endless_power_safety_50.png"):
		return false
	board.run.run_mode = "standard"
	board.run.power_item_seen = false
	board.run.offer = [
		{"id": Loadout.WIND_VISOR, "rank": 1, "kind": Loadout.EQUIPMENT, "slot": Loadout.HELMET},
		{"id": Loadout.HOT_STREAK, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK},
		{"id": Loadout.ICED, "rank": 1, "kind": Loadout.CURSE, "slot": Loadout.CURSE},
	]
	board.run._consider_power_safety()
	board.run.awaiting_offer = true
	print("STANDARD NO FORCE ", board.run.offer)
	if Loadout.offer_has_power(board.run.offer):
		print("Standard offer was forced")
		return false
	if not await _capture("standard_no_power_safety.png"):
		return false
	board.run.skip_offer()
	board.run.run_mode = "endless"
	board.run.give(Loadout.DRIVE_LID, 7)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.run.awaiting_offer = false
	print("DRIVE VII ", board.run.helmet_rank, " ", board.run.stats.range_bonus)
	if not await _capture("drive_lid_endless_vii.png"):
		return false
	return true


func _capture_wind_visor() -> bool:
	SaveData.try_unlock(Kickers.VEX)
	_ready_visor(1, 1, 12.0, 90.0, 0)
	if board.logic.stats.path_percent > 0.0:
		print("Rank I drew a path percent")
		return false
	if not await _capture("visor_1_readout.png"):
		return false
	_ready_visor(1, 2, 12.0, 90.0, 0)
	if not await _capture("visor_2_path_40.png"):
		return false
	_ready_visor(1, 3, 12.0, 90.0, 0)
	if not await _capture("visor_3_path_55.png"):
		return false
	_ready_visor(1, 5, 12.0, 90.0, 0)
	if not await _capture("visor_5_path_85.png"):
		return false
	_ready_visor(1, 6, 12.0, 90.0, 0)
	if not await _capture("visor_6_full_path.png"):
		return false
	_ready_visor(1, 8, 18.0, 80.0, 21)
	if board.run.upcoming_winds().size() > 0:
		print("Endless visor listed future winds")
		return false
	if not await _capture("visor_endless_rank8_full.png"):
		return false
	_ready_visor(0, 6, 14.0, 70.0, 0)
	if not await _capture("visor_bruce_farm_drift.png"):
		return false
	_ready_visor(1, 6, 14.0, 70.0, 0)
	if not await _capture("visor_walkon_same_wind.png"):
		return false
	_ready_visor(4, 6, 0.0, 0.0, 0)
	if not await _capture("visor_vex_zero_wind.png"):
		return false
	_ready_visor(1, 6, 0.0, 0.0, 0)
	if not await _capture("visor_walkon_no_cleats.png"):
		return false
	board.run.give(Loadout.CANNON, 1)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.aim_base = 0.0
	board.logic.aim_degrees = 0.0
	print("VISOR cannon travel ", board.logic.preview_plan()["travel"])
	if not await _capture("visor_walkon_cannon.png"):
		return false
	_ready_visor(1, 6, 0.0, 0.0, 0)
	_lock_preview_power(60.0)
	print("VISOR locked 60 phase ", board.logic.phase, " P ", board.logic.power, " travel ", board.logic.preview_plan()["travel"])
	if not await _capture("visor_locked_power_60.png"):
		return false
	_ready_visor(0, 6, 0.0, 0.0, 0)
	_lock_preview_power(50.0)
	print("VISOR bruce locked 50 P ", board.logic.power, " floor travel ", board.logic.preview_plan()["travel"])
	if not await _capture("visor_bruce_farm_strength.png"):
		return false
	_ready_visor(1, 6, 28.0, 100.0, 25)
	if not await _capture("visor_endless_long_wind.png"):
		return false
	_ready_visor(1, 2, 10.0, 60.0, 0)
	board.run.belt[0] = Vitamins.LUTEIN
	if not board.run.use_belt(0):
		print("lutein was not used on the visor")
		return false
	board.apply_live_vitamins()
	board.logic.phase = KickLogic.Phase.AIMING
	print("VISOR lutein path ", board.logic.stats.path_percent)
	if board.logic.stats.path_percent < 100.0:
		return false
	if not await _capture("visor_lutein_one_line.png"):
		return false
	return true


func _capture_t1b() -> bool:
	var tag := OS.get_environment("FG_T1_TAG")
	if tag == "":
		tag = "after"
	board.showing_records = false
	board.selecting = false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.run.set_wind(0.0, 0.0)
	board.refresh_view()
	if not await _capture("t1b_%s_hud.png" % tag):
		return false
	board.run.force_offer([{"id": Loadout.PINPOINT, "rank": 1, "kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS}])
	board.run.roll_offer()
	board.run.awaiting_offer = true
	board.refresh_view()
	if not await _capture("t1b_%s_card.png" % tag):
		return false
	board.run.awaiting_offer = false
	board.run.offer = []
	board.run.kick_number = 5
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = true
	board.run.last_result_made = true
	board.run.cash = 20
	board.run.standard_bosses[10] = RunLogic.SQUEEZE
	board.run.kick10_boss = RunLogic.SQUEEZE
	board.run.open_shop()
	board.run.shop_stock = [Vitamins.OMEGA, Vitamins.MAGNESIUM, Vitamins.PROTEIN]
	board.refresh_view()
	if not await _capture("t1b_%s_shop.png" % tag):
		return false
	board.run.leave_shop()
	board.run.phase = RunLogic.Phase.PLAYING
	board.load_current_kick()
	board.run.awaiting_mulligan = true
	board.refresh_view()
	if not await _capture("t1b_%s_mulligan.png" % tag):
		return false
	board.run.awaiting_mulligan = false
	board.showing_records = true
	board.front.screen = FrontEnd.Screen.RECORDS
	board.refresh_view()
	if not await _capture("t1b_%s_trophy.png" % tag):
		return false
	board.showing_records = false
	board.front.screen = FrontEnd.Screen.PLAY
	board.logic.result_text = "GOOD"
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.perfect = true
	board.logic.shanked = false
	board.result_age = 0.5
	board.refresh_view()
	if not await _capture("t1b_%s_stamp.png" % tag):
		return false
	return true


func _capture_t1() -> bool:
	var tag := OS.get_environment("FG_T1_TAG")
	if tag == "":
		tag = "after"
	board.showing_records = false
	board.selecting = false
	board.front.screen = FrontEnd.Screen.MAIN
	board.front.lock_message = ""
	board.front.notice = ""
	board.front.menu_index = 0
	if not await _capture("t1_%s_menu.png" % tag):
		return false
	board.front.screen = FrontEnd.Screen.SELECT
	board.selecting = true
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	if not await _capture("t1_%s_select.png" % tag):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.run.set_wind(0.0, 0.0)
	board.refresh_view()
	if not await _capture("t1_%s_hud.png" % tag):
		return false
	board.run.force_offer([{"id": Loadout.PINPOINT, "rank": 1, "kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS}])
	board.run.roll_offer()
	board.run.awaiting_offer = true
	board.refresh_view()
	if not await _capture("t1_%s_card.png" % tag):
		return false
	board.run.awaiting_offer = false
	board.run.offer = []
	board.run.kick_number = 5
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = true
	board.run.last_result_made = true
	board.run.cash = 20
	board.run.standard_bosses[10] = RunLogic.SQUEEZE
	board.run.kick10_boss = RunLogic.SQUEEZE
	board.run.open_shop()
	board.run.shop_stock = [Vitamins.OMEGA, Vitamins.MAGNESIUM, Vitamins.PROTEIN]
	board.refresh_view()
	if not await _capture("t1_%s_shop.png" % tag):
		return false
	board.run.leave_shop()
	board.run.phase = RunLogic.Phase.PLAYING
	board.load_current_kick()
	board.logic.result_text = "GOOD"
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.perfect = true
	board.logic.shanked = false
	board.result_age = 0.5
	board.refresh_view()
	if not await _capture("t1_%s_stamp.png" % tag):
		return false
	board.run.phase = RunLogic.Phase.WIN
	board.run.score = 120
	board.run.kicks_made = 20
	board.run.longest_make = 62.0
	board.refresh_view()
	if not await _capture("t1_%s_end.png" % tag):
		return false
	return true


func _capture_menu_and_rerolls() -> bool:
	board.showing_records = false
	board.selecting = false
	board.front.screen = FrontEnd.Screen.MAIN
	board.front.lock_message = ""
	board.front.notice = ""
	var saved_wins := SaveData.wins
	SaveData.wins = 0
	SaveData.trophies["season_complete"] = false
	var tiles: Array = [
		[0, "menu_tile_standard.png"],
		[1, "menu_tile_endless.png"],
		[2, "menu_tile_trophy.png"],
		[3, "menu_tile_options.png"],
	]
	for tile in tiles:
		board.front.menu_index = int(tile[0])
		board.front.lock_message = ""
		if not await _capture(str(tile[1])):
			return false
	board.front.screen = FrontEnd.Screen.OPTIONS
	board.front.focus = 3
	board.front.notice = ""
	board.front.rebinding = ""
	Settings.set_volume("music", 100, false)
	Settings.set_volume("crowd", 100, false)
	Settings.set_volume("sfx", 100, false)
	if not await _capture("options_selected_plate.png"):
		return false
	SaveData.wins = saved_wins
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.run.set_wind(0.0, 0.0)
	board.run.kick_number = 1
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = true
	board.run.last_result_made = true
	board.run.roll_offer()
	if board.run.offer.size() != 3:
		print("Offer did not draw 3 cards")
		return false
	var before: Array = board.run.offer.duplicate(true)
	var charges: int = board.run.rerolls_left
	print("OFFER BEFORE ", before, " rerolls ", charges)
	if not await _capture("offer_before_reroll.png"):
		return false
	if not board.run.reroll_offer():
		print("Offer reroll did not spend")
		return false
	print("OFFER AFTER ", board.run.offer, " rerolls ", board.run.rerolls_left)
	if board.run.rerolls_left != charges - 1:
		print("Reroll charge did not drop by 1")
		return false
	var shared := 0
	for card in board.run.offer:
		for old in before:
			if Loadout.card_key(card) == Loadout.card_key(old):
				shared += 1
	if shared > 0:
		print("Reroll kept ", shared, " previous cards")
		return false
	if not await _capture("offer_after_reroll.png"):
		return false
	board.run.cash = 40
	board.run.belt[0] = Vitamins.ZINC
	board.run.belt[1] = ""
	board.run.open_shop()
	var stock_before: Array = board.run.shop_stock.duplicate()
	var belt_before: Array = board.run.belt.duplicate()
	print("SHOP BEFORE ", stock_before, " belt ", belt_before, " b12 ", board.run.shop_b12_bought)
	if not await _capture("shop_before_reroll.png"):
		return false
	if not board.run.reroll_shop():
		print("Shop reroll failed")
		return false
	print("SHOP AFTER ", board.run.shop_stock, " belt ", board.run.belt, " b12 ", board.run.shop_b12_bought, " price ", board.run.shop_reroll_price)
	if board.run.belt != belt_before or board.run.shop_b12_bought:
		print("Shop reroll touched the belt or B12")
		return false
	for id in board.run.shop_stock:
		if stock_before.has(str(id)):
			print("Shop reroll kept ", id)
			return false
	if not await _capture("shop_after_reroll.png"):
		return false
	return true


func _capture_ball_sprites() -> bool:
	SaveData.try_unlock(Kickers.PHIL)
	SaveData.try_unlock(Kickers.GARY)
	SaveData.try_unlock(Kickers.VEX)
	SaveData.try_unlock(Kickers.COLE)
	SaveData.try_unlock(Kickers.WILLOW)
	SaveData.try_unlock(Kickers.CARLOS)
	var roster: Array = [
		[0, "bruce", "farm_ball"],
		[1, "walkon", "team_issue"],
		[2, "phil", "gelcap"],
		[3, "gary", "lucky_ball"],
		[4, "vex", "flying_saucer"],
		[5, "cole", "showtime"],
		[6, "willow", "chill_ball"],
		[7, "carlos", "secret_weapon"],
	]
	for entry in roster:
		board.highlight = int(entry[0])
		board.confirm_kicker()
		board.force_weather(RunLogic.CLEAR)
		board.run.set_wind(0.0, 0.0)
		board.load_current_kick()
		board.logic.phase = KickLogic.Phase.AIMING
		board.logic.needle_angle = MeterGauge.MAX_ANGLE
		board._pose = "idle"
		var art := Kickers.ball_sprite(board.run.kicker_id)
		print("BALL ", entry[1], " ", art)
		if art == "":
			print("Missing ball sprite for ", entry[1])
			return false
		if not await _capture("tee_%s_%s.png" % [str(entry[1]), str(entry[2])]):
			return false
		if not await _capture_ball_zoom("tee_%s_%s_close.png" % [str(entry[1]), str(entry[2])], true):
			return false
	var flights: Array = [
		[0, "bruce", "farm_ball"],
		[6, "willow", "chill_ball"],
	]
	for entry in flights:
		board.highlight = int(entry[0])
		board.confirm_kicker()
		board.force_weather(RunLogic.CLEAR)
		board.run.set_wind(0.0, 0.0)
		board.load_current_kick()
		_swing_meter(70.0, 0.0)
		if board.logic.phase == KickLogic.Phase.FLIGHT:
			board.logic.advance(board.logic.flight_duration * 0.42)
		board._step_kick_pose(0.3)
		if not await _capture("flight_%s_%s.png" % [str(entry[1]), str(entry[2])]):
			return false
		if not await _capture_ball_zoom("flight_%s_%s_close.png" % [str(entry[1]), str(entry[2])], false):
			return false
	board.highlight = Kickers.slot_for(Kickers.GARY)
	board.confirm_kicker()
	board.force_weather(RunLogic.CLEAR)
	board.run.set_wind(0.0, 0.0)
	board.load_current_kick()
	board.logic.press_space()
	if board.logic.windup_left > 0.0:
		board.logic.advance(board.logic.windup_left)
	board.logic.advance(board.logic.seconds_to_power(100.0))
	if not board.logic.shanked:
		print("Expected a shank for the ball shot")
		return false
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(minf(0.28, board.logic.flight_duration * 0.2))
	board._step_kick_pose(0.2)
	if not await _capture("shank_gary_lucky_ball.png"):
		return false
	if not await _capture_ball_zoom("shank_gary_lucky_ball_close.png", false):
		return false
	return true


func _capture_ball_zoom(file_name: String, with_kicker: bool) -> bool:
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var image: Image = board.get_viewport().get_texture().get_image()
	if image == null or board._ball == null:
		return false
	var screen: Vector2 = board.world_to_screen(board._ball.position)
	var width := 280
	var height := 320
	var x := int(screen.x) - 120
	var y := int(screen.y) - 160
	if with_kicker:
		x -= 90
		width = 380
	x = clampi(x, 0, maxi(image.get_width() - width, 0))
	y = clampi(y, 0, maxi(image.get_height() - height, 0))
	var crop := image.get_region(Rect2i(x, y, width, height))
	crop.resize(width * 3, height * 3, Image.INTERPOLATE_NEAREST)
	var path := shot_dir.path_join(file_name)
	var err: Error = crop.save_png(path)
	if err != OK:
		print("FAILED to save ", path, " error ", err)
		return false
	print("Saved ", path, " ", crop.get_width(), "x", crop.get_height())
	return true


func _capture_gauge_crop(file_name: String) -> bool:
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var image: Image = board.get_viewport().get_texture().get_image()
	var gauge_w := 360
	var gauge_h := 250
	var x := KickConstants.WINDOW_WIDTH - 8 - gauge_w
	var y := KickConstants.WINDOW_HEIGHT - 8 - gauge_h
	var crop := image.get_region(Rect2i(x, y, gauge_w, gauge_h))
	crop.resize(gauge_w * 2, gauge_h * 2, Image.INTERPOLATE_NEAREST)
	var path := shot_dir.path_join(file_name)
	var err: Error = crop.save_png(path)
	if err != OK:
		print("FAILED to save ", path, " error ", err)
		return false
	print("Saved ", path, " ", crop.get_width(), "x", crop.get_height())
	return true


func _settle_weather() -> void:
	for _i in 3:
		await get_tree().process_frame
		await RenderingServer.frame_post_draw


func _capture_precip() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.logic.phase = KickLogic.Phase.AIMING
	board.force_weather(RunLogic.CLEAR)
	await _settle_weather()
	if not await _capture("precip_35_clear.png"):
		return false
	board.force_weather(RunLogic.RAIN)
	await _settle_weather()
	if not await _capture("precip_35_rain.png"):
		return false
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	await _settle_weather()
	if not await _capture("precip_200_rain.png"):
		return false
	board.cycle_debug_distance()
	await _settle_weather()
	if not await _capture("precip_500_rain.png"):
		return false
	board.cycle_debug_distance()
	await _settle_weather()
	if not await _capture("precip_1000_rain.png"):
		return false
	board.cycle_debug_distance()
	var attempts: int = board.run.attempts
	var kick_number: int = board.run.kick_number
	if board.preview_step() != 0:
		print("preview did not restore the real kick")
		return false
	board.force_weather(RunLogic.MONSOON)
	await _settle_weather()
	if not await _capture("precip_monsoon.png"):
		return false
	board.force_weather(RunLogic.SNOW)
	await _settle_weather()
	if not await _capture("precip_snow.png"):
		return false
	board.force_weather(RunLogic.ICED)
	await _settle_weather()
	if not await _capture("precip_iced.png"):
		return false
	board.force_weather(RunLogic.MUD)
	await _settle_weather()
	if not await _capture("precip_mud.png"):
		return false
	board.force_weather(RunLogic.THIN_AIR)
	await _settle_weather()
	if not await _capture("precip_thin_air.png"):
		return false
	board.force_weather(RunLogic.RAIN)
	board.set_wind(12.0, 90.0)
	board.refresh_view()
	await _settle_weather()
	if not await _capture("precip_rain_wind.png"):
		return false
	board.set_wind(0.0, 0.0)
	board.force_weather(RunLogic.CLEAR)
	print("PRECIP back kick ", board.run.kick_number, " attempts ", board.run.attempts, " preview ", board.preview_step(), " kind ", board.weather_state["kind"])
	if board.run.attempts != attempts or board.run.kick_number != kick_number or board.preview_step() != 0:
		print("weather preview changed the kick")
		return false
	return await _capture("precip_back_clear.png")


func _capture_sky() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.logic.phase = KickLogic.Phase.AIMING
	board.force_weather(RunLogic.CLEAR)
	if not await _capture("sky_35_clear.png"):
		return false
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	if not await _capture("sky_200_clear.png"):
		return false
	board.cycle_debug_distance()
	if not await _capture("sky_500_clear.png"):
		return false
	board.cycle_debug_distance()
	if not await _capture("sky_1000_clear.png"):
		return false
	board.cycle_debug_distance()
	var attempts: int = board.run.attempts
	var kick_number: int = board.run.kick_number
	print("SKY real kick ", kick_number, " attempts ", attempts, " preview ", board.preview_step(), " dist ", board.logic.kick_distance)
	if board.preview_step() != 0:
		print("preview did not restore the real kick")
		return false
	for shot in [
		[RunLogic.RAIN, "sky_rain.png"],
		[RunLogic.SNOW, "sky_snow.png"],
		[RunLogic.MONSOON, "sky_monsoon.png"],
		[RunLogic.ICED, "sky_iced.png"],
		[RunLogic.MUD, "sky_mud.png"],
		[RunLogic.THIN_AIR, "sky_thin_air.png"],
		[RunLogic.CLEAR, "sky_back_clear.png"],
	]:
		board.force_weather(str(shot[0]))
		if not await _capture(str(shot[1])):
			return false
	if board.run.attempts != attempts or board.run.kick_number != kick_number or board.preview_step() != 0:
		print("weather force changed the kick")
		return false
	print("SKY back on kick ", board.run.kick_number, " attempts ", board.run.attempts, " sky ", board.sky_texture_path)
	return true


func _capture_stands() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.logic.phase = KickLogic.Phase.AIMING
	if not await _capture("stands_35_center.png"):
		return false
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	if not await _capture("stands_200.png"):
		return false
	board.cycle_debug_distance()
	if not await _capture("stands_500.png"):
		return false
	board.cycle_debug_distance()
	if not await _capture("stands_1000.png"):
		return false
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	board.cycle_spot()
	if not await _capture("stands_200_hash.png"):
		return false
	board.cycle_spot()
	if not await _capture("stands_200_wide.png"):
		return false
	if not await _capture_corner("stands_bowl_corner.png"):
		return false
	var attempts: int = board.run.attempts
	var kick_number: int = board.run.kick_number
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	board.cycle_debug_distance()
	print("BACK real kick ", board.run.kick_number, " attempts ", board.run.attempts, " preview ", board.preview_step(), " dist ", board.logic.kick_distance)
	if board.run.attempts != attempts or board.run.kick_number != kick_number or board.preview_step() != 0:
		print("preview did not restore the real kick")
		return false
	return await _capture("stands_back_on_real_kick.png")


func _capture_corner(file_name: String) -> bool:
	board.refresh_view()
	board._camera.position = Vector3(-16.0, 6.0, 10.0)
	board._camera.look_at(Vector3(-27.4, 6.0, -2.0), Vector3.UP)
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var image: Image = board.get_viewport().get_texture().get_image()
	var path := shot_dir.path_join(file_name)
	var err: Error = image.save_png(path)
	if err != OK:
		print("FAILED to save ", path, " error ", err)
		return false
	print("Saved ", path, " ", image.get_width(), "x", image.get_height())
	return true


func _capture_gear() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.run.run_mode = "endless"
	var styles := [
		[Loadout.TRUE_LID, "gear_card_true_lid.png"],
		[Loadout.SHELTER_LID, "gear_card_shelter_lid.png"],
		[Loadout.GUIDE_GLOVES, "gear_card_guide_gloves.png"],
		[Loadout.PATIENT_GLOVES, "gear_card_patient_gloves.png"],
		[Loadout.HUSH_GLOVES, "gear_card_hush_gloves.png"],
	]
	for style in styles:
		board.run.force_offer([{"id": style[0], "rank": 1, "kind": Loadout.EQUIPMENT, "slot": Loadout.slot_of(str(style[0]))}])
		board.run.roll_offer()
		if not await _capture(str(style[1])):
			return false
	board.run.awaiting_offer = false
	board.run.helmet_id = Loadout.TRUE_LID
	board.run.helmet_rank = 1
	board.run.gloves_id = Loadout.GUIDE_GLOVES
	board.run.gloves_rank = 1
	board._sync_debug_loadout()
	if not await _capture("gear_hud_true_and_guide.png"):
		return false
	board.run.force_offer([{"id": Loadout.TRUE_LID, "rank": 2, "kind": Loadout.EQUIPMENT, "slot": Loadout.HELMET}, {"id": Loadout.HOT_STREAK, "rank": 1}, {"id": Loadout.ICED, "rank": 1}])
	board.run.roll_offer()
	if not await _capture("gear_offer_true_lid_ii.png"):
		return false
	board.run.skip_offer()
	board.run.helmet_id = ""
	board.run.helmet_rank = 0
	board.run.gloves_id = ""
	board.run.gloves_rank = 0
	board.run.cleats_id = Loadout.CANNON
	for rank in [12, 13, 24]:
		board.run.cleats_rank = rank
		board._sync_debug_loadout()
		if not await _capture("gear_badge_%s.png" % Loadout.rank_label(rank).to_lower()):
			return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.run.give(Loadout.CANNON, 6)
	board._sync_debug_loadout()
	if not await _capture("gear_standard_cap_vi.png"):
		return false
	if not await _shoot_range(Kickers.WILLOW, Loadout.CANNON, 24, Loadout.DRIVE_LID, 24, "gear_willow_1004.png"):
		return false
	if not await _shoot_range(Kickers.COLE, Loadout.CANNON, 24, Loadout.DRIVE_LID, 24, "gear_cole_1024.png"):
		return false
	if not await _shoot_range(Kickers.COLE, Loadout.CANNON, 24, "", 0, "gear_cole_640.png"):
		return false
	if not await _shoot_range(Kickers.BIG_BRUCE, Loadout.CANNON, 12, "", 0, "gear_bruce_cannon_137.png"):
		return false
	if not await _shoot_range(Kickers.BIG_BRUCE, "", 0, Loadout.DRIVE_LID, 12, "gear_bruce_drive_113.png"):
		return false
	if not await _shoot_hook(false, "gear_hook_plain.png"):
		return false
	if not await _shoot_hook(true, "gear_hook_true_lid.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.load_current_kick()
	_swing_meter(80.0, 4.0)
	if not await _capture("gear_guide_plain_good.png"):
		return false
	board.load_current_kick()
	board.run.gloves_id = Loadout.GUIDE_GLOVES
	board.run.gloves_rank = 1
	board._sync_debug_loadout()
	_swing_meter(80.0, 4.0)
	if not await _capture("gear_guide_good.png"):
		return false
	if not await _shoot_patient(false, false, "gear_patient_off.png"):
		return false
	if not await _shoot_patient(true, false, "gear_patient_on.png"):
		return false
	if not await _shoot_patient(true, true, "gear_patient_big_game.png"):
		return false
	if not await _shoot_wind(10.0, 180.0, false, "gear_shelter_headwind_off.png"):
		return false
	if not await _shoot_wind(10.0, 180.0, true, "gear_shelter_headwind_on.png"):
		return false
	if not await _shoot_wind(10.0, 0.0, false, "gear_shelter_tailwind_off.png"):
		return false
	if not await _shoot_wind(10.0, 0.0, true, "gear_shelter_tailwind_on.png"):
		return false
	if not await _shoot_hush(false, "gear_hush_off.png"):
		return false
	if not await _shoot_hush(true, "gear_hush_on.png"):
		return false
	return true


func _shoot_range(kicker_id: String, cleats: String, cleat_rank: int, helmet: String, helmet_rank: int, file_name: String) -> bool:
	var slot := 0
	for i in Kickers.ALL.size():
		if str(Kickers.ALL[i]["id"]) == kicker_id:
			slot = i
	if kicker_id != Kickers.WALK_ON and kicker_id != Kickers.BIG_BRUCE:
		SaveData.unlocks[kicker_id] = true
	board.highlight = slot
	board.selecting = true
	board.confirm_kicker()
	board.run.cleats_id = cleats
	board.run.cleats_rank = cleat_rank
	board.run.helmet_id = helmet
	board.run.helmet_rank = helmet_rank
	board.run.wind_speed = 0
	board.run.wind_direction = 0.0
	board._sync_debug_loadout()
	print(file_name, " max ", board.logic.max_range_at_full_power())
	return await _capture(file_name)


func _shoot_hook(true_lid: bool, file_name: String) -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.run.helmet_id = Loadout.TRUE_LID if true_lid else ""
	board.run.helmet_rank = 1 if true_lid else 0
	board.load_current_kick()
	board._sync_debug_loadout()
	_swing_meter(80.0, 8.0)
	if board.logic.phase == KickLogic.Phase.FLIGHT:
		board.logic.advance(board.logic.flight_duration * 0.72)
	print(file_name, " angle ", board.logic.final_angle_degrees)
	return await _capture(file_name)


func _shoot_patient(gloves: bool, big_game: bool, file_name: String) -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.run.gloves_id = Loadout.PATIENT_GLOVES if gloves else ""
	board.run.gloves_rank = 1 if gloves else 0
	if big_game:
		board.force_weather(RunLogic.BIG_GAME)
	board.load_current_kick()
	board.logic.press_space()
	if board.logic.windup_left > 0.0:
		board.logic.advance(board.logic.windup_left)
	board.logic.advance(0.22)
	print(file_name, " power ", board.logic.power_true, " speed ", board.run.stats.power_speed)
	return await _capture(file_name)


func _shoot_wind(speed: float, direction: float, shelter: bool, file_name: String) -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.run.helmet_id = Loadout.SHELTER_LID if shelter else ""
	board.run.helmet_rank = 1 if shelter else 0
	board.run.wind_speed = int(speed)
	board.run.wind_direction = direction
	board._sync_debug_loadout()
	print(file_name, " max ", board.logic.max_range_at_full_power())
	return await _capture(file_name)


func _shoot_hush(gloves: bool, file_name: String) -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.run.gloves_id = Loadout.HUSH_GLOVES if gloves else ""
	board.run.gloves_rank = 1 if gloves else 0
	board.run.wind_speed = 1
	board.run.wind_direction = 180.0
	board._sync_debug_loadout()
	print(file_name, " max ", board.logic.max_range_at_full_power(), " drift ", board.logic.carry_plan(100.0, 0.0)["drift"])
	return await _capture(file_name)


func _capture_broadcast() -> bool:
	board.front.screen = FrontEnd.Screen.SELECT
	board.selecting = true
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.logic.phase = KickLogic.Phase.AIMING
	if not await _capture("hud_walkon_kick1.png"):
		return false
	board._preview_step = 2
	board.logic.kick_distance = 200.0
	if not await _capture("hud_walkon_200.png"):
		return false
	board._preview_step = 0
	board.logic.kick_distance = board.run.distance_yards()
	board.run.streak = 4
	board.run.attempts = 2
	if not await _capture("hud_score_mult.png"):
		return false
	board.run.streak = 0
	board.run.attempts = board.run.attempt_cap
	var before: float = board.logic.max_range_at_full_power()
	board.run.give(Loadout.CANNON, 1)
	board.run.prepare_kick_stats()
	board.logic.stats = board.run.stats
	print("MAX before ", before, " after cannon ", board.logic.max_range_at_full_power())
	if not await _capture("hud_max_after_cannon.png"):
		return false
	board.logic.kick_distance = 75.0
	if not await _capture("hud_max_short.png"):
		return false
	board.logic.kick_distance = board.run.distance_yards()
	board.logic.aim_degrees = -4.2
	if not await _capture("hud_aim_left.png"):
		return false
	board.logic.aim_degrees = 0.0
	board.run.wind_speed = 12
	board.run.wind_direction = 90.0
	board.logic.wind_speed = 12
	board.logic.wind_direction = 90.0
	board.logic.stats.flag_reader = false
	if not await _capture("hud_wind_band.png"):
		return false
	board.logic.stats.flag_reader = true
	if not await _capture("hud_wind_visor.png"):
		return false
	board.logic.stats.flag_reader = false
	board.run.wind_speed = 0
	board.logic.wind_speed = 0
	board.run.kick_number = 5
	board.run.weather = RunLogic.ICED
	board.logic.kick_distance = board.run.distance_yards()
	if not await _capture("hud_boss.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.selecting = true
	board.confirm_kicker()
	board.logic.phase = KickLogic.Phase.AIMING
	if not await _capture("hud_bruce.png"):
		return false
	var vex_was_open := SaveData.has_unlock(Kickers.VEX)
	SaveData.unlocks[Kickers.VEX] = true
	board.highlight = Kickers.slot_for(Kickers.VEX)
	board.selecting = true
	board.confirm_kicker()
	board.logic.phase = KickLogic.Phase.AIMING
	if not await _capture("hud_vex.png"):
		return false
	board.run.run_mode = "endless"
	board.run.kick_number = 8
	board.logic.kick_distance = board.run.distance_yards()
	if not await _capture("hud_endless.png"):
		return false
	board.run.cash = 12
	board.run.cash_popup = "+$4"
	if not await _capture("hud_cash_popup.png"):
		return false
	board.run.cash_popup = ""
	board.run.run_mode = "standard"
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.result_text = "GOOD"
	board.logic.shanked = false
	board.logic.perfect = false
	board.logic.offset_yards = 2.4
	board.logic.power = 80.0
	board.logic.accuracy_error = 4.0
	board.result_age = 0.4
	if not await _capture("hud_stamp_over.png"):
		return false
	board.run.resolve_kick("GOOD", 2.4, false)
	board.run.roll_offer()
	if not await _capture("hud_stamp_offer.png"):
		return false
	if not vex_was_open:
		SaveData.unlocks[Kickers.VEX] = false
	return true


func _capture_stamps() -> bool:
	board.front.screen = FrontEnd.Screen.SELECT
	board.selecting = true
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.confirm_kicker()
	board.logic.phase = KickLogic.Phase.POWER
	board.result_age = 0.0
	if not await _capture("stamp_hud_still_default.png"):
		return false
	board.logic.phase = KickLogic.Phase.RESULT
	_stamp("GOOD", false, false, false, 4.0, 90.0, 2.4)
	board.result_age = 0.0
	if not await _capture("stamp_good_slam.png"):
		return false
	board.result_age = 0.4
	if not await _capture("stamp_good_power.png"):
		return false
	_stamp("SHORT", false, false, false, 14.0, 40.0, 0.0)
	if not await _capture("stamp_short.png"):
		return false
	_stamp("WIDE LEFT", false, false, false, 14.0, 80.0, -8.0)
	if not await _capture("stamp_wide_left.png"):
		return false
	_stamp("WIDE RIGHT", false, false, false, 14.0, 80.0, 8.0)
	if not await _capture("stamp_wide_right.png"):
		return false
	_stamp("DOINK", false, false, false, 12.0, 80.0, 3.2)
	if not await _capture("stamp_doink.png"):
		return false
	board.logic.shanked = true
	board.logic.result_text = "SHORT"
	board.logic.perfect = false
	board.logic.power = 0.0
	board.logic.accuracy_error = 15.0
	if not await _capture("stamp_shank.png"):
		return false
	_stamp("GOOD", false, false, true, 4.0, 90.0, 0.0)
	if not await _capture("stamp_down_the_middle.png"):
		return false
	_stamp("GOOD", false, false, true, 0.2, 90.0, 0.0)
	board.logic.perfect = true
	if not await _capture("stamp_middle_perfect.png"):
		return false
	_stamp("GOOD", false, false, false, 0.2, 90.0, 4.0)
	board.logic.perfect = true
	if not await _capture("stamp_perfect.png"):
		return false
	_stamp("GOOD", false, true, false, 0.4, 80.0, 3.1)
	board.logic.perfect = false
	if not await _capture("stamp_insured.png"):
		return false
	_stamp("SHORT", false, false, false, 14.0, 55.0, 0.0)
	board.logic.kick_distance = 35.0
	if not await _capture("stamp_short_35.png"):
		return false
	board.logic.kick_distance = 1000.0
	board._preview_step = 4
	if not await _capture("stamp_short_1000.png"):
		return false
	board._preview_step = 0
	board.logic.kick_distance = 35.0
	_stamp("GOOD", false, false, false, 4.0, 70.0, 2.4)
	board.result_age = 0.9
	board.run.resolve_kick("GOOD", 0.0, false)
	board.run.roll_offer()
	if not await _capture("stamp_then_offer.png"):
		return false
	board.run.awaiting_offer = false
	board.front.screen = FrontEnd.Screen.MAIN
	if not await _capture("stamp_menu_unchanged.png"):
		return false
	return true


func _stamp(result: String, shanked: bool, insured: bool, middle: bool, error: float, power: float, offset: float) -> void:
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.shanked = shanked
	board.logic.result_text = result
	board.logic.insured = insured
	board.logic.lucky_save = false
	board.logic.bank_shot = false
	board.logic.perfect = false
	board.logic.accuracy_error = error
	board.logic.power = power
	board.logic.offset_yards = 0.0 if middle else offset
	board.logic.inner_ring_hit = middle
	board.logic.stats = board.run.stats
	board.result_age = 0.4
	board.run.awaiting_offer = false
	board.run.phase = RunLogic.Phase.PLAYING


func _capture_pace1() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.tad_level = 0
	board.run.kick_number = 1
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.spot_yards = 0.0
	board.run.weather = RunLogic.CLEAR
	board.run.set_wind(3.0, 90.0)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("PACE1 kick 1 ", board.run.distance_yards(), " wind ", board.run.wind_speed, " ", BroadcastHud.kick_title(board.run.kick_number, false))
	if not await _capture("pace1_kick1.png"):
		return false
	board.run.kick_number = 5
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.spot_yards = 3.0
	board.run.weather = str(board.run.standard_bosses[5])
	board.run.set_wind(8.0, 90.0)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("PACE1 kick 5 ", board.run.weather, " ", board.run.distance_yards())
	if not await _capture("pace1_kick5_boss.png"):
		return false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.attempts = 2
	board.run.resolve_kick("GOOD", 2.0, false)
	board.run.follow_offer()
	board.refresh_view()
	print("PACE1 shop 5 ", board.run.next_boss_line())
	if not await _capture("pace1_shop_after5.png"):
		return false
	board.run.leave_shop()
	board.run.awaiting_shop = false
	board.run.kick_number = 7
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.weather = RunLogic.CLEAR
	board.run.spot_yards = -3.0
	board.run.set_wind(11.0, 0.0)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("PACE1 kick 7 ring ", board.run.ring_showing())
	if not await _capture("pace1_kick7_ring.png"):
		return false
	board.run.kick_number = 9
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.weather = RunLogic.MUD
	board.run.spot_yards = 6.0
	board.run.set_wind(14.0, 180.0)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("PACE1 kick 9 ", board.run.weather, " spot ", board.run.spot_yards)
	if not await _capture("pace1_kick9_wide_weather.png"):
		return false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.attempts = 2
	board.run.resolve_kick("GOOD", 2.0, false)
	board.run.follow_offer()
	board.refresh_view()
	print("PACE1 shop 9 ", board.run.next_boss_line())
	if not await _capture("pace1_shop_after9.png"):
		return false
	board.run.leave_shop()
	board.run.awaiting_shop = false
	board.run.kick_number = 10
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.weather = str(board.run.standard_bosses[10])
	board.run.spot_yards = -6.0
	board.run.set_wind(15.0, 45.0)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("PACE1 kick 10 ", board.run.weather, " ", board.run.distance_yards())
	if not await _capture("pace1_kick10_finals.png"):
		return false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.attempts = 2
	board.run.resolve_kick("GOOD", 1.0, false)
	board.refresh_view()
	print("PACE1 win ", board.run.phase)
	if not await _capture("pace1_win.png"):
		return false
	board.run.run_mode = "endless"
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_number = 11
	board.run.kick_resolved = false
	board.run.weather = RunLogic.RAIN
	board.run.spot_yards = RunTable.spot_yards(str(RunTable.row(RunTable.table_kick("endless", 11))["spot"]), 1)
	board.run.set_wind(12.0, 90.0)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("PACE1 endless 11 row ", RunTable.table_kick("endless", 11), " dist ", board.run.distance_yards())
	return await _capture("pace1_endless_kick11.png")


func _capture_pace2() -> bool:
	var path := str(SaveData.file_path)
	var had_file := FileAccess.file_exists(path)
	var backup := PackedByteArray()
	if had_file:
		backup = FileAccess.get_file_as_bytes(path)
	var had_willow := bool(SaveData.has_unlock(Kickers.WILLOW))
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.tad_level = 0
	board.run.attempts = 2
	board.run.cash = 0
	board.run.cash_popup = ""
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("PACE2 start attempts ", board.run.attempts)
	if not await _capture("pace2_start_2_attempts.png"):
		_restore_pace2_save(had_file, path, backup, had_willow)
		return false
	board.run.cash = 1
	board.run.cash_popup = "+$1"
	board.refresh_view()
	print("PACE2 cash popup ", BroadcastHud.payout_text(board.run.cash_popup))
	if not await _capture("pace2_cash_popup.png"):
		_restore_pace2_save(had_file, path, backup, had_willow)
		return false
	board.run.cash_popup = ""
	board.run.cash = 20
	board.run.shop_stock = [Vitamins.PROTEIN, Vitamins.OMEGA, Vitamins.ELECTROLYTE]
	board.run.shop_b12_bought = false
	board.run.awaiting_shop = true
	board.refresh_view()
	print("PACE2 prices ", board.run.item_price(Vitamins.PROTEIN), " ", board.run.item_price(Vitamins.OMEGA), " ", board.run.item_price(Vitamins.ELECTROLYTE), " b12 ", board.run.item_price(Vitamins.B12))
	if not await _capture("pace2_shop1_prices.png"):
		_restore_pace2_save(had_file, path, backup, had_willow)
		return false
	board.run.awaiting_shop = false
	SaveData.kickers[Kickers.WALK_ON]["tad_unlocked"] = 8
	SaveData.kickers[Kickers.WALK_ON]["tad_selected"] = 8
	board.front.run_mode = "standard"
	board.open_select()
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.tad_picker_slot = Kickers.slot_for(Kickers.WALK_ON)
	board.refresh_view()
	print("PACE2 tad ", SaveData.tad_selected(Kickers.WALK_ON), " ", RunLogic.tad_name(8), " ", RunLogic.tad_summary(8))
	if not await _capture("pace2_tad8_select.png"):
		_restore_pace2_save(had_file, path, backup, had_willow)
		return false
	SaveData.unlocks[Kickers.WILLOW] = false
	board.tad_picker_slot = -1
	board.highlight = Kickers.slot_for(Kickers.WILLOW)
	board.refresh_view()
	print("PACE2 willow ", SelectCard.unlock_line(Kickers.WILLOW))
	var saved := await _capture("pace2_willow_locked_card.png")
	_restore_pace2_save(had_file, path, backup, had_willow)
	return saved


func _capture_sk1() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.tad_level = 0
	board.run.kick_number = 4
	board.run.set_heat_for_test(3)
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.special_kicks.erase(4)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board._special_banner = 0.2
	print("SK1 banner ", board.run.special_for_kick(), " radius ", board.run.inner_ring_place(board.run.post_half_gap())["radius"])
	if not await _capture("sk1_banner.png"):
		return false
	board._special_banner = 2.0
	if not await _capture("sk1_bug_and_ring.png"):
		return false
	board.run.kick_number = 7
	board.run.set_heat_for_test(3)
	board.run.special_kicks.erase(7)
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("SK1 kick 7 ", board.run.special_for_kick())
	if not await _capture("sk1_bonus_ring_kick_no_fire.png"):
		return false
	board.run.kick_number = 4
	board.run.set_heat_for_test(3)
	board.run.special_kicks.erase(4)
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.load_current_kick()
	board.run.special_for_kick()
	board.run.resolve_kick("SHORT", 2.0, false)
	board.run.begin_retry()
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("SK1 retry ", board.run.special_for_kick(), " heat ", board.run.heat)
	if not await _capture("sk1_retry_after_fire_miss.png"):
		return false
	board.run.kick_number = 4
	board.run.set_heat_for_test(3)
	board.run.special_kicks.erase(4)
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	OS.set_environment("FX1_FRAMES", "1")
	board.load_current_kick()
	Settings.ball_cam = true
	board.set_wind(0.0, 0.0)
	if not _lock_flight(80.0):
		print("SK1 did not fly ", board.logic.phase, " ", board.logic.result_text)
		return false
	_fly_to(0.45)
	_arm_cam(false)
	board._sync_embers()
	await get_tree().process_frame
	board._frame_peak = 0.0
	board._frame_watch = 1.0
	var guard := 0
	while board._frame_watch > 0.0 and guard < 240:
		await get_tree().process_frame
		guard += 1
	print("SK1 frame peak_ms ", snappedf(board._frame_peak * 1000.0, 0.1))
	if not await _capture("sk1_fire_trail.png"):
		return false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.heat = 3
	board.run.special_kicks[4] = SpecialKicks.ON_FIRE
	board.run.resolve_kick("GOOD", 0.2, false, true)
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.result_text = "GOOD"
	board.logic.inner_ring_hit = true
	board.logic.lucky_save = false
	board.logic.insured = false
	board.result_age = 0.4
	print("SK1 cash ", board.run.cash_popup)
	return await _capture("sk1_ring_hit_cash.png")


func _capture_sk2() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.tad_level = 0
	if not _sk2_choice(3):
		return false
	print("SK2 choice ", board.run.rung_card_title("safe"), " | ", board.run.rung_card_title("long"), " | ", board.run.rung_card_title("bomb"))
	if not await _capture("sk2_choice_safe_highlighted.png"):
		return false
	if not _sk2_choice(4):
		return false
	if not board.run.rung_blocked("bomb", board.logic):
		if not _sk2_choice(9):
			return false
	print("SK2 out ", board.run.rung_blocked("long", board.logic), " ", board.run.rung_blocked("bomb", board.logic), " best ", board.run.too_weak_report(board.logic, true)["best_case"])
	if not await _capture("sk2_out_of_range.png"):
		return false
	if not _sk2_choice(3):
		return false
	board._pick_rung(1)
	if str(board.run.rungs.get(3, "")) != "long":
		print("SK2 did not lock LONG")
		return false
	board.logic.phase = KickLogic.Phase.AIMING
	board.refresh_view()
	print("SK2 long bug ", board.run.rung_tag(), " ", board.run.distance_yards(), " mult ", board.run.kick_mult_preview())
	if not await _capture("sk2_long_bug_and_mult.png"):
		return false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.resolve_kick("GOOD", 0.0, false)
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.result_text = "GOOD"
	board.logic.perfect = false
	board.logic.inner_ring_hit = false
	board.logic.lucky_save = false
	board.logic.insured = false
	board.result_age = 0.4
	board.refresh_view()
	print("SK2 score ", board.run.score_line)
	if not await _capture("sk2_long_score_line.png"):
		return false
	if not _sk2_choice(2):
		return false
	board.run.rungs[2] = "bomb"
	board.run.awaiting_rung = false
	board.logic.kick_distance = board.run.distance_yards()
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.resolve_kick("GOOD", 0.0, false)
	if not board.run.open_bomb_offer():
		print("SK2 bonus did not open")
		return false
	board.refresh_view()
	print("SK2 bonus cards ", board.run.offer.size())
	if not await _capture("sk2_bomb_bonus_offer.png"):
		return false
	if not _sk2_choice(2):
		return false
	board._pick_rung(1)
	if str(board.run.rungs.get(2, "")) != "long":
		print("SK2 retry setup missed LONG")
		return false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.resolve_kick("SHORT", 2.0, false)
	if not board.run.begin_retry():
		print("SK2 retry refused")
		return false
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.refresh_view()
	print("SK2 retry ", board.run.rung_tag(), " ", board.run.distance_yards(), " awaiting ", board.run.awaiting_rung)
	return await _capture("sk2_retry_keeps_rung.png")


func _capture_ui5b() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.open_tad(0)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.special_kicks.clear()
	board._special_banner = 2.0
	board.paused = true
	board._open_help()
	board.help_page = 2
	board.refresh_view()
	if not await _capture("ui5b_help_bosses_kick5.png"):
		return false
	board.help_page = 3
	board.refresh_view()
	if not await _capture("ui5b_help_bosses_kick10.png"):
		return false
	board.help_page = 4
	board.refresh_view()
	if not await _capture("ui5b_help_ring_bonuses.png"):
		return false
	board.help_page = 5
	board.refresh_view()
	if not await _capture("ui5b_help_more_bonuses.png"):
		return false
	board.help_page = 0
	board.refresh_view()
	if not await _capture("ui5b_help_page1_of_6.png"):
		return false
	board.help_page = 2
	board.refresh_view()
	DisplayServer.window_set_size(Vector2i(1920, 1080))
	await get_tree().process_frame
	await get_tree().process_frame
	var wide: bool = await _capture("ui5b_help_window_1920x1080.png")
	DisplayServer.window_set_size(Vector2i(1280, 720))
	return wide


func _capture_ui5a() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.tad_level = 0
	board.run.open_tad(0)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.special_kicks.clear()
	board._special_banner = 2.0
	board.paused = true
	board.help_open = false
	board.pause_index = 1
	print("UI5A pause")
	if not await _capture("ui5a_pause_three_buttons.png"):
		return false
	board.run.open_tad(10)
	if not await _capture("ui5a_pause_tad10.png"):
		return false
	board.run.open_tad(0)
	board._open_help()
	if not await _capture("ui5a_help_kick_and_aim.png"):
		return false
	board.help_page = 1
	board.refresh_view()
	if not await _capture("ui5a_help_wind_clues.png"):
		return false
	var old_left: int = int(Settings.binds["aim_left"])
	var old_right: int = int(Settings.binds["aim_right"])
	var old_path: String = str(Settings.file_path)
	Settings.file_path = "user://ui5a_shot_settings.cfg"
	Settings.try_rebind("aim_left", KEY_A)
	Settings.try_rebind("aim_right", KEY_D)
	board.help_page = 0
	board.refresh_view()
	if not await _capture("ui5a_help_rebound_keys.png"):
		return false
	Settings.binds["aim_left"] = old_left
	Settings.binds["aim_right"] = old_right
	Settings.apply_binds()
	Settings.file_path = old_path
	board._close_help()
	board.paused = true
	board.run.awaiting_offer = false
	board.run.awaiting_shop = true
	board.run.shop_stock = [Vitamins.PICKLE, Vitamins.PROTEIN, Vitamins.MAGNESIUM]
	board.run.shop_note = ""
	board._open_help()
	if not await _capture("ui5a_help_over_shop.png"):
		return false
	DisplayServer.window_set_size(Vector2i(1920, 1080))
	await get_tree().process_frame
	await get_tree().process_frame
	var wide: bool = await _capture("ui5a_help_window_1920x1080.png")
	DisplayServer.window_set_size(Vector2i(1280, 720))
	return wide


func _ui4_card(id: String, slot: String, lucky: bool = false) -> Dictionary:
	return {"id": id, "rank": 1, "slot": slot, "lucky": lucky}


func _ui4_boot() -> void:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.tad_level = 0
	board.run.special_kicks.clear()
	board._special_banner = 2.0
	board.run.awaiting_rung = false
	board.run.awaiting_offer = false
	board.run.forced_offer_live = false
	board.run.bomb_offer_live = false
	board.run.ring_offer_live = false
	board.clear_offer_hover()
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.run.phase = RunLogic.Phase.PLAYING


func _ui4_show(cards: Array, mode: String) -> void:
	board.run.special_kicks[board.run.kick_number] = ""
	board.run.offer = cards
	board.run.awaiting_offer = true
	board.run.awaiting_rung = false
	board.run.forced_offer_live = mode == "forced"
	board.run.bomb_offer_live = mode == "bomb"
	board.run.ring_offer_live = mode == "ring"
	board.clear_offer_hover()


func _capture_mtr2() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.tad_level = 0
	board.run.special_kicks.clear()
	board._special_banner = 2.0
	board.run.awaiting_rung = false
	board.run.awaiting_offer = false
	board.load_current_kick()
	board.run.phase = RunLogic.Phase.PLAYING
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.needle_angle = 45.0
	board.logic.needle = 0.0
	board.logic.fill_power = 70.0
	board.logic.power = 70.0
	board.logic.overpower_paid = false
	if not await _capture("mtr2_normal_kick.png"):
		return false
	board.logic.phase = KickLogic.Phase.POWER
	board.logic.stats.overpower_width = KickConstants.OVERPOWER_BASE
	board.logic.fill_power = 110.0
	board.logic.needle_angle = MeterGauge.power_angle_raw(110.0)
	board.logic.needle = 110.0
	board.logic.overpower_paid = false
	if not await _capture("mtr2_red_band.png"):
		return false
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.overpower_paid = true
	board.logic.meter_popup = "OVERPOWER"
	board.logic.meter_popup_age = 0.2
	if not await _capture("mtr2_overpower.png"):
		return false
	var meter: Rect2 = board._hud._meter_rect()
	var scale := meter.size.x / MeterGauge.FRAME_W
	var hub := meter.position + Vector2(MeterGauge.HUB_X, MeterGauge.HUB_Y) * scale
	if not await _capture_region("mtr2_hub_closeup.png", Rect2(hub - Vector2(90, 90), Vector2(180, 180))):
		return false
	board.logic.overpower_paid = false
	board.logic.meter_popup = ""
	board.run.force_weather(RunLogic.ICED)
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 80.0
	board.logic.needle = 12.0
	board.logic.needle_angle = MeterGauge.angle_from_error(12.0)
	board.logic.fill_power = 80.0
	if not await _capture("mtr2_iced.png"):
		return false
	board.run.special_kicks[board.run.kick_number] = ""
	board._special_banner = 2.0
	board.force_weather(RunLogic.CLEAR)
	board.too_weak_age = -1.0
	board.run.give(Loadout.NO_HUDDLE)
	board.logic.phase = KickLogic.Phase.AIMING
	board.run.phase = RunLogic.Phase.PLAYING
	board._arm_boss_twist()
	board.logic.needle_angle = 90.0
	board.logic.fill_power = 0.0
	board.logic.needle = 0.0
	print("MTR2 clock ", board.clock_digit(), " seconds ", board.run.clock_seconds())
	if not await _capture("mtr2_kick_clock.png"):
		return false
	board.paused = true
	board._open_help()
	board.help_page = 0
	return await _capture("mtr2_help_demo.png")


func _ui4b_hide_art(hide: bool) -> void:
	var folder := ProjectSettings.globalize_path("res://art/ui/offer")
	var names: Array[String] = ["offer_card_equipment.png", "offer_card_perk.png", "offer_card_curse.png", "offer_card_bonus.png", "offer_card_hover.png", "offer_panel.png"]
	for file_name in names:
		var live := folder.path_join(file_name)
		var parked := live + ".hidden"
		if hide:
			DirAccess.rename_absolute(live, parked)
		else:
			DirAccess.rename_absolute(parked, live)
	if board._hud != null:
		board._hud.clear_offer_art()


func _capture_ui4b() -> bool:
	_ui4_boot()
	var cleats := _ui4_card(Loadout.PINPOINT, Loadout.CLEATS)
	var helmet := _ui4_card(Loadout.WIND_VISOR, Loadout.HELMET)
	var gloves := _ui4_card(Loadout.IRON_GRIP, Loadout.GLOVES)
	var perk := _ui4_card(Loadout.HERO_BALL, Loadout.PERK)
	var curse := _ui4_card(Loadout.ICED, Loadout.CURSE)
	var lucky := _ui4_card(Loadout.PINPOINT, Loadout.CLEATS, true)
	_ui4_show([cleats, helmet, gloves], "")
	if not await _capture("ui4b_offer_3_equipment.png"):
		return false
	_ui4_show([perk, curse, cleats], "")
	if not await _capture("ui4b_offer_mixed_perk_curse.png"):
		return false
	_ui4_show([cleats, helmet, gloves], "")
	board.set_offer_hover(1, true)
	if not await _capture("ui4b_offer_hover.png"):
		return false
	_ui4_show([lucky, perk, curse], "")
	if not await _capture("ui4b_offer_lucky.png"):
		return false
	_ui4_show([cleats], "")
	if not await _capture("ui4b_offer_1_card.png"):
		return false
	_ui4_show([cleats, perk], "")
	if not await _capture("ui4b_offer_2_cards.png"):
		return false
	_ui4_show([curse, _ui4_card(Loadout.SHANKY, Loadout.CURSE), _ui4_card(Loadout.HEAVY, Loadout.CURSE)], "forced")
	if not await _capture("ui4b_forced_curse.png"):
		return false
	_ui4_show([cleats, helmet, gloves], "ring")
	if not await _capture("ui4b_bonus_ring.png"):
		return false
	_ui4_show([cleats, helmet, gloves], "bomb")
	if not await _capture("ui4b_bomb_bonus.png"):
		return false
	_ui4_boot()
	var split := false
	for kick_number in range(1, 16):
		board.run.kick_number = kick_number
		board.load_current_kick()
		if not board.run.rung_blocked("long", board.logic) and board.run.rung_blocked("bomb", board.logic):
			split = true
			break
	print("UI4B rung kick ", board.run.kick_number, " split ", split)
	board.run.special_kicks[board.run.kick_number] = SpecialKicks.LONG_OR_SAFE
	board.run.awaiting_offer = false
	board.run.awaiting_rung = true
	board.run.rung_highlight = 0
	board.clear_offer_hover()
	if not await _capture("ui4b_long_or_safe.png"):
		return false
	_ui4_boot()
	board.run.give(Loadout.GEAR_MANAGER)
	_ui4_show([cleats, helmet, gloves], "")
	if not await _capture("ui4b_gear_manager.png"):
		return false
	_ui4_show([cleats, helmet, gloves], "")
	_ui4b_hide_art(true)
	if not await _capture("ui4b_fallback_no_art.png"):
		_ui4b_hide_art(false)
		return false
	_ui4b_hide_art(false)
	_ui4_show([cleats, helmet, gloves], "")
	DisplayServer.window_set_size(Vector2i(1920, 1080))
	await get_tree().process_frame
	await get_tree().process_frame
	var wide: bool = await _capture("ui4b_window_1920x1080.png")
	DisplayServer.window_set_size(Vector2i(1280, 720))
	return wide


func _bug1_click(index: int) -> bool:
	board.refresh_view()
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	if index < 0 or index >= board._hud.card_rects.size():
		print("BUG1 no card rect ", index, " of ", board._hud.card_rects.size())
		return false
	var rect: Rect2 = board._hud.card_rects[index]
	var at := rect.position + rect.size * 0.5
	if board._hud.card_index_at(at) != index:
		print("BUG1 click missed ", index, " at ", at)
		return false
	var event := InputEventMouseButton.new()
	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = true
	event.position = at
	event.global_position = at
	# Shot mode swallows input. Drop that gate for this one click so it
	# reaches the same _choose_card path a player click uses.
	var shots := bool(board._taking_pictures)
	board._taking_pictures = false
	board._unhandled_input(event)
	board._taking_pictures = shots
	return true


func _capture_bug1() -> bool:
	DisplayServer.window_set_size(Vector2i(1280, 720))
	_ui4_boot()
	board.run.give(Loadout.IRON_GRIP)
	var perk := _ui4_card(Loadout.HOT_STREAK, Loadout.PERK)
	var cleats := _ui4_card(Loadout.PINPOINT, Loadout.CLEATS)
	var helmet := _ui4_card(Loadout.WIND_VISOR, Loadout.HELMET)
	_ui4_show([perk, cleats, helmet], "")
	if not await _capture("bug1_pick_perk_before.png"):
		return false
	if not await _bug1_click(0):
		return false
	if board.run._perk_rank(Loadout.HOT_STREAK) <= 0:
		print("BUG1 perk click did not hold Hot Streak")
		return false
	if not await _capture("bug1_pick_perk_after.png"):
		return false
	var heavy := _ui4_card(Loadout.HEAVY, Loadout.CURSE)
	_ui4_show([heavy, _ui4_card(Loadout.SHANKY, Loadout.CURSE), _ui4_card(Loadout.ICED, Loadout.CURSE)], "forced")
	if not await _capture("bug1_pick_curse_before.png"):
		return false
	if not await _bug1_click(0):
		return false
	if not board.run.has_curse(Loadout.HEAVY):
		print("BUG1 curse click did not hold Heavy Ball")
		return false
	if not await _capture("bug1_pick_curse_after.png"):
		return false
	board.run.awaiting_offer = false
	board.run.forced_offer_live = false
	board.clear_offer_hover()
	print("BUG1 both rail ", board.run.owned_labels())
	if not await _capture("bug1_both_held.png"):
		return false
	_ui4_boot()
	board.run.give(Loadout.GEAR_MANAGER)
	board.run.give(Loadout.IRON_GRIP)
	var second := {"id": Loadout.REPLAY_GLOVES, "slot": Loadout.GLOVES, "kind": Loadout.EQUIPMENT, "rank": 1, "gm_second": true}
	_ui4_show([second], "")
	if not await _bug1_click(0):
		return false
	if not await _capture("bug1_gm_second_gloves.png"):
		return false
	print("BUG1 rail gloves ", board.run.gloves_id, " ", board.run.gloves2_id, " perks ", board.run.perks, " curses ", board.run.curse_ids)
	return board.run.gloves2_id == Loadout.REPLAY_GLOVES and board.run.gloves_id == Loadout.IRON_GRIP


func _end_boot() -> void:
	_ui4_boot()
	board.run.special_kicks[board.run.kick_number] = ""
	board.run.awaiting_rung = false
	board.run.awaiting_offer = false
	board.run.awaiting_mulligan = false
	board.paused = false
	board.selecting = false
	board.showing_records = false
	board.too_weak_age = -1.0
	board.end_choice = 0
	board.end_age = 1.0


func _end_fill(gear: bool, full: bool) -> void:
	board.run.cleats_id = ""
	board.run.cleats2_id = ""
	board.run.helmet_id = ""
	board.run.helmet2_id = ""
	board.run.gloves_id = ""
	board.run.gloves2_id = ""
	board.run.perks = []
	board.run.curse_ids = []
	if not gear and not full:
		return
	if full:
		board.run.cleats_id = Loadout.CANNON
		board.run.cleats_rank = 6
		board.run.cleats2_id = Loadout.PINPOINT
		board.run.cleats2_rank = 2
		board.run.helmet_id = Loadout.WIND_VISOR
		board.run.helmet_rank = 3
		board.run.helmet2_id = Loadout.SCOUT_LID
		board.run.helmet2_rank = 1
		board.run.gloves_id = Loadout.IRON_GRIP
		board.run.gloves_rank = 4
		board.run.gloves2_id = Loadout.REPLAY_GLOVES
		board.run.gloves2_rank = 1
		board.run.perks = [{"id": Loadout.HOT_STREAK, "rank": 3}, {"id": Loadout.HERO_BALL, "rank": 1}]
		board.run.curse_ids = [Loadout.ICED, Loadout.HEAVY]
		return
	board.run.cleats_id = Loadout.CANNON
	board.run.cleats_rank = 1
	board.run.helmet_id = Loadout.WIND_VISOR
	board.run.helmet_rank = 1
	board.run.gloves_id = Loadout.IRON_GRIP
	board.run.gloves_rank = 1
	board.run.perks = [{"id": Loadout.HOT_STREAK, "rank": 1}, {"id": Loadout.HERO_BALL, "rank": 1}]
	board.run.curse_ids = [Loadout.ICED]


func _end_show(phase: int, kick_number: int, reason: String) -> void:
	board.run.phase = phase
	board.run.kick_number = kick_number
	board.run.special_kicks[kick_number] = ""
	board.run.awaiting_rung = false
	board.run.end_reason = reason
	board.run.score = 1840
	board.run.kicks_made = 6
	board.run.balls_kicked = 9
	board.run.longest_make = 58.0
	board.run.cash_earned = 14
	board.front.screen = FrontEnd.Screen.PLAY
	board.end_choice = 0
	board.end_age = 1.0


func _tr3a_earn(ids: Array) -> void:
	for id in ids:
		SaveData.try_trophy(str(id))


func _tr3a_hide_closer(hide: bool) -> void:
	var live := ProjectSettings.globalize_path("res://art/trophies/closer.png")
	var parked := live + ".hidden"
	if hide:
		DirAccess.rename_absolute(live, parked)
	else:
		DirAccess.rename_absolute(parked, live)
	if board._hud != null:
		board._hud.clear_trophy_art()


func _capture_tr3a() -> bool:
	SaveData.file_path = "user://tr3a_shot.cfg"
	SaveData.reset_save()
	_tr3a_earn(["extra_point", "record_breaker", "closer", "bullseye_collector", "halftime_show"])
	_tr2_room(0)
	if not await _capture("tr3a_room_p1_mixed.png"):
		return false
	var mixed := Image.load_from_file(shot_dir.path_join("tr3a_room_p1_mixed.png"))
	var row := mixed.get_region(Rect2i(48, 504, 1180, 92))
	row.resize(1180 * 3, 92 * 3, Image.INTERPOLATE_NEAREST)
	var zoom_err: Error = row.save_png(shot_dir.path_join("tr3a_room_p1_row1_x3.png"))
	if zoom_err != OK:
		print("FAILED to save the zoomed row")
		return false
	print("Saved ", shot_dir.path_join("tr3a_room_p1_row1_x3.png"), " ", row.get_width(), "x", row.get_height())
	SaveData.reset_save()
	for id in SaveData.TROPHY_IDS:
		SaveData.trophies[id] = true
	_tr2_room(0)
	if not await _capture("tr3a_room_p1_all_earned.png"):
		return false
	SaveData.reset_save()
	_tr2_room(0)
	if not await _capture("tr3a_room_p1_all_locked.png"):
		return false
	SaveData.reset_save()
	_tr3a_earn(["extra_point", "record_breaker", "closer", "bullseye_collector", "halftime_show"])
	_tr3a_hide_closer(true)
	_tr2_room(0)
	var fallback := await _capture("tr3a_room_p1_fallback_closer.png")
	_tr3a_hide_closer(false)
	if not fallback:
		return false
	_tr2_room(1)
	if not await _capture("tr3a_room_p2_unchanged.png"):
		return false
	SaveData.record_high_score("standard", {"score": 420, "kicker_id": Kickers.WALK_ON, "tad": 2, "kick": 6, "result": "lose"})
	SaveData.record_high_score("standard", {"score": 260, "kicker_id": Kickers.GARY, "tad": 0, "kick": 4, "result": "lose"})
	SaveData.record_high_score("endless", {"score": 180, "kicker_id": Kickers.WILLOW, "tad": 3, "kick": 15, "result": "lose"})
	_tr2_room(4)
	var saved := await _capture("tr3a_room_p5_high_scores.png")
	SaveData.file_path = "user://save.cfg"
	SaveData.load_file()
	return saved


func _amb1_kick(weather: String) -> void:
	board.paused = false
	board.selecting = false
	board.showing_records = false
	board.front.screen = FrontEnd.Screen.PLAY
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.special_kicks[board.run.kick_number] = ""
	board.run.awaiting_rung = false
	board.logic.phase = KickLogic.Phase.AIMING
	board.set_wind(0.0, 0.0)
	board.force_weather(weather)


func _amb2b_place(distance: float, az: float, anim: float, weather: String, banner: int) -> void:
	board.paused = false
	board.selecting = false
	board.showing_records = false
	board.front.screen = FrontEnd.Screen.PLAY
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.special_kicks[board.run.kick_number] = ""
	board.run.awaiting_rung = false
	board.run.awaiting_offer = false
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.kick_distance = distance
	board._ensure_field(distance)
	board.force_weather(weather)
	board.skyflyer.flying = false
	board.skyflyer.plane_flying = true
	board.skyflyer.plane_az_deg = az
	board.skyflyer.plane_anim_time = anim
	board.skyflyer.banner_id = banner
	board.run.phase = RunLogic.Phase.PLAYING
	board._place_camera()


func _capture_amb2b() -> bool:
	SaveData.file_path = "user://amb2b_shot.cfg"
	SaveData.reset_save()
	_amb2b_place(35.0, -22.0, 0.2, RunLogic.CLEAR, 0)
	if not await _capture("amb2b_35_clear.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2b_place(200.0, -2.0, 0.2, RunLogic.CLEAR, 1)
	if not await _capture("amb2b_200_clear.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2b_place(500.0, 0.0, 0.2, RunLogic.CLEAR, 2)
	if not await _capture("amb2b_500_clear.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	var strips: Array[Image] = []
	for banner in 3:
		_amb2b_place(200.0, -2.0, 0.2, RunLogic.CLEAR, banner)
		if not await _capture("amb2b_200_banner_%d.png" % banner):
			SaveData.file_path = "user://save.cfg"
			SaveData.load_file()
			return false
		strips.append(Image.load_from_file(shot_dir.path_join("amb2b_200_banner_%d.png" % banner)))
	var stack := Image.create(1280, 2160, false, Image.FORMAT_RGBA8)
	for index in strips.size():
		stack.blit_rect(strips[index], Rect2i(0, 0, 1280, 720), Vector2i(0, index * 720))
	var stack_err: Error = stack.save_png(shot_dir.path_join("amb2b_200_banners.png"))
	if stack_err != OK:
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	print("Saved ", shot_dir.path_join("amb2b_200_banners.png"), " ", stack.get_width(), "x", stack.get_height())
	_amb2b_place(200.0, -2.0, 0.0, RunLogic.CLEAR, 0)
	if not await _capture("amb2b_200_frame0.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2b_place(200.0, -2.0, 0.3, RunLogic.CLEAR, 0)
	if not await _capture("amb2b_200_frame_half.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	var early := Image.load_from_file(shot_dir.path_join("amb2b_200_frame0.png"))
	var late := Image.load_from_file(shot_dir.path_join("amb2b_200_frame_half.png"))
	var pair := Image.create(2560, 720, false, Image.FORMAT_RGBA8)
	pair.blit_rect(early, Rect2i(0, 0, 1280, 720), Vector2i(0, 0))
	pair.blit_rect(late, Rect2i(0, 0, 1280, 720), Vector2i(1280, 0))
	var pair_err: Error = pair.save_png(shot_dir.path_join("amb2b_200_frames.png"))
	if pair_err != OK:
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	print("Saved ", shot_dir.path_join("amb2b_200_frames.png"), " ", pair.get_width(), "x", pair.get_height())
	_amb2b_place(200.0, -2.0, 0.2, RunLogic.RAIN, 1)
	if not await _capture("amb2b_200_rain_hidden.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2b_place(200.0, -2.0, 0.2, RunLogic.SNOW, 1)
	if not await _capture("amb2b_200_snow_hidden.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2b_place(200.0, -2.0, 0.2, RunLogic.MUD, 1)
	if not await _capture("amb2b_200_mud.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2b_place(200.0, -2.0, 0.2, RunLogic.LIGHTS, 2)
	board.skyflyer.flying = false
	board.skyflyer.plane_flying = true
	board._place_world()
	board._place_camera()
	if not await _capture("amb2b_200_dusk.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2b_place(200.0, -2.0, 0.2, RunLogic.CLEAR, 0)
	board.skyflyer.flying = true
	board.skyflyer.az_deg = -4.0
	board.skyflyer.plane_flying = true
	board.skyflyer.plane_az_deg = 2.0
	board._place_camera()
	if not await _capture("amb2b_200_blimp_priority.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2b_place(200.0, -2.0, 0.2, RunLogic.CLEAR, 1)
	board.cam_started = true
	board.cam_skipped = false
	board.logic.phase = KickLogic.Phase.FLIGHT
	board.logic.flight_elapsed = 0.8
	board.logic.flight_duration = 2.2
	board.logic.ball_forward_yards = 90.0
	Settings.ball_cam = true
	board.skyflyer.flying = false
	board.skyflyer.plane_flying = true
	board._place_world()
	board._place_camera()
	var saved := await _capture("amb2b_flight_chase.png")
	SaveData.file_path = "user://save.cfg"
	SaveData.load_file()
	return saved


func _amb2a_place(distance: float, az: float, anim: float, weather: String) -> void:
	board.paused = false
	board.selecting = false
	board.showing_records = false
	board.front.screen = FrontEnd.Screen.PLAY
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.confirm_kicker()
	board.run.special_kicks[board.run.kick_number] = ""
	board.run.awaiting_rung = false
	board.run.awaiting_offer = false
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.kick_distance = distance
	board._ensure_field(distance)
	board.force_weather(weather)
	board.skyflyer.flying = true
	board.skyflyer.az_deg = az
	board.skyflyer.anim_time = anim
	board._place_camera()


func _capture_amb2a() -> bool:
	SaveData.file_path = "user://amb2a_shot.cfg"
	SaveData.reset_save()
	_amb2a_place(35.0, -25.0, 1.0, RunLogic.CLEAR)
	if not await _capture("amb2a_35_clear.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2a_place(200.0, -15.0, 1.0, RunLogic.CLEAR)
	if not await _capture("amb2a_200_clear.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2a_place(500.0, -10.0, 1.0, RunLogic.CLEAR)
	if not await _capture("amb2a_500_clear.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2a_place(200.0, -15.0, 0.0, RunLogic.CLEAR)
	if not await _capture("amb2a_200_frame0.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	var half := float(SkyFlyer.BLIMP_FRAME_COUNT) / SkyFlyer.BLIMP_FPS * 0.5
	_amb2a_place(200.0, -15.0, half, RunLogic.CLEAR)
	if not await _capture("amb2a_200_frame_half.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	var early := Image.load_from_file(shot_dir.path_join("amb2a_200_frame0.png"))
	var late := Image.load_from_file(shot_dir.path_join("amb2a_200_frame_half.png"))
	var pair := Image.create(2560, 720, false, Image.FORMAT_RGBA8)
	pair.blit_rect(early, Rect2i(0, 0, 1280, 720), Vector2i(0, 0))
	pair.blit_rect(late, Rect2i(0, 0, 1280, 720), Vector2i(1280, 0))
	var pair_err: Error = pair.save_png(shot_dir.path_join("amb2a_200_frames.png"))
	if pair_err != OK:
		print("FAILED to save the frame pair")
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	print("Saved ", shot_dir.path_join("amb2a_200_frames.png"), " ", pair.get_width(), "x", pair.get_height())
	_amb2a_place(200.0, -15.0, 1.0, RunLogic.RAIN)
	if not await _capture("amb2a_200_rain_hidden.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2a_place(200.0, -15.0, 1.0, RunLogic.SNOW)
	if not await _capture("amb2a_200_snow_hidden.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2a_place(200.0, -15.0, 1.0, RunLogic.MUD)
	if not await _capture("amb2a_200_mud.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2a_place(200.0, -15.0, 1.0, RunLogic.LIGHTS)
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.awaiting_offer = false
	board.run.awaiting_shop = false
	board._place_world()
	board.skyflyer.flying = true
	board.skyflyer.az_deg = -15.0
	board._place_camera()
	if not await _capture("amb2a_200_dusk.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb2a_place(200.0, -15.0, 1.0, RunLogic.CLEAR)
	board.cam_started = true
	board.cam_skipped = false
	board.logic.phase = KickLogic.Phase.FLIGHT
	board.logic.flight_elapsed = 0.8
	board.logic.flight_duration = 2.2
	board.logic.ball_forward_yards = 90.0
	Settings.ball_cam = true
	board._place_world()
	board.skyflyer.flying = true
	board.skyflyer.az_deg = -15.0
	board._place_camera()
	var saved := await _capture("amb2a_flight_chase.png")
	SaveData.file_path = "user://save.cfg"
	SaveData.load_file()
	return saved


func _capture_amb1() -> bool:
	SaveData.file_path = "user://amb1_shot.cfg"
	SaveData.reset_save()
	_amb1_kick(RunLogic.CLEAR)
	if not await _capture("amb1_clear.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb1_kick(RunLogic.RAIN)
	if not await _capture("amb1_rain.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb1_kick(RunLogic.MONSOON)
	if not await _capture("amb1_monsoon.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb1_kick(RunLogic.SNOW)
	if not await _capture("amb1_snow.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb1_kick(RunLogic.ICED)
	if not await _capture("amb1_iced.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb1_kick(RunLogic.MUD)
	if not await _capture("amb1_mud.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb1_kick(RunLogic.BIG_GAME)
	if not await _capture("amb1_big_game.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	_amb1_kick(RunLogic.CLEAR)
	board.set_wind(12.0, 90.0)
	board.refresh_view()
	var saved := await _capture("amb1_wind.png")
	SaveData.file_path = "user://save.cfg"
	SaveData.load_file()
	return saved


func _capture_tr3b() -> bool:
	SaveData.file_path = "user://tr3b_shot.cfg"
	SaveData.reset_save()
	for id in SaveData.TROPHY_IDS:
		SaveData.trophies[id] = true
	var earned_page3 := ""
	for page in 4:
		_tr2_room(page)
		if not await _capture("tr3b_room_p%d_all_earned.png" % (page + 1)):
			SaveData.file_path = "user://save.cfg"
			SaveData.load_file()
			return false
		if page == 2:
			earned_page3 = shot_dir.path_join("tr3b_room_p3_all_earned.png")
	var page3 := Image.load_from_file(earned_page3)
	var no_frills := page3.get_region(Rect2i(648, 504, 280, 92))
	no_frills.resize(280 * 3, 92 * 3, Image.INTERPOLATE_NEAREST)
	var no_frills_err: Error = no_frills.save_png(shot_dir.path_join("tr3b_room_p3_no_frills_x3.png"))
	if no_frills_err != OK:
		print("FAILED to save the No Frills tile")
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	print("Saved ", shot_dir.path_join("tr3b_room_p3_no_frills_x3.png"), " ", no_frills.get_width(), "x", no_frills.get_height())
	SaveData.reset_save()
	for page in 4:
		_tr2_room(page)
		if not await _capture("tr3b_room_p%d_all_locked.png" % (page + 1)):
			SaveData.file_path = "user://save.cfg"
			SaveData.load_file()
			return false
	SaveData.reset_save()
	_tr3a_earn(["extra_point", "record_breaker", "closer", "bullseye_collector", "halftime_show"])
	_tr2_room(0)
	if not await _capture("tr3b_room_p1_mixed.png"):
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	var mixed := Image.load_from_file(shot_dir.path_join("tr3b_room_p1_mixed.png"))
	var row := mixed.get_region(Rect2i(48, 504, 1180, 92))
	row.resize(1180 * 3, 92 * 3, Image.INTERPOLATE_NEAREST)
	var zoom_err: Error = row.save_png(shot_dir.path_join("tr3b_room_p1_row1_x3.png"))
	if zoom_err != OK:
		print("FAILED to save the zoomed row")
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	print("Saved ", shot_dir.path_join("tr3b_room_p1_row1_x3.png"), " ", row.get_width(), "x", row.get_height())
	_tr3a_hide_closer(true)
	_tr2_room(0)
	var fallback := await _capture("tr3b_room_p1_fallback_closer.png")
	_tr3a_hide_closer(false)
	if not fallback:
		SaveData.file_path = "user://save.cfg"
		SaveData.load_file()
		return false
	SaveData.record_high_score("standard", {"score": 420, "kicker_id": Kickers.WALK_ON, "tad": 2, "kick": 6, "result": "lose"})
	SaveData.record_high_score("standard", {"score": 260, "kicker_id": Kickers.GARY, "tad": 0, "kick": 4, "result": "lose"})
	SaveData.record_high_score("endless", {"score": 180, "kicker_id": Kickers.WILLOW, "tad": 3, "kick": 15, "result": "lose"})
	_tr2_room(4)
	var saved := await _capture("tr3b_room_p5_high_scores.png")
	SaveData.file_path = "user://save.cfg"
	SaveData.load_file()
	return saved


func _lb1_row(score: int, kicker: String, tad: int, kick: int, result: String) -> Dictionary:
	return {"score": score, "kicker_id": kicker, "tad": tad, "kick": kick, "result": result}


func _lb1_show_board() -> void:
	board.paused = false
	board.selecting = false
	board.showing_records = false
	board.front.screen = FrontEnd.Screen.RECORDS
	board.front.gate = ""
	board.records_page = board._hud.high_score_page()


func _lb1_end(score: int, mode: String, kick: int) -> void:
	_tr1_play()
	board.run.run_mode = mode
	board.run.kicker_id = Kickers.WALK_ON
	board.run.score = score
	board.run.kick_number = kick
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.awaiting_rung = false
	board.run.awaiting_offer = false
	board.run.awaiting_mulligan = false
	board.run.special_kicks[kick] = ""
	board.too_weak_age = -1.0
	board.run.end_too_weak()
	board.run.special_kicks[kick] = ""
	board.run.special_for_kick()
	board.end_age = 1.0
	board.end_choice = 0
	board.showing_records = false
	board.selecting = false
	board.front.screen = FrontEnd.Screen.PLAY
	board.logic.phase = KickLogic.Phase.AIMING


func _capture_lb1() -> bool:
	SaveData.file_path = "user://lb1_shot.cfg"
	SaveData.reset_save()
	_lb1_show_board()
	if not await _capture("lb1_board_empty.png"):
		return false
	var standard_rows: Array = [
		_lb1_row(9000, Kickers.PHIL, 10, 10, "win"),
		_lb1_row(7000, Kickers.BIG_BRUCE, 0, 10, "win"),
		_lb1_row(7000, Kickers.GARY, 4, 8, "lose"),
		_lb1_row(6400, Kickers.WILLOW, 2, 7, "lose"),
		_lb1_row(5100, Kickers.COLE, 6, 6, "lose"),
		_lb1_row(4200, Kickers.VEX, 1, 5, "lose"),
		_lb1_row(3000, Kickers.CARLOS, 8, 4, "lose"),
		_lb1_row(2200, Kickers.WALK_ON, 3, 3, "lose"),
		_lb1_row(1100, Kickers.PHIL, 0, 2, "lose"),
		_lb1_row(400, Kickers.BIG_BRUCE, 9, 1, "lose"),
	]
	for row in standard_rows:
		SaveData.record_high_score("standard", row)
	var endless_rows: Array = [
		_lb1_row(12345678, Kickers.CARLOS, 4, 80, "lose"),
		_lb1_row(900000, Kickers.WILLOW, 2, 100, "far"),
		_lb1_row(800000, Kickers.PHIL, 10, 60, "lose"),
		_lb1_row(700000, Kickers.GARY, 1, 40, "lose"),
		_lb1_row(600000, Kickers.VEX, 0, 30, "lose"),
		_lb1_row(500000, Kickers.COLE, 3, 20, "lose"),
		_lb1_row(400000, Kickers.WALK_ON, 5, 15, "lose"),
		_lb1_row(300000, Kickers.BIG_BRUCE, 6, 12, "lose"),
		_lb1_row(200000, Kickers.PHIL, 7, 9, "lose"),
		_lb1_row(100000, Kickers.CARLOS, 8, 6, "lose"),
	]
	for row in endless_rows:
		SaveData.record_high_score("endless", row)
	_lb1_show_board()
	if not await _capture("lb1_board_full.png"):
		return false
	SaveData.reset_save()
	SaveData.record_high_score("standard", _lb1_row(300, Kickers.WALK_ON, 1, 4, "lose"))
	SaveData.record_high_score("standard", _lb1_row(180, Kickers.GARY, 0, 3, "lose"))
	SaveData.record_high_score("standard", _lb1_row(90, Kickers.WILLOW, 2, 2, "lose"))
	SaveData.record_high_score("endless", _lb1_row(450, Kickers.VEX, 9, 11, "lose"))
	_lb1_show_board()
	if not await _capture("lb1_board_partial.png"):
		return false
	SaveData.reset_save()
	SaveData.record_high_score("standard", _lb1_row(500, Kickers.BIG_BRUCE, 0, 8, "lose"))
	SaveData.record_high_score("standard", _lb1_row(400, Kickers.GARY, 2, 6, "lose"))
	SaveData.best_score = 9000
	_lb1_end(300, "standard", 6)
	print("LB1 rank3 ", board.run.board_rank, " best ", board.run.new_record_score)
	if not await _capture("lb1_end_rank3.png"):
		return false
	_tr2_press(KEY_T)
	print("LB1 from end page ", board.records_page, " showing ", board.showing_records)
	if not await _capture("lb1_board_from_end.png"):
		return false
	SaveData.reset_save()
	_lb1_end(120, "standard", 4)
	print("LB1 new best ", board.run.new_record_score, " rank ", board.run.board_rank)
	if not await _capture("lb1_end_new_best.png"):
		return false
	SaveData.reset_save()
	for _n in 10:
		SaveData.record_high_score("standard", _lb1_row(999999, Kickers.WALK_ON, 0, 1, "lose"))
	SaveData.best_score = 999999
	_lb1_end(10, "standard", 2)
	print("LB1 no place rank ", board.run.board_rank, " best ", board.run.new_record_score)
	if not await _capture("lb1_end_no_place.png"):
		return false
	SaveData.reset_save()
	_lb1_end(80, "endless", 20)
	print("LB1 endless rank ", board.run.board_rank, " mode ", board.run.run_mode)
	_tr2_press(KEY_T)
	if not await _capture("lb1_board_from_end_endless.png"):
		return false
	SaveData.reset_save()
	board.paused = false
	board.selecting = false
	board.showing_records = false
	board.front.screen = FrontEnd.Screen.RECORDS
	board.records_page = 0
	if not await _capture("lb1_room_p1_header.png"):
		return false
	var old := ConfigFile.new()
	old.set_value("meta", "version", 1)
	old.set_value("lifetime", "best_score", 900)
	old.set_value("lifetime", "runs", 7)
	old.set_value("trophies", "extra_point", true)
	old.set_value("trophies", "season_complete", true)
	old.save(SaveData.file_path)
	SaveData.load_file()
	_lb1_show_board()
	if not await _capture("lb1_board_old_save.png"):
		return false
	board.records_page = 0
	board.front.screen = FrontEnd.Screen.RECORDS
	if not await _capture("lb1_old_save_p1.png"):
		return false
	_ui6_hide_panel(true)
	_lb1_show_board()
	var metal := await _capture("lb1_board_fallback_metal.png")
	_ui6_hide_panel(false)
	SaveData.file_path = "user://save.cfg"
	SaveData.load_file()
	return metal


func _tr2_key(code: Key) -> InputEventKey:
	var event := InputEventKey.new()
	event.keycode = code
	event.pressed = true
	event.echo = false
	return event


func _tr2_press(code: Key) -> void:
	var was: bool = bool(board._taking_pictures)
	board._taking_pictures = false
	board._unhandled_input(_tr2_key(code))
	board._taking_pictures = was


func _tr2_room(page: int) -> void:
	board.paused = false
	board.selecting = false
	board.showing_records = false
	board.front.screen = FrontEnd.Screen.RECORDS
	board.front.gate = ""
	board.records_page = page


func _tr2_old_fixture() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("meta", "version", 1)
	cfg.set_value("lifetime", "runs", 3)
	cfg.set_value("lifetime", "wins", 0)
	cfg.set_value("lifetime", "middles", 0)
	for id in ["extra_point", "record_breaker", "season_complete", "closer", "hot_hand", "bullseye_collector"]:
		cfg.set_value("trophies", id, true)
	cfg.set_value("trophies", "fifty_club", true)
	cfg.set_value("kicker_walk_on", "wins", 1)
	cfg.save(SaveData.file_path)


func _capture_tr2() -> bool:
	SaveData.file_path = "user://tr2_shot.cfg"
	SaveData.reset_save()
	_tr2_room(0)
	if not await _capture("tr2_room_fresh_p1.png"):
		return false
	_tr2_room(3)
	if not await _capture("tr2_room_fresh_p4.png"):
		return false
	_tr2_old_fixture()
	SaveData.load_file()
	for page in 4:
		_tr2_room(page)
		if not await _capture("tr2_room_old_save_p%d.png" % (page + 1)):
			return false
	SaveData.reset_save()
	for id in SaveData.TROPHY_IDS:
		SaveData.trophies[id] = true
	_tr2_room(2)
	if not await _capture("tr2_room_all_p3.png"):
		return false
	SaveData.reset_save()
	_tr1_play()
	board.run.phase = RunLogic.Phase.GAME_OVER
	board.run.attempts = 0
	board.end_age = 1.0
	board.front.screen = FrontEnd.Screen.PLAY
	board.showing_records = false
	_tr2_press(KEY_T)
	_tr2_press(KEY_RIGHT)
	if not await _capture("tr2_room_from_end_screen_p2.png"):
		return false
	SaveData.fresh_unlocks.clear()
	board.open_select()
	_tr2_press(KEY_T)
	_tr2_press(KEY_RIGHT)
	if not await _capture("tr2_room_from_select_p2.png"):
		return false
	SaveData.reset_save()
	_tr1_play()
	board.run.attempts = 5
	for _step in 3:
		board.run.special_kicks[board.run.kick_number] = ""
		board.run.resolve_kick("GOOD", 0.0, false)
		board.run.go_to_next_kick()
	board.run.resolve_kick("GOOD", 0.0, false)
	board.logic.kick_distance = board.run.distance_yards()
	board.logic.phase = KickLogic.Phase.AIMING
	print("TR2 on fire banner ", board.run.trophy_name, " kick ", board.run.kick_number)
	if not await _capture("tr2_banner_on_fire.png"):
		return false
	SaveData.reset_save()
	board.run.start_with_kicker(Kickers.PHIL)
	board.front.screen = FrontEnd.Screen.PLAY
	board.selecting = false
	board.showing_records = false
	board.run.attempts = 5
	for _step in 3:
		board.run.belt[0] = Vitamins.PROTEIN
		if not board.run.use_belt(0):
			print("TR2 Phil could not arm a vitamin")
			return false
		board.run.special_kicks[board.run.kick_number] = ""
		board.run.resolve_kick("GOOD", 0.0, false)
		if board.run.gelcap_makes < 3:
			board.run.go_to_next_kick()
	board.logic.kick_distance = board.run.distance_yards()
	board.logic.phase = KickLogic.Phase.AIMING
	print("TR2 house call banner ", board.run.trophy_name, " gel ", board.run.gelcap_makes)
	if not await _capture("tr2_banner_house_call.png"):
		return false
	SaveData.reset_save()
	_tr1_play()
	board.run.open_tad(10)
	board.run.kick_number = 10
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.is_first_ball = true
	board.run.attempts = 5
	board.run.special_kicks[10] = ""
	board.run.resolve_kick("GOOD", 0.0, false)
	board.logic.kick_distance = board.run.distance_yards()
	board.logic.phase = KickLogic.Phase.RESULT
	print("TR2 ladder banner ", board.run.trophy_name)
	if not await _capture("tr2_banner_top_of_the_ladder.png"):
		return false
	SaveData.reset_save()
	SaveData.runs = 4
	_tr1_play()
	board.run.attempts = 1
	board.run.special_kicks[1] = ""
	board.run.resolve_kick("SHORT", 2.0, false)
	board.end_age = 1.0
	print("TR2 rookie banner ", board.run.trophy_name, " runs ", SaveData.runs, " phase ", board.run.phase)
	if not await _capture("tr2_banner_rookie_game_over.png"):
		return false
	SaveData.reset_save()
	_tr1_play()
	board.run.run_mode = "endless"
	board.run.kick_number = 100
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.attempts = 5
	board.run.special_kicks[100] = ""
	board.run.resolve_kick("GOOD", 0.0, false)
	board.logic.kick_distance = board.run.distance_yards()
	board.logic.phase = KickLogic.Phase.RESULT
	print("TR2 far banner ", board.run.trophy_name, " phase ", board.run.phase)
	var saved := await _capture("tr2_banner_far_enough.png")
	SaveData.file_path = "user://save.cfg"
	SaveData.load_file()
	return saved


func _tr1_fixture(perfect: bool) -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("meta", "version", 1)
	cfg.set_value("lifetime", "runs", 0)
	cfg.set_value("lifetime", "wins", 0)
	cfg.set_value("lifetime", "longest_make", 0)
	cfg.set_value("lifetime", "best_score", 0)
	cfg.set_value("lifetime", "makes", 0)
	cfg.set_value("lifetime", "attempts", 0)
	cfg.set_value("lifetime", "middles", 37)
	cfg.set_value("lifetime", "last_end", "")
	cfg.set_value("trophies", "extra_point", true)
	cfg.set_value("trophies", "fifty_club", true)
	cfg.set_value("trophies", "sixty_club", true)
	cfg.set_value("trophies", "record_breaker", false)
	cfg.set_value("trophies", "perfect_quarter", perfect)
	cfg.set_value("trophies", "hot_hand", true)
	cfg.set_value("trophies", "season_complete", true)
	cfg.set_value("trophies", "bullseye_collector", false)
	cfg.save(SaveData.file_path)


func _tr1_room() -> void:
	board.paused = false
	board.selecting = false
	board.front.screen = FrontEnd.Screen.RECORDS
	board.showing_records = true
	board.front.gate = ""


func _tr1_play() -> void:
	_ui4_boot()
	board.paused = false
	board.selecting = false
	board.showing_records = false
	board.too_weak_age = -1.0
	board.run.awaiting_offer = false
	board.run.awaiting_rung = false
	board.run.awaiting_mulligan = false
	board.run.unlock_toast = ""


func _capture_tr1() -> bool:
	SaveData.file_path = "user://tr1_shot.cfg"
	SaveData.reset_save()
	_tr1_room()
	if not await _capture("tr1_room_fresh.png"):
		return false
	_tr1_fixture(true)
	SaveData.load_file()
	_tr1_room()
	if not await _capture("tr1_room_old_save.png"):
		return false
	SaveData.reset_save()
	for id in SaveData.TROPHY_IDS:
		SaveData.trophies[id] = true
	_tr1_room()
	if not await _capture("tr1_room_all.png"):
		return false
	_tr1_fixture(true)
	SaveData.load_file()
	board.showing_records = false
	board.selecting = false
	board.paused = false
	board.front.screen = FrontEnd.Screen.MAIN
	board.front.gate = ""
	board.front.menu_index = 1
	if not await _capture("tr1_menu_endless_old_save.png"):
		return false
	SaveData.reset_save()
	_tr1_play()
	board.run.special_kicks[1] = ""
	board.run.resolve_kick("GOOD", 0.0, false)
	board.logic.kick_distance = board.run.distance_yards()
	board.logic.phase = KickLogic.Phase.AIMING
	if not await _capture("tr1_banner_extra_point.png"):
		return false
	SaveData.reset_save()
	_tr1_play()
	for n in range(6, 10):
		board.run.clean_makes[n] = true
	board.run.kick_number = 10
	board.run.is_first_ball = true
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.attempts = 5
	board.run.special_kicks[10] = ""
	SaveData.trophies["no_frills"] = true
	board.run.resolve_kick("GOOD", 0.0, false)
	board.logic.kick_distance = board.run.distance_yards()
	board.logic.phase = KickLogic.Phase.RESULT
	print("TR1 closer toast ", board.run.unlock_toast, " banner ", board.run.trophy_name)
	if not await _capture("tr1_banner_closer.png"):
		return false
	SaveData.reset_save()
	_tr1_play()
	board.run.kick_number = 8
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.is_first_ball = true
	board.run.attempts = 5
	board.run.special_kicks[8] = ""
	board.run.resolve_kick("SHORT", 2.0, false)
	board.run.begin_retry()
	board.run.resolve_kick("GOOD", 0.0, false)
	for n in [6, 7, 9]:
		board.run.clean_makes[n] = true
	board.run.kick_number = 10
	board.run.is_first_ball = true
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.attempts = 5
	board.run.special_kicks[10] = ""
	SaveData.trophies["no_frills"] = true
	board.run.resolve_kick("GOOD", 0.0, false)
	board.logic.kick_distance = board.run.distance_yards()
	board.logic.phase = KickLogic.Phase.RESULT
	print("TR1 walk off toast ", board.run.unlock_toast, " banner ", board.run.trophy_name, " closer ", SaveData.has_trophy("closer"))
	if not await _capture("tr1_banner_walk_off.png"):
		return false
	SaveData.reset_save()
	_tr1_play()
	board.run.run_mode = "endless"
	board.run.kick_number = 13
	board.run.streak = 12
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.is_first_ball = true
	board.run.attempts = 5
	board.run.special_kicks[13] = ""
	board.run.resolve_kick("GOOD", 0.0, false)
	board.logic.kick_distance = board.run.distance_yards()
	board.logic.phase = KickLogic.Phase.AIMING
	print("TR1 hot hand banner ", board.run.trophy_name, " streak ", board.run.streak)
	if not await _capture("tr1_banner_hot_hand.png"):
		return false
	SaveData.reset_save()
	_tr1_play()
	SaveData.middles = 249
	board.run.kick_number = 1
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.is_first_ball = true
	board.run.special_kicks[1] = ""
	board.run.resolve_kick("GOOD", 0.0, false, true)
	board.logic.kick_distance = board.run.distance_yards()
	board.logic.phase = KickLogic.Phase.AIMING
	print("TR1 bullseye banner ", board.run.trophy_name)
	var saved := await _capture("tr1_banner_bullseye.png")
	SaveData.file_path = "user://save.cfg"
	SaveData.load_file()
	return saved


func _capture_end() -> bool:
	_end_boot()
	_end_fill(true, false)
	_end_show(RunLogic.Phase.GAME_OVER, 7, "")
	if not await _capture("end_lose_attempts.png"):
		return false
	_end_boot()
	_end_show(RunLogic.Phase.GAME_OVER, 4, "too_weak")
	if not await _capture("end_lose_too_weak.png"):
		return false
	_end_boot()
	_end_fill(true, false)
	_end_show(RunLogic.Phase.GAME_OVER, 5, "")
	if not await _capture("end_lose_boss.png"):
		return false
	_end_boot()
	_end_fill(true, false)
	_end_show(RunLogic.Phase.WIN, 10, "")
	board.run.new_record_score = true
	board.run.new_record_long = true
	board.run.tad_toast = "TAD 1 UNLOCKED"
	board.run.kicks_made = 10
	board.run.balls_kicked = 10
	if not await _capture("end_win_standard.png"):
		return false
	_end_boot()
	board.run.run_mode = "endless"
	_end_show(RunLogic.Phase.FAR, 100, "")
	board.run.kicks_made = 100
	board.run.balls_kicked = 100
	board.run.longest_make = 1000.0
	if not await _capture("end_far_endless.png"):
		return false
	_end_boot()
	_end_fill(false, true)
	_end_show(RunLogic.Phase.WIN, 10, "")
	if not await _capture("end_full_loadout.png"):
		return false
	_end_boot()
	_end_show(RunLogic.Phase.GAME_OVER, 3, "")
	if not await _capture("end_no_gear.png"):
		return false
	_end_boot()
	_end_fill(true, false)
	_end_show(RunLogic.Phase.GAME_OVER, 7, "")
	board.end_age = 0.0
	if not await _capture("end_blocked.png"):
		return false
	board.end_age = 1.0
	board.end_choice = 1
	if not await _capture("end_main_menu_selected.png"):
		return false
	board.play_again()
	board.run.special_kicks[board.run.kick_number] = ""
	board.run.awaiting_rung = false
	if not await _capture("end_after_play_again.png"):
		return false
	_end_boot()
	board.run.kicker_id = Kickers.PHIL
	board.run.tad_level = 10
	_end_show(RunLogic.Phase.GAME_OVER, 7, "")
	if not await _capture("end_longest_kicker_tad10.png"):
		return false
	_end_boot()
	_end_fill(true, false)
	_end_show(RunLogic.Phase.GAME_OVER, 7, "")
	_ui6_hide_panel(true)
	var steel: bool = await _capture("end_fallback_metal.png")
	_ui6_hide_panel(false)
	if not steel:
		return false
	DisplayServer.window_set_size(Vector2i(1920, 1080))
	await get_tree().process_frame
	await get_tree().process_frame
	return await _capture("end_window_1920x1080.png")


func _ui6_hide_panel(hide: bool) -> void:
	var live := ProjectSettings.globalize_path("res://art/ui/offer/offer_panel.png")
	var parked := live + ".ui6hidden"
	if hide:
		DirAccess.rename_absolute(live, parked)
	else:
		DirAccess.rename_absolute(parked, live)
	if board._hud != null:
		board._hud.clear_offer_art()


func _ui6_longest() -> Array:
	var ranked: Array = []
	for id in Vitamins.ALL:
		var label := str(board._hud.belt_vitamin_label(str(id)))
		ranked.append({"id": str(id), "width": BitmapFonts.measure_px("ui", label, 9)})
	ranked.sort_custom(func(a, b): return int(a["width"]) > int(b["width"]))
	return [str(ranked[0]["id"]), str(ranked[1]["id"])]


func _ui6_boot() -> void:
	_ui4_boot()
	board.run.special_kicks[board.run.kick_number] = ""
	board.run.awaiting_rung = false
	board.run.awaiting_offer = false
	board._hud.hover_belt = -1


func _capture_ui6() -> bool:
	_ui6_boot()
	board.run.cash = 12
	if not await _capture("ui6_box_empty.png"):
		return false
	board.run.belt[0] = Vitamins.PROTEIN
	board.run.belt[1] = ""
	if not await _capture("ui6_box_one.png"):
		return false
	var longest := _ui6_longest()
	board.run.belt[0] = str(longest[0])
	board.run.belt[1] = str(longest[1])
	if not await _capture("ui6_box_two.png"):
		return false
	board.run.belt[0] = ""
	board.run.belt[1] = Vitamins.ZINC
	board.run.active_vitamins = {Vitamins.PROTEIN: 1}
	if not await _capture("ui6_box_active.png"):
		return false
	board.run.active_vitamins = {
		Vitamins.PROTEIN: 1,
		Vitamins.MAGNESIUM: 1,
		Vitamins.OMEGA: 1,
		Vitamins.ZINC: 1,
	}
	if not await _capture("ui6_box_active_many.png"):
		return false
	board.run.active_vitamins = {}
	_ui6_boot()
	board.run.give(Loadout.ALL_NATURAL)
	board.run.belt[0] = Vitamins.PROTEIN
	board.run.belt[1] = Vitamins.MAGNESIUM
	if not await _capture("ui6_locked_all_natural.png"):
		return false
	_ui6_boot()
	board.run.give(Loadout.SUDDEN_DEATH)
	board.run.belt[0] = Vitamins.ELECTROLYTE
	board.run.belt[1] = Vitamins.PROTEIN
	if not await _capture("ui6_locked_sudden_death.png"):
		return false
	_ui6_boot()
	board.run.belt[0] = Vitamins.PROTEIN
	board.run.belt[1] = Vitamins.ZINC
	board._hud.hover_belt = 0
	if not await _capture("ui6_hover_tip.png"):
		return false
	var tall_id := ""
	var tall_h := 0.0
	for info in Kickers.ALL:
		var plate: Rect2 = board._hud.kicker_plate_rect(str(info["id"]), false)
		if plate.size.y > tall_h:
			tall_h = plate.size.y
			tall_id = str(info["id"])
	board._hud.hover_belt = -1
	board.run.kicker_id = tall_id
	board.run.belt[0] = Vitamins.PROTEIN
	board.run.belt[1] = ""
	print("UI6 tall plate ", tall_id, " ", tall_h)
	if not await _capture("ui6_tall_plate.png"):
		return false
	_ui6_boot()
	board.run.belt[0] = Vitamins.PROTEIN
	_ui4_show([
		_ui4_card(Loadout.PINPOINT, Loadout.CLEATS),
		_ui4_card(Loadout.WIND_VISOR, Loadout.HELMET),
		_ui4_card(Loadout.IRON_GRIP, Loadout.GLOVES),
	], "")
	if not await _capture("ui6_pick_screen_3_cards.png"):
		return false
	_ui6_boot()
	board.run.belt[0] = Vitamins.PROTEIN
	_ui6_hide_panel(true)
	var steel: bool = await _capture("ui6_fallback_steel.png")
	_ui6_hide_panel(false)
	if not steel or board._hud.belt_frame != "steel":
		return false
	DisplayServer.window_set_size(Vector2i(1920, 1080))
	await get_tree().process_frame
	await get_tree().process_frame
	return await _capture("ui6_window_1920x1080.png")


func _capture_ui4() -> bool:
	_ui4_boot()
	var cleats := _ui4_card(Loadout.PINPOINT, Loadout.CLEATS)
	var helmet := _ui4_card(Loadout.WIND_VISOR, Loadout.HELMET)
	var gloves := _ui4_card(Loadout.IRON_GRIP, Loadout.GLOVES)
	var perk := _ui4_card(Loadout.HERO_BALL, Loadout.PERK)
	var curse := _ui4_card(Loadout.ICED, Loadout.CURSE)
	var lucky := _ui4_card(Loadout.PINPOINT, Loadout.CLEATS, true)
	_ui4_show([cleats, helmet, gloves], "")
	print("UI4 equipment")
	if not await _capture("ui4_offer_3_equipment.png"):
		return false
	_ui4_show([perk, curse, cleats], "")
	if not await _capture("ui4_offer_mixed_perk_curse.png"):
		return false
	_ui4_show([cleats, helmet, gloves], "")
	board.set_offer_hover(1, true)
	if not await _capture("ui4_offer_hover.png"):
		return false
	_ui4_show([lucky, perk, curse], "")
	if not await _capture("ui4_offer_lucky.png"):
		return false
	_ui4_show([cleats], "")
	if not await _capture("ui4_offer_1_card.png"):
		return false
	_ui4_show([cleats, perk], "")
	if not await _capture("ui4_offer_2_cards.png"):
		return false
	_ui4_show([curse, _ui4_card(Loadout.SHANKY, Loadout.CURSE), _ui4_card(Loadout.HEAVY, Loadout.CURSE)], "forced")
	if not await _capture("ui4_forced_curse.png"):
		return false
	_ui4_show([cleats, helmet, gloves], "ring")
	if not await _capture("ui4_bonus_ring.png"):
		return false
	_ui4_show([cleats, helmet, gloves], "bomb")
	if not await _capture("ui4_bomb_bonus.png"):
		return false
	_ui4_boot()
	var split := false
	for kick_number in range(1, 16):
		board.run.kick_number = kick_number
		board.load_current_kick()
		if not board.run.rung_blocked("long", board.logic) and board.run.rung_blocked("bomb", board.logic):
			split = true
			break
	print("UI4 rung kick ", board.run.kick_number, " split ", split)
	board.run.special_kicks[board.run.kick_number] = SpecialKicks.LONG_OR_SAFE
	board.run.awaiting_offer = false
	board.run.awaiting_rung = true
	board.run.rung_highlight = 0
	board.clear_offer_hover()
	if not await _capture("ui4_long_or_safe.png"):
		return false
	_ui4_boot()
	board.run.give(Loadout.GEAR_MANAGER)
	_ui4_show([cleats, helmet, gloves], "")
	if not await _capture("ui4_gear_manager.png"):
		return false
	_ui4_show([cleats, helmet, gloves], "")
	DisplayServer.window_set_size(Vector2i(1920, 1080))
	await get_tree().process_frame
	await get_tree().process_frame
	var wide := await _capture("ui4_window_1920x1080.png")
	DisplayServer.window_set_size(Vector2i(1280, 720))
	return wide


func _capture_ui2() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.special_kicks[1] = ""
	board.run.awaiting_rung = false
	board._special_banner = 2.0
	board.force_weather(RunLogic.CLOCK)
	board.logic.phase = KickLogic.Phase.AIMING
	board.refresh_view()
	print("UI2 boss digit ", board.clock_digit())
	if not await _capture("ui2_clock_boss_4.png"):
		return false
	board._twist_time = 3.2
	board.refresh_view()
	print("UI2 boss low ", board.clock_digit())
	if not await _capture("ui2_clock_boss_1.png"):
		return false
	board.run.give(Loadout.NO_HUDDLE)
	board.run.special_kicks[1] = ""
	board.force_weather(RunLogic.CLEAR)
	board.logic.phase = KickLogic.Phase.AIMING
	board.refresh_view()
	print("UI2 huddle ", board.clock_digit(), " sec ", board.run.clock_seconds())
	if not await _capture("ui2_clock_no_huddle_5.png"):
		return false
	board.run.kick_number = 4
	board.run.set_heat_for_test(3)
	board.run.special_kicks[4] = SpecialKicks.ON_FIRE
	board._special_banner = 0.2
	board._arm_boss_twist()
	board.logic.phase = KickLogic.Phase.AIMING
	board.refresh_view()
	print("UI2 fire banner ", board.special_banner_on(), " digit ", board.clock_digit())
	if not await _capture("ui2_clock_on_fire_banner.png"):
		return false
	board.run.special_kicks[4] = ""
	board._special_banner = 2.0
	board.force_weather(RunLogic.SNOW)
	board.logic.phase = KickLogic.Phase.AIMING
	for _i in 8:
		await get_tree().process_frame
	board._twist_time = 0.0
	board._clock_done = false
	board._twist_armed = true
	board.logic.phase = KickLogic.Phase.AIMING
	board.refresh_view()
	print("UI2 snow ", board.run.weather, " digit ", board.clock_digit())
	return await _capture("ui2_clock_snow.png")


func _capture_ui3() -> bool:
	var had_gary := bool(SaveData.has_unlock(Kickers.GARY))
	board.open_select()
	board.front.run_mode = "standard"
	board.refresh_view()
	print("UI3 order ", Kickers.id_for_slot(0), " ", Kickers.id_for_slot(3), " ", Kickers.id_for_slot(7))
	if not await _capture("ui3_select_order.png"):
		SaveData.unlocks[Kickers.GARY] = had_gary
		return false
	SaveData.unlocks[Kickers.GARY] = true
	SaveData.kickers[Kickers.GARY]["tad_unlocked"] = 10
	SaveData.kickers[Kickers.GARY]["tad_selected"] = 10
	board.highlight = Kickers.slot_for(Kickers.GARY)
	board.tad_picker_slot = board.highlight
	board.refresh_view()
	if not await _capture("ui3_select_tad10_rundown.png"):
		SaveData.unlocks[Kickers.GARY] = had_gary
		return false
	board.tad_picker_slot = -1
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.run.open_tad(10)
	board.run.special_kicks[1] = ""
	board.run.awaiting_rung = false
	board.tad_card_done = false
	board.tad_card_age = -1.0
	board.tad_card_fade = -1.0
	board.load_current_kick()
	print("UI3 card alpha ", board.tad_card_alpha(), " line ", RunLogic.tad_line(10))
	if not await _capture("ui3_kick1_tad_card.png"):
		SaveData.unlocks[Kickers.GARY] = had_gary
		return false
	board.paused = true
	board.refresh_view()
	if not await _capture("ui3_pause_tad10.png"):
		SaveData.unlocks[Kickers.GARY] = had_gary
		return false
	board.run.open_tad(3)
	board.refresh_view()
	var saved := await _capture("ui3_pause_tad3.png")
	SaveData.unlocks[Kickers.GARY] = had_gary
	return saved


func _sk2_choice(kick: int) -> bool:
	board.run.kick_number = kick
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.awaiting_offer = false
	board.run.awaiting_shop = false
	board.run.bomb_offer_live = false
	board.run.bomb_bonus_pending = false
	board.run.offer = []
	board.run.rungs.erase(kick)
	board.run.special_kicks[kick] = SpecialKicks.LONG_OR_SAFE
	board.run.awaiting_rung = false
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.refresh_view()
	if not board.run.awaiting_rung:
		print("SK2 choice stayed closed on kick ", kick)
		return false
	return true


func _capture_mtr1() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.tad_level = 0
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.needle_angle = 90.0
	board.logic.needle = 0.0
	board.logic.fill_power = 0.0
	board.run.phase = RunLogic.Phase.PLAYING
	print("MTR1 full hud")
	if not await _capture("mtr1_full_hud.png"):
		return false
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.needle_angle = 45.0
	board.logic.needle = 0.0
	board.logic.fill_power = 70.0
	board.logic.power = 70.0
	print("MTR1 green ", board.logic.needle_angle)
	if not await _capture("mtr1_normal_kick.png"):
		return false
	board.logic.phase = KickLogic.Phase.POWER
	board.logic.stats.overpower_width = KickConstants.OVERPOWER_BASE
	board.logic.fill_power = 110.0
	board.logic.needle_angle = MeterGauge.power_angle_raw(110.0)
	board.logic.needle = 110.0
	board.logic.overpower_paid = false
	print("MTR1 red ", board.logic.needle_angle)
	if not await _capture("mtr1_red_band.png"):
		return false
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.overpower_paid = true
	board.logic.meter_popup = "OVERPOWER"
	board.logic.meter_popup_age = 0.2
	print("MTR1 paid")
	if not await _capture("mtr1_overpower_paid.png"):
		return false
	board.logic.overpower_paid = false
	board.logic.meter_popup = ""
	board.run.force_weather(RunLogic.ICED)
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 80.0
	board.logic.needle = 12.0
	board.logic.needle_angle = MeterGauge.angle_from_error(12.0)
	board.logic.fill_power = 80.0
	print("MTR1 iced ", RunLogic.iced_needle_alpha(true, true, 80.0, 12.0))
	return await _capture("mtr1_iced_fade.png")


func _capture_clean1() -> bool:
	var path := str(SaveData.file_path)
	var had_file := FileAccess.file_exists(path)
	var backup := PackedByteArray()
	if had_file:
		backup = FileAccess.get_file_as_bytes(path)
	board.front.screen = FrontEnd.Screen.SELECT
	board.selecting = true
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	print("CLEAN1 bruce ", Kickers.rundown_lines(Kickers.BIG_BRUCE, true))
	if not await _capture("clean1_bruce_select.png"):
		_restore_luck1_save(had_file, path, backup, bool(SaveData.has_unlock(Kickers.GARY)))
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.tad_level = 0
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.run.phase = RunLogic.Phase.PLAYING
	var visor_ok: bool = await _clean1_offer(Loadout.WIND_VISOR, 1, Loadout.HELMET, "clean1_visor_card.png")
	if not visor_ok:
		_restore_luck1_save(had_file, path, backup, bool(SaveData.has_unlock(Kickers.GARY)))
		return false
	var hush_ok: bool = await _clean1_offer(Loadout.HUSH_GLOVES, 3, Loadout.GLOVES, "clean1_hush_card.png")
	if not hush_ok:
		_restore_luck1_save(had_file, path, backup, bool(SaveData.has_unlock(Kickers.GARY)))
		return false
	var anchor_ok: bool = await _clean1_offer(Loadout.ANCHOR, 1, Loadout.CLEATS, "clean1_anchor_card.png")
	if not anchor_ok:
		_restore_luck1_save(had_file, path, backup, bool(SaveData.has_unlock(Kickers.GARY)))
		return false
	var patient_ok: bool = await _clean1_offer(Loadout.PATIENT_GLOVES, 1, Loadout.GLOVES, "clean1_patient_card.png")
	if not patient_ok:
		_restore_luck1_save(had_file, path, backup, bool(SaveData.has_unlock(Kickers.GARY)))
		return false
	board.run.awaiting_offer = false
	board.run.awaiting_shop = true
	board.run.shop_stock = [Vitamins.PICKLE, Vitamins.PROTEIN, Vitamins.MAGNESIUM]
	board.run.shop_note = ""
	print("CLEAN1 pickle ", board.run.vitamin_line(Vitamins.PICKLE))
	if not await _capture("clean1_pickle_shelf.png"):
		_restore_luck1_save(had_file, path, backup, bool(SaveData.has_unlock(Kickers.GARY)))
		return false
	board.run.give(Loadout.SUDDEN_DEATH)
	board.run.shop_stock = [Vitamins.ELECTROLYTE, Vitamins.PROTEIN, Vitamins.MAGNESIUM]
	board.run.cash = 20
	board.run.shop_note = ""
	print("CLEAN1 shelf blocked ", board.run.electrolyte_blocked())
	if not await _capture("clean1_sd_electrolyte_shelf.png"):
		_restore_luck1_save(had_file, path, backup, bool(SaveData.has_unlock(Kickers.GARY)))
		return false
	board.run.awaiting_shop = false
	board.run.belt = [Vitamins.ELECTROLYTE, ""]
	board.run.vitamin_note = "Sudden Death"
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("CLEAN1 belt ", board.run.vitamin_note)
	var saved := await _capture("clean1_sd_electrolyte_belt.png")
	_restore_luck1_save(had_file, path, backup, bool(SaveData.has_unlock(Kickers.GARY)))
	return saved


func _clean1_offer(id: String, rank: int, slot: String, file_name: String) -> bool:
	board.run.awaiting_shop = false
	board.run.awaiting_offer = true
	board.run.phase = RunLogic.Phase.PLAYING
	board.logic.phase = KickLogic.Phase.AIMING
	board.run.offer = [{
		"kind": Loadout.kind_of(id),
		"slot": slot,
		"id": id,
		"rank": rank,
	}]
	print("CLEAN1 card ", board.run.lived_effect_line(id, rank))
	return await _capture(file_name)


func _capture_luck1() -> bool:
	var path := str(SaveData.file_path)
	var had_file := FileAccess.file_exists(path)
	var backup := PackedByteArray()
	if had_file:
		backup = FileAccess.get_file_as_bytes(path)
	var had_gary := bool(SaveData.has_unlock(Kickers.GARY))
	SaveData.unlocks[Kickers.GARY] = true
	board.front.screen = FrontEnd.Screen.SELECT
	board.selecting = true
	board.highlight = Kickers.slot_for(Kickers.GARY)
	print("LUCK1 select ", SelectCard.luck_line(Kickers.GARY))
	if not await _capture("luck1_select_gary.png"):
		_restore_luck1_save(had_file, path, backup, had_gary)
		return false
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.tad_level = 0
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("LUCK1 plate ", board.run.luck())
	if not await _capture("luck1_plate_gary.png"):
		_restore_luck1_save(had_file, path, backup, had_gary)
		return false
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.shanked = false
	board.logic.result_text = "GOOD"
	board.logic.lucky_save = true
	board.logic.insured = false
	board.logic.bank_shot = false
	board.logic.perfect = false
	board.logic.inner_ring_hit = false
	board.logic.accuracy_error = 4.0
	board.logic.power = 80.0
	board.result_age = 0.4
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.awaiting_offer = false
	board.run.score_line = ""
	if not await _capture("luck1_lucky_stamp.png"):
		_restore_luck1_save(had_file, path, backup, had_gary)
		return false
	board.logic.lucky_save = false
	board.logic.insured = true
	if not await _capture("luck1_insured_after_fail.png"):
		_restore_luck1_save(had_file, path, backup, had_gary)
		return false
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.insured = false
	board.run.offer = [{
		"kind": Loadout.EQUIPMENT,
		"slot": Loadout.CLEATS,
		"id": Loadout.CANNON,
		"rank": 2,
		"lucky": true,
	}]
	board.run.awaiting_offer = true
	if not await _capture("luck1_lucky_card.png"):
		_restore_luck1_save(had_file, path, backup, had_gary)
		return false
	board.run.offer = [{
		"kind": Loadout.EQUIPMENT,
		"slot": Loadout.HELMET,
		"id": Loadout.DOINK_CAP,
		"rank": 3,
	}]
	print("LUCK1 doink text ", board.run.lived_effect_line(Loadout.DOINK_CAP, 3))
	var saved := await _capture("luck1_doink_cap_text.png")
	_restore_luck1_save(had_file, path, backup, had_gary)
	return saved


func _restore_luck1_save(had_file: bool, path: String, backup: PackedByteArray, had_gary: bool) -> void:
	SaveData.unlocks[Kickers.GARY] = had_gary
	if had_file:
		var file := FileAccess.open(path, FileAccess.WRITE)
		if file != null:
			file.store_buffer(backup)
			file.close()
		SaveData.load_file()


func _capture_en1() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "endless"
	board.confirm_kicker()
	board.run.kick_number = 1
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.weather = RunLogic.CLEAR
	board.run.weather_forced = true
	board.run.set_wind(0.0, 0.0)
	board.run._place_spot()
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("EN1 kick 1 ", board.run.distance_yards(), " ", BroadcastHud.kick_title(1, true))
	if not await _capture("en1_kick1.png"):
		return false
	board.run.kick_number = 27
	board.run._place_spot()
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("EN1 kick 27 ", board.run.distance_yards())
	if not await _capture("en1_kick27.png"):
		return false
	board.run.kick_number = 95
	board.run.last_result_made = true
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.awaiting_shop = true
	board.run.shop_stock = [Vitamins.PROTEIN, Vitamins.OMEGA, Vitamins.ELECTROLYTE]
	board.run.cash = 20
	board.refresh_view()
	print("EN1 shop 95 ", board.run.next_boss_line())
	if not await _capture("en1_shop95_next_boss.png"):
		return false
	board.run.awaiting_shop = false
	board.run.kick_number = 100
	board.run.weather_forced = false
	board.run._roll_weather()
	board.run._place_spot()
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("EN1 kick 100 ", board.run.distance_yards(), " ", board.run.weather)
	if not await _capture("en1_kick100_big_game.png"):
		return false
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.attempts = 2
	board.run.resolve_kick("GOOD", 1.0, false)
	board.refresh_view()
	print("EN1 far ", board.run.phase)
	if not await _capture("en1_far_win.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.give(Loadout.ICED)
	board.run.weather = RunLogic.CLEAR
	board.run.weather_forced = true
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 80.0
	board.logic.fill_power = 80.0
	board.logic.needle = 12.0
	board.logic.needle_angle = MeterGauge.angle_from_error(12.0)
	board.refresh_view()
	print("EN1 curse fade ", board.run.needle_fades(), " ", RunLogic.iced_needle_alpha(true, true, 80.0, 12.0))
	if not await _capture("en1_iced_curse_fade.png"):
		return false
	board.run.curse_ids = []
	board.run.rebuild_stats()
	board.run.force_weather(RunLogic.ICED)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.ACCURACY
	board.logic.power = 80.0
	board.logic.fill_power = 80.0
	board.logic.needle = 12.0
	board.logic.needle_angle = MeterGauge.angle_from_error(12.0)
	board.refresh_view()
	print("EN1 boss fade ", board.run.needle_fades(), " ", RunLogic.iced_needle_alpha(true, true, 80.0, 12.0))
	return await _capture("en1_iced_boss_fade.png")


func _capture_ring1b() -> bool:
	var path := str(SaveData.file_path)
	var had_file := FileAccess.file_exists(path)
	var backup := PackedByteArray()
	if had_file:
		backup = FileAccess.get_file_as_bytes(path)
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.kick_number = 2
	board.run.weather = RunLogic.CLEAR
	board.run.weather_forced = true
	board.run.spot_yards = 0.0
	board.run.set_wind(0.0, 0.0)
	board.run.post_shifts[2] = -2
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("RING1B left ", board.run.post_shift_yards(), " ", BroadcastHud.posts_text(board.run.post_shift_yards()))
	if not await _capture("ring1b_shift_left.png"):
		_restore_pace2_save(had_file, path, backup, bool(SaveData.has_unlock(Kickers.WILLOW)))
		return false
	board.run.post_shifts[2] = 3
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("RING1B right ", board.run.post_shift_yards())
	if not await _capture("ring1b_shift_right.png"):
		_restore_pace2_save(had_file, path, backup, bool(SaveData.has_unlock(Kickers.WILLOW)))
		return false
	board.run.kick_number = 8
	board.run.spot_yards = 6.0
	board.run.post_shifts[8] = 3
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	print("RING1B wide gap ", absf(board.run.spot_yards - float(board.run.post_shift_yards())))
	if not await _capture("ring1b_wide_clamped.png"):
		_restore_pace2_save(had_file, path, backup, bool(SaveData.has_unlock(Kickers.WILLOW)))
		return false
	board.run.kick_number = 4
	board.run.force_weather(RunLogic.MOVING)
	board.run.post_shifts.erase(4)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board._twist_armed = true
	board._twist_time = 1.0
	print("RING1B moving shift ", board.run.post_shift_yards())
	if not await _capture("ring1b_moving_posts_no_dice.png"):
		_restore_pace2_save(had_file, path, backup, bool(SaveData.has_unlock(Kickers.WILLOW)))
		return false
	var had_willow := bool(SaveData.has_unlock(Kickers.WILLOW))
	SaveData.kickers[Kickers.WALK_ON]["tad_unlocked"] = 2
	SaveData.kickers[Kickers.WALK_ON]["tad_selected"] = 2
	board.front.run_mode = "standard"
	board.open_select()
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.tad_picker_slot = Kickers.slot_for(Kickers.WALK_ON)
	board.refresh_view()
	print("RING1B tad ", RunLogic.tad_name(2), " ", RunLogic.tad_summary(2))
	var saved := await _capture("ring1b_tad2_select.png")
	_restore_pace2_save(had_file, path, backup, had_willow)
	return saved


func _capture_ring1a() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.kick_number = 1
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.inner_ring_sides[1] = -1
	board.run.set_wind(0.0, 0.0)
	board.run.weather = RunLogic.CLEAR
	board.run._place_spot()
	board.load_current_kick()
	board.refresh_view()
	if not await _capture("ring1a_aim_left.png"):
		return false
	board.run.inner_ring_sides[1] = 1
	board.refresh_view()
	if not await _capture("ring1a_aim_right.png"):
		return false
	board.logic.phase = KickLogic.Phase.RESULT
	board.logic.result_text = "GOOD"
	board.logic.inner_ring_hit = true
	board.logic.perfect = false
	board.logic.shanked = false
	board.logic.bank_shot = false
	board.logic.insured = false
	board.result_age = 0.4
	board.refresh_view()
	if not await _capture("ring1a_hit_stamp.png"):
		return false
	board.logic.phase = KickLogic.Phase.AIMING
	board.logic.inner_ring_hit = false
	board.run.ring_factor = 4.0
	board.refresh_view()
	if not await _capture("ring1a_chip_x4.png"):
		return false
	board.run.start_with_kicker(Kickers.COLE)
	board.run.run_mode = "standard"
	board.run.ring_factor = 8.0
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.attempts = 2
	board.run.resolve_kick("SHORT", 4.0, false, false)
	print("RING1A Cole miss factor ", board.run.ring_factor)
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.logic.phase = KickLogic.Phase.AIMING
	board.refresh_view()
	if not await _capture("ring1a_cole_miss_half.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.kick_number = 7
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.kick_resolved = false
	board.run.ring_factor = 1.0
	board.run.set_wind(0.0, 0.0)
	board.run.weather = RunLogic.CLEAR
	board.run._place_spot()
	board.load_current_kick()
	board.refresh_view()
	if not await _capture("ring1a_with_bonus_ring.png"):
		return false
	board.run.kick_number = 1
	board.run.force_weather(RunLogic.SQUEEZE)
	board.load_current_kick()
	board.refresh_view()
	if not await _capture("ring1a_squeeze.png"):
		return false
	board.run.weather = RunLogic.CLEAR
	board.run.run_mode = "endless"
	board.run.gloves_id = Loadout.GUIDE_GLOVES
	board.run.gloves_rank = 12
	board.run.rebuild_stats()
	board.load_current_kick()
	board.refresh_view()
	print("RING1A guide radius ", board.logic.inner_ring_radius)
	if not await _capture("ring1a_guide_xii.png"):
		return false
	board.run.gloves_id = ""
	board.run.gloves_rank = 0
	board.run.rebuild_stats()
	board.run.force_weather(RunLogic.MOVING)
	board._twist_armed = true
	board._twist_time = 1.0
	board.load_current_kick()
	board.refresh_view()
	return await _capture("ring1a_moving_posts.png")


func _capture_pace3() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.kick_number = 6
	board.run.attempts = 3
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run._place_spot()
	board.load_current_kick()
	board.run.resolve_kick("GOOD", 1.0, false)
	board._finish_resolved_kick()
	print("PACE3 forced ", board.run.forced_offer_live, " cards ", board.run.offer.size())
	if not await _capture("pace3_forced_offer.png"):
		return false
	board._choose_card(0)
	print("PACE3 after pick kick ", board.run.kick_number, " live ", board.run.forced_offer_live, " offer ", board.run.offer.size())
	if not await _capture("pace3_after_pick_normal_offer.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "endless"
	board.confirm_kicker()
	board.run.kick_number = 11
	board.run.attempts = 3
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run._place_spot()
	board.load_current_kick()
	board.run.resolve_kick("GOOD", 1.0, false)
	board._finish_resolved_kick()
	print("PACE3 endless ", board.run.run_mode, " kick ", board.run.kick_number, " live ", board.run.forced_offer_live, " cards ", board.run.offer.size())
	return await _capture("pace3_endless_k11.png")


func _pt37a_arm(mode: String, kick_number: int) -> void:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = mode
	board.confirm_kicker()
	board.run.kick_number = kick_number
	board.run.attempts = 3
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.distance_override = 35.0
	board.run.set_offer_seed(4)
	board.run._place_spot()
	board.load_current_kick()
	board.too_weak_age = -1.0


func _capture_pt37a() -> bool:
	_pt37a_arm("standard", 6)
	board.run.resolve_kick("GOOD", 1.0, false)
	board._finish_resolved_kick()
	board.refresh_view()
	if not await _capture("pt3_7a_forced_curse.png"):
		return false
	board._choose_card(0)
	board.refresh_view()
	if not await _capture("pt3_7a_after_curse_next_kick.png"):
		return false
	_pt37a_arm("standard", 6)
	board.run.give(Loadout.HEAVY)
	board.run.give(Loadout.STONE)
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.resolve_kick("GOOD", 1.0, false)
	board._finish_resolved_kick()
	board.refresh_view()
	if not await _capture("pt3_7a_zero_curses_normal_offer.png"):
		return false
	_pt37a_arm("standard", 6)
	board.run.rungs[6] = "bomb"
	board.run.kick_resolved = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.run.resolve_kick("GOOD", 0.0, false)
	board._finish_resolved_kick()
	board._choose_card(0)
	board.refresh_view()
	return await _capture("pt3_7a_bomb_after_curse.png")


func _capture_pt37e1() -> bool:
	SaveData.kickers[Kickers.WALK_ON]["tad_unlocked"] = 5
	SaveData.kickers[Kickers.WALK_ON]["tad_selected"] = 5
	board.front.run_mode = "standard"
	board.open_select()
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.tad_picker_slot = Kickers.slot_for(Kickers.WALK_ON)
	board.refresh_view()
	if not await _capture("pt3_7e1_picker_five.png"):
		return false
	board.tad_picker_slot = -1
	board.selecting = false
	board.front.screen = FrontEnd.Screen.PLAY
	board.run.start_with_kicker(Kickers.WALK_ON)
	board.run.run_mode = "standard"
	board.run.open_tad(1)
	board.run.distance_override = -1.0
	board.load_current_kick()
	board.tad_card_done = false
	board.tad_card_age = 1.0
	board.tad_card_fade = -1.0
	board.run.awaiting_rung = false
	board.refresh_view()
	if not await _capture("pt3_7e1_tad1_long_yardage.png"):
		return false
	board.run.open_tad(5)
	board.load_current_kick()
	board.tad_card_done = false
	board.tad_card_age = 1.0
	board.tad_card_fade = -1.0
	board.run.awaiting_rung = false
	board._twist_time = 1.0
	board._twist_armed = true
	board._apply_post_slide()
	board.refresh_view()
	return await _capture("pt3_7e1_tad5_moving_crew.png")


func _capture_pt37e2() -> bool:
	SaveData.kickers[Kickers.WALK_ON]["tad_unlocked"] = 5
	SaveData.kickers[Kickers.WALK_ON]["tad_selected"] = 2
	board.front.run_mode = "standard"
	board.open_select()
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.tad_picker_slot = Kickers.slot_for(Kickers.WALK_ON)
	board.refresh_view()
	if not await _capture("pt3_7e2_front_picker.png"):
		return false
	board.select_back_slot = board.highlight
	board.select_flip_age = -1.0
	board.select_flip_to_back = true
	board.refresh_view()
	return await _capture("pt3_7e2_back_default_go.png")


func _capture_pt37f() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.run.open_tad(0)
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.run.phase = RunLogic.Phase.PLAYING
	board.paused = true
	board._open_help()
	board.help_page = 2
	board.refresh_view()
	if not await _capture("pt3_7f_howto_kick5.png"):
		return false
	board.help_page = 3
	board.refresh_view()
	return await _capture("pt3_7f_howto_kick10.png")


func _capture_ten_icons() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.run.phase = RunLogic.Phase.PLAYING
	board.paused = false
	board.help_open = false
	var shots: Array = [
		[Loadout.RAIN_DANCE, "ten_icon_rain_dance.png"],
		[Loadout.SECOND_LOOK, "ten_icon_second_look.png"],
		[Loadout.CHAIN_GANG, "ten_icon_chain_gang.png"],
		[Loadout.HYPE_MAN, "ten_icon_hype_man.png"],
		[Loadout.GEAR_MANAGER, "ten_icon_equipment_manager.png"],
		[Loadout.TEAM_DOCTOR, "ten_icon_team_doctor.png"],
		[Loadout.SUDDEN_DEATH, "ten_icon_sudden_death.png"],
		[Loadout.NO_HUDDLE, "ten_icon_no_huddle.png"],
		[Loadout.ALL_NATURAL, "ten_icon_all_natural.png"],
		[Loadout.TRAINING_CAMP, "ten_icon_training_camp.png"],
		[Loadout.DEEP_BENCH, "ten_icon_deep_bench_unchanged.png"],
	]
	for shot in shots:
		var id := str(shot[0])
		board.run.force_offer([id])
		board.run.roll_offer()
		board.run.awaiting_offer = true
		board.refresh_view()
		if not await _capture(str(shot[1])):
			return false
	return true


func _capture_draw_bridge() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.load_current_kick()
	board.logic.phase = KickLogic.Phase.AIMING
	board.run.phase = RunLogic.Phase.PLAYING
	board.paused = false
	board.help_open = false
	board.run.special_kicks[board.run.kick_number] = ""
	board.run.awaiting_rung = false
	board.force_weather(RunLogic.DRAW_BRIDGE)
	board._shot_cam_hold = true
	board._camera.fov = 42.0
	board._camera.position = Vector3(0.0, 6.0, 34.0)
	board._camera.look_at(Vector3(0.0, 8.0, 0.0), Vector3.UP)
	var shots: Array = [
		[0.0, "draw_bridge_down.png"],
		[1.2, "draw_bridge_halfway.png"],
		[2.0, "draw_bridge_up.png"],
	]
	for shot in shots:
		board._bridge_time = float(shot[0])
		board.run.special_kicks[board.run.kick_number] = ""
		board.run.awaiting_rung = false
		board._pose_bridge()
		if not await _capture(str(shot[1])):
			return false
	board._shot_cam_hold = false
	return true


func _capture_trade_card() -> bool:
	for id in Kickers.UNLOCKABLE:
		SaveData.unlocks[id] = false
	board.open_select()
	board.refresh_view()
	if not await _capture("trade_card_grid.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.COLE)
	board.refresh_view()
	if not await _capture("trade_card_locked.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.select_back_slot = board.highlight
	board.select_flip_age = -1.0
	board.select_flip_to_back = true
	board.refresh_view()
	return await _capture("trade_card_flip.png")


func _restore_pace2_save(had_file: bool, path: String, backup: PackedByteArray, had_willow: bool) -> void:
	SaveData.unlocks[Kickers.WILLOW] = had_willow
	if had_file:
		var file := FileAccess.open(path, FileAccess.WRITE)
		if file != null:
			file.store_buffer(backup)
			file.close()
		SaveData.load_file()
	else:
		SaveData.kickers[Kickers.WALK_ON]["tad_unlocked"] = 0
		SaveData.kickers[Kickers.WALK_ON]["tad_selected"] = 0


func _capture_cam1() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.front.run_mode = "standard"
	board.confirm_kicker()
	board.set_wind(0.0, 0.0)
	board.force_weather(RunLogic.CLEAR)
	if not _cam_flight(100.0, 0.0):
		return false
	board.logic.advance(0.2)
	_arm_cam(false)
	if not await _capture("cam1_launch.png"):
		return false
	var half: float = board.logic.flight_duration * 0.5
	if board.logic.flight_elapsed < half:
		board.logic.advance(half - board.logic.flight_elapsed)
	_arm_cam(false)
	if not await _capture("cam1_follow_mid.png"):
		return false
	board.logic.advance(board.logic.flight_duration)
	board.result_age = 0.2
	board.logic.result_text = "GOOD"
	_arm_cam(true)
	board._step_kick_pose(0.0)
	if not await _capture("cam1_hold_good.png"):
		return false
	if not await _cam_kicker(4, 35.0, 100.0, 0.92, "cam1_soars_hold.png"):
		return false
	if not await _cam_kicker(5, 72.0, 100.0, 72.0 / 76.0, "cam1_barely_hold.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.set_wind(0.0, 0.0)
	board.force_weather(RunLogic.CLEAR)
	if not _cam_flight(20.0, 0.0):
		return false
	board.logic.advance(board.logic.flight_duration * 0.85)
	_arm_cam(false)
	if board.logic.result_text != "SHORT":
		print("cam1 short ", board.logic.result_text, " ", board.logic.max_range)
		return false
	if not await _capture("cam1_short_follow.png"):
		return false
	board.load_current_kick()
	board.set_wind(0.0, 0.0)
	board.logic.aim_degrees = 5.0
	if not _cam_flight(100.0, 5.0):
		return false
	var hop: float = board.logic.flight_duration * ((board.logic.kick_distance - 1.0) / _shown_yards())
	board.logic.advance(hop)
	_arm_cam(false)
	if board.logic.result_text != "DOINK":
		print("cam1 doink ", board.logic.result_text, " offset ", board.logic.offset_yards)
		return false
	if not await _capture("cam1_doink_follow.png"):
		return false
	board.logic.advance(board.logic.flight_duration)
	board.result_age = 0.46
	board.logic.result_text = "GOOD"
	_arm_cam(true)
	if not await _capture("cam1_cut_dip.png"):
		return false
	board.result_age = 0.82
	board.cam_delay = 0.52
	board._step_kick_pose(0.0)
	board.refresh_view()
	if board._pose != "react_up":
		print("cam1 reaction ", board._pose, " age ", board.reaction_age())
		return false
	if not await _capture("cam1_reaction_back.png"):
		return false
	board.run.kick_resolved = false
	board.run.awaiting_offer = false
	board.run.phase = RunLogic.Phase.PLAYING
	board.result_age = 1.32
	board.cam_delay = 0.52
	board.logic.result_text = "GOOD"
	board.logic.perfect = true
	board.settle_kick()
	if not board.run.awaiting_offer:
		print("cam1 offer did not open")
		return false
	if not await _capture("cam1_offer_after.png"):
		return false
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.force_weather(RunLogic.MOVING)
	board.set_wind(0.0, 0.0)
	if not _cam_flight(80.0, 0.0):
		return false
	board.logic.advance(board.logic.flight_duration * 0.45)
	_arm_cam(false)
	if not await _capture("cam1_moving_posts.png"):
		return false
	board.force_weather(RunLogic.LIGHTS)
	board.load_current_kick()
	board.set_wind(0.0, 0.0)
	if not _cam_flight(90.0, 0.0):
		return false
	board.logic.advance(board.logic.flight_duration * 0.5)
	_arm_cam(false)
	if not await _capture("cam1_lights_follow.png"):
		return false
	board.force_weather(RunLogic.SNOW)
	board.load_current_kick()
	board.set_wind(0.0, 0.0)
	if not _cam_flight(90.0, 0.0):
		return false
	board.logic.advance(board.logic.flight_duration * 0.5)
	_arm_cam(false)
	if not await _capture("cam1_snow_follow.png"):
		return false
	board.front.run_mode = "endless"
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.selecting = true
	board.confirm_kicker()
	board.run.kick_number = 37
	board.run.set_wind(0.0, 0.0)
	board.run.weather = RunLogic.CLEAR
	board.load_current_kick()
	if absf(board.logic.kick_distance - 200.0) > 0.1:
		print("cam1 endless dist ", board.logic.kick_distance)
		return false
	if not _cam_flight(100.0, 0.0):
		return false
	board.logic.advance(board.logic.flight_duration * 0.5)
	_arm_cam(false)
	if not await _capture("cam1_endless_200.png"):
		return false
	board.front.screen = FrontEnd.Screen.OPTIONS
	board.selecting = false
	board.front.focus = 3
	Settings.ball_cam = true
	board.refresh_view()
	if not await _capture("cam1_options_toggle.png"):
		return false
	return true


func _cam_flight(power: float, aim: float) -> bool:
	board.logic.aim_degrees = aim
	board.logic.hold_result = board.run.posts_move() and not board.run.practicing
	if not _lock_flight(power):
		print("cam1 did not fly ", board.logic.phase, " ", board.logic.result_text)
		return false
	return true


func _arm_cam(hold: bool) -> void:
	board.cam_started = true
	board.cam_skipped = false
	board.cam_delay = KickConstants.CAM_RESULT_HOLD_SEC + KickConstants.CAM_CUT_SEC
	if hold:
		board._cam_hold = board._ball_cam_pose()
		board._cam_hold_on = true
	else:
		board._cam_hold_on = false
	board.refresh_view()


func _cam_kicker(slot: int, distance: float, power: float, fraction: float, file_name: String) -> bool:
	var kicker_id := str(Kickers.ALL[slot]["id"])
	if kicker_id != Kickers.WALK_ON and kicker_id != Kickers.BIG_BRUCE:
		SaveData.unlocks[kicker_id] = true
	board.front.run_mode = "standard"
	board.highlight = slot
	board.selecting = true
	board.confirm_kicker()
	board.set_wind(0.0, 0.0)
	board.force_weather(RunLogic.CLEAR)
	board.logic.kick_distance = distance
	board.logic.start_lateral_yards = 0.0
	board.logic.hold_result = false
	board.logic.sync_tee()
	if not _cam_flight(power, 0.0):
		return false
	board.logic.advance(board.logic.flight_duration * fraction)
	_arm_cam(false)
	return await _capture(file_name)


func _shown_yards() -> float:
	var shown: float = board.logic.shown_travel_yards
	if shown <= 0.05:
		shown = board.logic.travel_yards
	return shown


func _capture_rs1() -> bool:
	var path := str(SaveData.file_path)
	var had_file := FileAccess.file_exists(path)
	var backup := PackedByteArray()
	if had_file:
		backup = FileAccess.get_file_as_bytes(path)
	for id in Kickers.UNLOCKABLE:
		SaveData.unlocks[id] = true
	board.open_select()
	board.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	board.refresh_view()
	if not await _capture("rs1_select_all_unlocked.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	board.highlight = Kickers.slot_for(Kickers.VEX)
	board.refresh_view()
	if not await _capture("rs1_vex_card.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _rs1_hud(5, "rs1_hud_max_cole.png", 75.0):
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _rs1_plate():
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _rs1_hud(1, "rs1_hud_max_walkon.png", 55.0):
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _rs1_hud(4, "rs1_hud_max_vex.png", 500.0):
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _rs1_flight(4, 35.0, "rs1_flight_soars_posts.png", "rs1_flight_soars_late.png", "SOARS"):
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _rs1_flight(1, 45.0, "rs1_flight_standard_posts.png", "rs1_flight_standard_late.png", "STANDARD"):
		_restore_as2_save(had_file, path, backup)
		return false
	if not await _rs1_flight(5, 72.0, "rs1_flight_barely_posts.png", "rs1_flight_barely_late.png", "BARELY"):
		_restore_as2_save(had_file, path, backup)
		return false
	board.front.run_mode = "endless"
	board.highlight = Kickers.slot_for(Kickers.VEX)
	board.selecting = true
	board.confirm_kicker()
	board.run.kick_number = 117
	board.run.set_wind(0.0, 0.0)
	board.run.weather = RunLogic.CLEAR
	board.load_current_kick()
	if board.too_weak_age < 0.0 or absf(board.logic.kick_distance - 1000.0) > 0.1:
		print("RS1 too weak ", board.too_weak_age, " dist ", board.logic.kick_distance, " max ", board.logic.max_range_at_full_power())
		_restore_as2_save(had_file, path, backup)
		return false
	board.too_weak_age = RunLogic.TOO_WEAK_BEAT + 0.2
	board.refresh_view()
	if not await _capture("rs1_vex_too_weak.png"):
		_restore_as2_save(had_file, path, backup)
		return false
	_restore_as2_save(had_file, path, backup)
	return true


func _rs1_hud(slot: int, file_name: String, expect: float) -> bool:
	board.front.run_mode = "standard"
	board.highlight = slot
	board.selecting = true
	board.confirm_kicker()
	board.set_wind(0.0, 0.0)
	board.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	var got: float = board.logic.max_range_at_full_power()
	if absf(got - expect) > 0.05:
		print(file_name, " max ", got)
		return false
	return await _capture(file_name)


func _rs1_plate() -> bool:
	board.front.run_mode = "standard"
	board.highlight = Kickers.slot_for(Kickers.VEX)
	board.selecting = true
	board.confirm_kicker()
	board.set_wind(0.0, 0.0)
	board.force_weather(RunLogic.CLEAR)
	board.load_current_kick()
	if BroadcastHud.kit_text(Kickers.VEX) != "OUT OF THIS WORLD RANGE":
		print("RS1 plate kit ", BroadcastHud.kit_text(Kickers.VEX))
		return false
	return await _capture("rs1_hud_plate_vex.png")


func _rs1_flight(slot: int, distance: float, posts_name: String, late_name: String, tier: String) -> bool:
	board.front.run_mode = "standard"
	board.highlight = slot
	board.selecting = true
	board.confirm_kicker()
	board.set_wind(0.0, 0.0)
	board.force_weather(RunLogic.CLEAR)
	board.logic.kick_distance = distance
	board.logic.start_lateral_yards = 0.0
	board.logic.hold_result = false
	board.logic.sync_tee()
	if not _lock_flight(100.0):
		print(posts_name, " did not fly ", board.logic.phase, " ", board.logic.result_text)
		return false
	if board.logic.flight_tier != tier or board.logic.result_text != "GOOD":
		print(posts_name, " tier ", board.logic.flight_tier, " result ", board.logic.result_text, " margin ", board.logic.clear_margin)
		return false
	var shown: float = _shown_yards()
	var to_posts: float = board.logic.flight_duration * (distance / shown)
	board.logic.advance(to_posts)
	board.refresh_view()
	if not await _capture(posts_name):
		return false
	var late: float = board.logic.flight_duration * 0.96
	var remain: float = late - float(board.logic.flight_elapsed)
	if remain > 0.0:
		board.logic.advance(remain)
	board.refresh_view()
	return await _capture(late_name)


func _capture_night_sky() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.front.run_mode = "endless"
	board.selecting = true
	board.confirm_kicker()
	board.run.distance_override = 35.0
	board.load_current_kick()
	board.force_weather(RunLogic.CLEAR)
	if not await _capture("endless_night_clear_35.png"):
		return false
	board.force_weather(RunLogic.SNOW)
	await _settle_weather()
	if not await _capture("endless_night_snow_35.png"):
		return false
	board.force_weather(RunLogic.LIGHTS)
	await _settle_weather()
	if not await _capture("endless_night_lights_35.png"):
		return false
	board.run.distance_override = 200.0
	board.load_current_kick()
	board.force_weather(RunLogic.CLEAR)
	if not await _capture("endless_night_clear_200.png"):
		return false
	board.run.distance_override = 1000.0
	board.load_current_kick()
	board.force_weather(RunLogic.CLEAR)
	if not await _capture("endless_night_clear_1000.png"):
		return false
	board.run.run_mode = "standard"
	board.front.run_mode = "standard"
	board.run.distance_override = 35.0
	board.load_current_kick()
	board.force_weather(RunLogic.CLEAR)
	return await _capture("standard_clear_35.png")


func _capture_sideline_extras() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.front.run_mode = "standard"
	board.selecting = true
	board.confirm_kicker()
	board.run.distance_override = 35.0
	board.load_current_kick()
	board.force_weather(RunLogic.CLEAR)
	if not await _capture("standard_sideline_35.png"):
		return false
	board.run.distance_override = 50.0
	board.load_current_kick()
	board.force_weather(RunLogic.CLEAR)
	if not await _capture("standard_sideline_50.png"):
		return false
	board.front.run_mode = "endless"
	board.run.run_mode = "endless"
	board.run.distance_override = 35.0
	board.load_current_kick()
	board.force_weather(RunLogic.CLEAR)
	return await _capture("endless_sideline_35.png")


func _capture_castle_field() -> bool:
	board.highlight = Kickers.slot_for(Kickers.WALK_ON)
	board.front.run_mode = "endless"
	board.selecting = true
	board.confirm_kicker()
	board.run.distance_override = 35.0
	board.load_current_kick()
	board.force_weather(RunLogic.CLEAR)
	if not await _capture("endless_clear_35.png"):
		return false
	board.force_weather(RunLogic.SNOW)
	await _settle_weather()
	if not await _capture("endless_snow_35.png"):
		return false
	board.run.run_mode = "standard"
	board.force_weather(RunLogic.CLEAR)
	await _settle_weather()
	return await _capture("standard_clear_35.png")


func _capture(file_name: String) -> bool:
	var phase = board.logic.phase
	if phase == KickLogic.Phase.ACCURACY:
		board._step_kick_pose(0.0)
	elif (phase == KickLogic.Phase.FLIGHT or phase == KickLogic.Phase.RESULT) and not board._swinging:
		board._step_kick_pose(0.3)
	board.refresh_view()
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var image: Image = board.get_viewport().get_texture().get_image()
	var path := shot_dir.path_join(file_name)
	var err: Error = image.save_png(path)
	if err != OK:
		print("FAILED to save ", path, " error ", err)
		return false
	print("Saved ", path, " ", image.get_width(), "x", image.get_height())
	return true
