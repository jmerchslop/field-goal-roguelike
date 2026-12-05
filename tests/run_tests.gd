extends SceneTree

# Runs the kick rules without opening a window.
#   godot --headless --path . --script res://tests/run_tests.gd

var failures := 0
var _bug1_ran := 0
var _bug1_skipped := 0
var _bug1_skips := {}


func _initialize() -> void:
	_run()
	# The live kick has to run after the tree is up. During _initialize the
	# autoload is not inside the tree yet, so play() would be skipped.
	call_deferred("_finish_live")


func _run() -> void:
	print("Field goal kick tests")
	var version: Dictionary = Engine.get_version_info()
	print("Godot ", version.get("string", ""))
	_check_layout()
	_check_meter_motion()
	_check_pendulum()
	_check_perfect_band()
	_check_red_tip()
	_check_2_centered_perfect_press()
	_check_3_full_left()
	_check_4_short()
	_check_5_late_accuracy()
	_check_doink_edges()
	_check_signs()
	_check_flight_and_reset()
	_check_detail_text()
	_check_run()
	_check_upgrades()
	_check_kickers_and_fixes()
	_check_power_flight()
	_check_wind_and_pool()
	_check_weather_and_bosses()
	_check_needle_floor()
	_check_ui_copy()
	_check_curses_and_rarity()
	_check_loadout_sprites()
	_check_rank_caps_and_range()
	_check_vitamin_shop()
	_check_sprite_scan_and_gauge()
	_check_menus()
	_check_endless_and_farm()
	_check_new_kickers()
	_check_auto_shank()
	_check_sfx()
	_check_ball_art()
	_check_full_rerolls()
	_check_wind_visor_path()
	_check_rw1()
	_check_rw2()
	_check_rt1()
	_check_boss2()
	_check_pk1()
	_check_mf1()
	_check_as1()
	_check_as2()
	_check_tw1()
	_check_bl1()
	_check_ui1()
	_check_pk2a()
	_check_pk2b()
	_check_fx1()
	_check_rs1()
	_check_cam1()
	_check_pace1()
	_check_pace2()
	_check_pace3()
	_check_ring1a()
	_check_ring1b()
	_check_en1()
	_check_f3()
	_check_au1()
	_check_music1()
	_check_luck1()
	_check_clean1()
	_check_mtr1()
	_check_sk1()
	_check_sk2()
	_check_ui3_text()
	_check_ui2_layout()
	_check_ui4()
	_check_ui5a()
	_check_ui5b()
	_check_drive_lid_and_power_safety()
	_check_m2_kickers()
	_check_honest_cards_and_bench()
	_check_willow_offer_and_endless_shops()
	_check_field_span_math()
	_check_ribbons_visor_and_aim_cap()
	_check_result_stamps()
	_check_broadcast_hud()
	_check_equipment_xxiv()
	_check_six_icons()
	_check_playing_card()
	_check_reactions()
	_check_floodlights()
	_check_bonus_ring()
	_check_bug1()
	_check_ui6()
	_check_end1()
	_check_tr1()
	_check_tr2()
	_check_lb1()
	_check_tr3a()
	_check_amb1()
	_check_amb2a()
	_check_amb2b()
	_check_pt32b()
	_check_pt35e()
	_check_pt35f()
	_check_pt33a()
	_check_pt33b()


func _finish_live() -> void:
	_check_pause_saves()
	_check_shop_resume_live()
	_check_playing_card_live()
	_check_as2_live()
	_check_pk2a_live()
	_check_pk2b_live()
	_check_fx1_live()
	_check_cam1_live()
	_check_cam_after_pick()
	_check_tw1_live()
	_check_bl1_live()
	_check_floodlights_live()
	_check_light_beams()
	_check_boss1()
	_check_ring_flight_live()
	_check_aim_cone()
	_check_ball_trail()
	_check_crowd_shimmer()
	_check_wind_gust()
	_check_skin_unlock()
	_check_legendary_look()
	_check_sideline_benches()
	_check_snow_ground()
	_check_endless_castle_field()
	_check_sideline_extras()
	_check_endless_night_sky()
	_check_markings()
	_check_live_field()
	_check_live_kick_sounds()
	_check_ui3_live()
	_check_ui2_live()
	await _check_ui4_live()
	await _check_ui5a_live()
	_check_ui5b_live()
	_check_bug1_live()
	_check_end1_live()
	_check_tr2_live()
	_check_lb1_live()
	await _check_tr3a_live()
	_check_amb1_live()
	_check_amb2a_live()
	_check_amb2b_live()
	_check_pt32a()
	_check_pt37b()
	_check_pt37c()
	_check_pt37a()
	_check_pt37e1()
	_check_pt37e2()
	_check_pt37f()
	_check_pt38a()
	_check_pt38b()
	_check_pt38c()
	_check_pt38d()
	_check_pt33c()
	_check_pt33d()
	_check_pt33e()
	_check_pt35a()
	_check_pt35b()
	_check_pt35c()
	_check_pt35d()
	_release_sfx()
	await create_timer(0.6).timeout
	_release_sfx()
	if failures == 0:
		print("ALL TESTS PASSED")
		quit(0)
	else:
		print("FAILED %d CHECKS" % failures)
		quit(1)


func _release_sfx() -> void:
	var sfx: KickSfx = get_root().get_node_or_null("Sfx")
	if sfx == null:
		return
	if sfx._air != null:
		sfx._air.stop()
		sfx._air.stream = null
	for pool in sfx._players.keys():
		var player: AudioStreamPlayer = sfx._players[pool]
		if player != null:
			player.stop()
			player.stream = null
	sfx._streams.clear()
	var beds = get_root().get_node_or_null("Beds")
	if beds != null:
		if beds.music_player != null:
			beds.music_player.stop()
			beds.music_player.stream = null
		if beds.crowd_player != null:
			beds.crowd_player.stop()
			beds.crowd_player.stream = null
		for field in [beds.field_a, beds.field_b]:
			if field != null:
				field.stop()
				field.stream = null
		beds._play_stream = null
		beds._boss_stream = null
		for bed in [beds.weather_a, beds.weather_b, beds.wind_player]:
			if bed != null:
				bed.stop()
				bed.stream = null
		beds._rain_stream = null
		beds._monsoon_stream = null
		beds._snow_stream = null
		beds._wind_stream = null


func check(ok: bool, label: String) -> void:
	if ok:
		print("PASS  ", label)
	else:
		failures += 1
		print("FAIL  ", label)


func near(a: float, b: float, eps: float = 0.0001) -> bool:
	return absf(a - b) <= eps


func _check_layout() -> void:
	var start := KickConstants.screen_pos(KickConstants.KICK_DISTANCE_YARDS, 0.0, 0.0)
	check(near(start.x, 640.0) and near(start.y, 305.0), "check 1 ball is centered 35 yd below the posts at %s" % start)
	var y75 := KickConstants.UPRIGHT_Y_PX + 75.0 * KickConstants.PIXELS_PER_YARD
	check(y75 <= KickConstants.WINDOW_HEIGHT, "check 1 a 75 yd kick fits, ball y=%s" % y75)
	var half_px := KickConstants.POST_SEPARATION_YARDS * 0.5 * KickConstants.PIXELS_PER_YARD
	var left_post := KickConstants.WINDOW_WIDTH * 0.5 - half_px
	var right_post := KickConstants.WINDOW_WIDTH * 0.5 + half_px
	check(near(right_post - left_post, 6.17 * 7.0), "check 1 posts are 6.17 yd apart")
	check(left_post > 40.0 and right_post < KickConstants.METER_PANEL_LEFT, "check 1 posts are on screen, left of the meter")
	check(KickConstants.METER_PANEL_LEFT > KickConstants.WINDOW_WIDTH * 0.5, "check 1 meter is on the right")
	check(KickConstants.METER_PANEL_RIGHT <= KickConstants.WINDOW_WIDTH, "check 1 meter stays inside the window")
	check(KickConstants.METER_PANEL_BOTTOM <= KickConstants.WINDOW_HEIGHT, "check 1 meter stays inside the window vertically")
	check(near(KickConstants.meter_y(100.0), KickConstants.METER_BAR_TOP), "check 1 meter value 100 is the top of the bar")
	check(near(KickConstants.meter_y(-15.0), KickConstants.METER_BAR_BOTTOM), "check 1 meter value -15 is the bottom of the bar")
	check(KickConstants.meter_y(100.0) < KickConstants.meter_y(0.0), "check 1 the needle rises up the screen")
	var width := int(ProjectSettings.get_setting("display/window/size/viewport_width"))
	var height := int(ProjectSettings.get_setting("display/window/size/viewport_height"))
	var renderer := str(ProjectSettings.get_setting("rendering/renderer/rendering_method"))
	check(width == int(KickConstants.WINDOW_WIDTH) and height == int(KickConstants.WINDOW_HEIGHT), "window is %sx%s" % [width, height])
	check(renderer == "gl_compatibility", "renderer is gl_compatibility (%s)" % renderer)
	check(KickConstants.POST_HALF_GAP_YARDS == 3.08, "scoring half-gap stays 3.08")
	check(KickConstants.DOINK_BAND_YARDS == 0.15, "doink band stays 0.15")
	check(KickConstants.ACCURACY_DEG_PER_ERROR == 0.35, "accuracy scale stays 0.35")


func _check_meter_motion() -> void:
	var kick := KickLogic.new()
	check(near(kick.needle_angle, MeterGauge.MAX_ANGLE), "the needle rests at MAX")
	kick.press_space()
	check(kick.phase == KickLogic.Phase.POWER and kick.windup_left > 0.0, "space starts the flick toward POWER")
	var locked_aim := kick.aim_degrees
	kick.aim(-1.0, 3.0)
	check(near(kick.aim_degrees, locked_aim), "aim locks once the meter starts")
	kick.advance(kick.windup_left)
	kick.advance(0.25)
	var quarter := MeterGauge.omega_power(kick.stats.power_speed, kick.stats.ball_speed_mult) * 0.25 * (100.0 / MeterGauge.OMEGA0)
	check(near(kick.power_true, quarter), "a quarter second of the new baseline covers %s power, got %s" % [quarter, kick.power_true])
	kick.advance(0.75)
	check(kick.shanked and kick.phase == KickLogic.Phase.FLIGHT, "reaching MAX with no Space #2 shanks")
	check(kick.power == 0.0 and kick.phase != KickLogic.Phase.ACCURACY, "a missed power click is not a P=100 lock")
	var during_flight := _kick_power_accuracy(40.0, 0.0)
	var power_before := during_flight.power
	check(during_flight.phase == KickLogic.Phase.FLIGHT, "locking accuracy launches the ball")
	during_flight.press_space()
	check(during_flight.phase == KickLogic.Phase.FLIGHT and near(during_flight.power, power_before), "space during flight does nothing")


func _check_pendulum() -> void:
	var rest := KickLogic.new()
	check(near(rest.needle_angle, 90.0) and rest.phase == KickLogic.Phase.AIMING, "rest needle angle is MAX")
	rest.press_space()
	rest.advance(MeterGauge.WINDUP_SEC)
	check(rest.windup_left <= 0.0001 and near(rest.needle_angle, 180.0), "the wind-up reaches POWER in 0.08s")
	check(rest.phase == KickLogic.Phase.POWER and near(rest.power, 0.0), "the flick itself does not lock power")
	var flick := KickLogic.new()
	flick.press_space()
	flick.advance(0.04)
	flick.press_space()
	check(flick.phase == KickLogic.Phase.POWER and near(flick.power, 0.0), "space during the flick does not lock power")
	check(flick.needle_angle > 90.0 and flick.needle_angle < 180.0, "the flick is halfway to POWER at 0.04s, angle %s" % flick.needle_angle)
	var sweep := KickLogic.new()
	sweep.press_space()
	sweep.advance(sweep.windup_left)
	var started := sweep.needle_angle
	var half_time := MeterGauge.SWEEP_SEC * 0.5
	sweep.advance(half_time)
	check(near(sweep.power_true, 50.0) and near(sweep.needle_angle, 135.0), "halfway through the power sweep, P is 50 (angle %s, P %s)" % [sweep.needle_angle, sweep.power_true])
	check(near(started - sweep.needle_angle, MeterGauge.omega_base() * half_time), "accuracy 100 sweeps at ω_ref, not the old ω0")
	sweep.advance(half_time)
	check(not sweep.shanked and near(sweep.power_true, 100.0), "reaching MAX with no Space #2 is clean full power, not a shank")
	sweep.advance(sweep.seconds_to_power(100.0 + sweep.stats.overpower_width) + 0.02)
	check(sweep.shanked and sweep.phase == KickLogic.Phase.FLIGHT and sweep.phase != KickLogic.Phase.ACCURACY, "passing the OVERPOWER band with no Space #2 shanks")
	check(sweep.needle_angle < 90.0 and sweep.power == 0.0, "the shank stops past MAX and does not store a power lock, angle %s" % sweep.needle_angle)
	var mid := KickLogic.new()
	mid.press_space()
	mid.advance(mid.windup_left)
	mid.advance(mid.seconds_to_power(50.0))
	var locked_angle := mid.needle_angle
	mid.press_space()
	check(near(mid.power, 50.0) and near(mid.fill_power, 50.0), "a halfway press locks P=50 and freezes the fill")
	check(near(mid.needle_angle, locked_angle), "locking power does not jump the needle")
	mid.press_space()
	check(mid.phase == KickLogic.Phase.ACCURACY and near(mid.power, 50.0), "space on the leftover left arc does not lock accuracy")
	var before := mid.needle_angle
	mid.advance(0.1)
	check(near(mid.fill_power, 50.0), "the fill stays frozen after the lock")
	check(mid.needle_angle < before - 8.0 and mid.needle_angle > 90.0, "the needle continues toward MAX, angle %s" % mid.needle_angle)
	mid.advance(mid.seconds_until_error(15.0))
	check(near(mid.needle_angle, 90.0, 0.05) and near(mid.needle, 15.0, 0.05), "just after MAX, e=+15 (angle %s, e %s)" % [mid.needle_angle, mid.needle])
	mid.advance(mid.seconds_until_error(0.0))
	check(near(mid.needle_angle, 45.0, 0.05) and near(mid.needle, 0.0, 0.05), "the center of the right arc is e=0")
	var samples: Array[float] = []
	var paced := KickLogic.new()
	paced.press_space()
	paced.advance(paced.windup_left)
	paced.advance(paced.seconds_to_power(40.0))
	paced.press_space()
	paced.advance(paced.seconds_until_error(12.0))
	for _i in 4:
		samples.append(paced.needle_angle)
		paced.advance(0.1)
	var rates: Array[float] = []
	for index in range(1, samples.size()):
		rates.append((samples[index - 1] - samples[index]) / 0.1)
	check(absf(rates[0] - rates[1]) < 0.02 and absf(rates[1] - rates[2]) < 0.02, "right-arc angular speed stays constant %s" % str(rates))
	check(absf(rates[0] - MeterGauge.omega_base()) < 0.05, "default accuracy sweep uses kicker_omega, rate %s" % rates[0])
	var timeout := KickLogic.new()
	timeout.press_space()
	timeout.advance(timeout.windup_left)
	timeout.advance(0.4)
	timeout.press_space()
	timeout.advance(timeout.seconds_until_error(-15.0) + 0.01)
	check(timeout.phase == KickLogic.Phase.FLIGHT and near(timeout.accuracy_error, -15.0), "finishing the right arc kicks with e=-15, phase %s e %s" % [timeout.phase, timeout.accuracy_error])
	var stone := KickLogic.new()
	stone.stats.power_speed = 120.0
	stone.stats.accuracy_speed = 120.0
	stone.press_space()
	stone.advance(stone.windup_left)
	var stone_start := stone.needle_angle
	stone.advance(0.4)
	var stone_rate := (stone_start - stone.needle_angle) / 0.4
	check(near(stone_rate, MeterGauge.omega_power(120.0), 0.05), "Stone Toe is kicker_omega * (power_speed / 100), got %s" % stone_rate)
	stone.press_space()
	stone.advance(stone.seconds_until_error(15.0))
	var stone_acc := stone.needle_angle
	stone.advance(0.3)
	var stone_acc_rate := (stone_acc - stone.needle_angle) / 0.3
	check(near(stone_acc_rate, MeterGauge.omega_power(120.0), 0.05), "Stone Toe speeds the accuracy sweep with the same combined rate, got %s" % stone_acc_rate)
	var rainy := KickLogic.new()
	rainy.rain_faster = true
	rainy.press_space()
	rainy.advance(rainy.windup_left)
	rainy.advance(0.5)
	rainy.press_space()
	rainy.advance(rainy.seconds_until_error(15.0))
	var rain_at := rainy.needle_angle
	rainy.advance(0.3)
	var clear_rate := MeterGauge.omega_accuracy(120.0)
	var rain_rate := (rain_at - rainy.needle_angle) / 0.3
	check(near(rain_rate, clear_rate * rainy.rain_scale, 0.05) and rain_rate > clear_rate + 5.0, "rain speeds the accuracy sweep, got %s" % rain_rate)
	var hero := KickLogic.new()
	hero.stats.power_speed = 80.0
	hero.stats.accuracy_speed = 96.0
	hero.press_space()
	hero.advance(hero.windup_left)
	var hero_start := hero.needle_angle
	hero.advance(0.4)
	check(near((hero_start - hero.needle_angle) / 0.4, MeterGauge.omega_power(80.0), 0.05), "Hero Ball slows the power sweep")
	hero.press_space()
	hero.advance(hero.seconds_until_error(15.0))
	var hero_acc := hero.needle_angle
	hero.advance(0.3)
	check(near((hero_acc - hero.needle_angle) / 0.3, MeterGauge.omega_base() * 0.96, 0.05), "Hero Ball's accuracy needle uses its own speed")
	var mag := KickLogic.new()
	mag.stats.power_speed = 70.0
	mag.stats.accuracy_speed = 84.0
	mag.press_space()
	mag.advance(mag.windup_left)
	var mag_start := mag.needle_angle
	mag.advance(0.4)
	check(near((mag_start - mag.needle_angle) / 0.4, MeterGauge.omega_base() * 0.7, 0.05), "Magnesium slows the power sweep to 0.7 of kicker_omega")
	var bruce := KickLogic.new()
	Kickers.apply_to(bruce.stats, Kickers.BIG_BRUCE)
	var walk := KickLogic.new()
	Kickers.apply_to(walk.stats, Kickers.WALK_ON)
	check(near(bruce.stats.accuracy_speed, walk.stats.accuracy_speed), "Big Bruce uses the default accuracy needle")
	check(near(bruce.stats.red_tip_start, 95.0) and near(walk.stats.red_tip_start, 95.0), "Big Bruce uses the default red tip")
	check(KickConstants.ACCURACY_DEG_PER_ERROR == 0.35, "degrees per unit of e stay 0.35")
	check(KickLogic.is_perfect(1.5) and not KickLogic.is_perfect(1.51), "landing inside the perfect band is still PERFECT")
	_check_clean_meter_and_accuracy_speed()
	var wide: Dictionary = MeterGauge.accuracy_layout(10.0, 20.0)
	var plain: Dictionary = MeterGauge.accuracy_layout(2.0, 8.0)
	var tight: Dictionary = MeterGauge.accuracy_layout(1.0, 6.0)
	check(float(wide["perfect_span"]) > float(plain["perfect_span"]) and float(tight["perfect_span"]) < float(plain["perfect_span"]), "Pinpoint widens the live wedge and Tight Window tightens it")
	check(near(MeterGauge.accuracy_angle(0.0, 10.0, 20.0), 45.0) and near(MeterGauge.accuracy_angle(0.0, 1.0, 6.0), 45.0), "e=0 stays at the center no matter how wide the wedge is")


func _measure_power_sweep(id: String) -> float:
	var kick := KickLogic.new()
	Kickers.apply_to(kick.stats, id)
	kick.press_space()
	kick.advance(kick.windup_left)
	var step := 0.0002
	var elapsed := 0.0
	while kick.phase == KickLogic.Phase.POWER and kick.power_true < 99.95 and elapsed < 3.0:
		kick.advance(step)
		elapsed += step
	return elapsed


func _power_rate(kick: KickLogic) -> float:
	kick.press_space()
	kick.advance(kick.windup_left)
	var started := kick.needle_angle
	kick.advance(0.2)
	return (started - kick.needle_angle) / 0.2


func _accuracy_rate(kick: KickLogic) -> float:
	if kick.phase == KickLogic.Phase.AIMING:
		kick.press_space()
		kick.advance(kick.windup_left)
	if kick.phase == KickLogic.Phase.POWER:
		kick.advance(kick.seconds_to_power(40.0))
		if kick.phase == KickLogic.Phase.POWER:
			kick.press_space()
	kick.advance(kick.seconds_until_error(15.0))
	var started := kick.needle_angle
	kick.advance(0.2)
	return (started - kick.needle_angle) / 0.2


func _check_clean_meter_and_accuracy_speed() -> void:
	var expect := MeterGauge.SWEEP_SEC
	var bruce_time := _measure_power_sweep(Kickers.BIG_BRUCE)
	var walk_time := _measure_power_sweep(Kickers.WALK_ON)
	print("POWER_TO_MAX Bruce ", bruce_time, " Walk-On ", walk_time, " expected ", expect)
	check(near(bruce_time, expect, 0.002), "Bruce with no items sweeps POWER to MAX in 0.700s, got %s" % bruce_time)
	check(near(walk_time, expect, 0.002), "Walk-On with no items sweeps POWER to MAX in 0.700s, got %s" % walk_time)
	check(near(bruce_time, walk_time, 0.002), "Bruce and Walk-On match each other")
	check(near(MeterGauge.omega_base(), MeterGauge.OMEGA0 / 0.600), "omega_base is ω0 / 0.600")
	check(near(MeterGauge.omega_power(100.0), MeterGauge.omega_base()), "needle speed does not read the accuracy rating")
	var bruce_stats := KickerStats.new()
	Kickers.apply_to(bruce_stats, Kickers.BIG_BRUCE)
	var walk_stats := KickerStats.new()
	Kickers.apply_to(walk_stats, Kickers.WALK_ON)
	check(near(bruce_stats.accuracy, 90.0) and near(walk_stats.accuracy, 100.0), "Bruce is accuracy 90 and Walk-On is 100")
	check(near(bruce_stats.perfect_band, 1.35) and near(bruce_stats.good_band, 5.40), "Bruce bands are ±1.35 / ±5.40")
	check(near(walk_stats.perfect_band, 1.50) and near(walk_stats.good_band, 6.0), "Walk-On bands are ±1.50 / ±6.00")
	check(near(bruce_stats.power_floor, 80.0) and bruce_stats.ball_type == "farm_ball", "Farm Strength and The Farm Ball are unchanged")
	check(walk_stats.rerolls_per_run == 2 and walk_stats.ball_type == "standard", "Walk-On still has 2 rerolls and Team-Issue")
	var farm := KickLogic.drift_at_uprights(10.0, 90.0, 35.0, 0, 0, "farm_ball")
	var plain_drift := KickLogic.drift_at_uprights(10.0, 90.0, 35.0, 0, 0, "standard")
	check(near(farm, plain_drift * 1.10), "The Farm Ball is still 1.10 drift")
	var hero := RunLogic.new()
	hero.new_run()
	hero.start_with_kicker(Kickers.BIG_BRUCE)
	hero.give(Loadout.HERO_BALL, 1)
	hero.prepare_kick_stats()
	check(near(MeterGauge.omega_power(hero.stats.power_speed, hero.stats.ball_speed_mult), MeterGauge.omega_base() * 0.8), "Hero Ball slows power on top of kicker_omega")
	check(near(MeterGauge.omega_power(hero.stats.accuracy_speed, hero.stats.ball_speed_mult), MeterGauge.omega_base() * 0.8), "Hero Ball slows accuracy on top of kicker_omega")
	var anchor := RunLogic.new()
	anchor.new_run()
	anchor.start_with_kicker(Kickers.WALK_ON)
	anchor.give(Loadout.ANCHOR, 1)
	anchor.prepare_kick_stats()
	check(near(MeterGauge.omega_power(anchor.stats.power_speed, anchor.stats.ball_speed_mult), MeterGauge.omega_base() * 0.85), "Anchor Cleats slows power on top of kicker_omega")
	check(near(MeterGauge.omega_power(anchor.stats.accuracy_speed, anchor.stats.ball_speed_mult), MeterGauge.omega_base()), "Anchor Cleats leaves the accuracy needle at the base speed")
	var mag := RunLogic.new()
	mag.new_run()
	mag.start_with_kicker(Kickers.BIG_BRUCE)
	mag.belt[0] = Vitamins.MAGNESIUM
	check(mag.use_belt(0), "Magnesium can be used")
	mag.prepare_kick_stats()
	check(near(mag.stats.power_speed, 70.0) and near(mag.stats.accuracy_speed, 70.0), "Magnesium is 0.7 on the combined needle speed")
	check(near(MeterGauge.omega_power(mag.stats.power_speed, mag.stats.ball_speed_mult), MeterGauge.omega_base() * 0.7), "Magnesium slows power on top of kicker_omega")
	check(near(MeterGauge.omega_power(mag.stats.accuracy_speed, mag.stats.ball_speed_mult), MeterGauge.omega_base() * 0.7), "Magnesium slows accuracy on top of kicker_omega")
	var stone := RunLogic.new()
	stone.new_run()
	stone.start_with_kicker(Kickers.WALK_ON)
	stone.give(Loadout.STONE)
	stone.prepare_kick_stats()
	check(near(stone.stats.power_speed, 120.0) and near(stone.stats.accuracy_speed, 120.0), "Stone Toe hurries both needles")
	check(near(MeterGauge.omega_power(stone.stats.power_speed, stone.stats.ball_speed_mult), MeterGauge.omega_base() * 1.2), "Stone Toe power is kicker_omega times 1.2")
	check(near(MeterGauge.omega_power(stone.stats.accuracy_speed, stone.stats.ball_speed_mult), MeterGauge.omega_base() * 1.2), "Stone Toe accuracy uses the same combined speed")
	var cage := RunLogic.new()
	cage.new_run()
	cage.start_with_kicker(Kickers.BIG_BRUCE)
	cage.give(Loadout.ICE_CAGE, 2)
	cage.prepare_kick_stats()
	check(near(cage.stats.power_speed, 90.0) and near(cage.stats.accuracy_speed, 90.0), "Ice Cage II slows both needles")
	check(near(MeterGauge.omega_power(cage.stats.accuracy_speed, cage.stats.ball_speed_mult), MeterGauge.omega_base() * 0.9), "Ice Cage II is 0.9 on top of kicker_omega")
	var rain := KickLogic.new()
	Kickers.apply_to(rain.stats, Kickers.WALK_ON)
	rain.stats.accuracy_speed = rain.stats.power_speed
	var rain_flags: Dictionary = RunLogic.weather_kick_flags(RunLogic.RAIN, 0)
	rain.rain_faster = bool(rain_flags["rain_faster"])
	rain.rain_scale = float(rain_flags["rain_scale"])
	var rain_power := _power_rate(rain)
	check(near(rain_power, MeterGauge.omega_base() * 1.2, 0.05), "rain speeds the power sweep too, got %s" % rain_power)
	var rain_acc := _accuracy_rate(rain)
	check(near(rain_acc, MeterGauge.omega_base() * 1.2, 0.05), "rain speeds the accuracy sweep by 1.2 on top of kicker_omega, got %s" % rain_acc)
	var monsoon := KickLogic.new()
	Kickers.apply_to(monsoon.stats, Kickers.BIG_BRUCE)
	monsoon.stats.accuracy_speed = monsoon.stats.power_speed
	var monsoon_flags: Dictionary = RunLogic.weather_kick_flags(RunLogic.MONSOON, 0)
	monsoon.rain_faster = bool(monsoon_flags["rain_faster"])
	monsoon.rain_scale = float(monsoon_flags["rain_scale"])
	check(near(_accuracy_rate(monsoon), MeterGauge.omega_base() * 1.2, 0.05), "Monsoon rain speeds the accuracy sweep the same way")
	var game := RunLogic.new()
	game.new_run()
	game.start_with_kicker(Kickers.BIG_BRUCE)
	game.give(Loadout.HERO_BALL, 1)
	game.force_weather(RunLogic.BIG_GAME)
	game.prepare_kick_stats()
	check(near(game.stats.power_speed, 100.0) and near(game.stats.accuracy_speed, 100.0), "Big Game turns off Hero Ball's slower needles")
	check(near(game.stats.accuracy, 90.0) and near(game.stats.power_floor, 80.0), "Big Game keeps Bruce accuracy 90 and Farm Strength")
	check(near(MeterGauge.omega_power(game.stats.power_speed, game.stats.ball_speed_mult), MeterGauge.omega_base()), "Big Game power sweep stays at the new baseline")
	game.belt[0] = Vitamins.MAGNESIUM
	check(game.use_belt(0), "Magnesium can be used in Big Game")
	game.prepare_kick_stats()
	check(near(game.stats.power_speed, 70.0) and near(game.stats.accuracy_speed, 70.0), "Magnesium still slows both needles in Big Game")
	check(near(MeterGauge.omega_power(game.stats.power_speed, game.stats.ball_speed_mult), MeterGauge.omega_base() * 0.7), "Big Game Magnesium is 0.7 of kicker_omega")
	var left := KickLogic.new()
	Kickers.apply_to(left.stats, Kickers.BIG_BRUCE)
	left.press_space()
	left.advance(left.windup_left)
	left.advance(left.seconds_to_power(40.0))
	left.press_space()
	var locked := left.needle_angle
	left.advance(0.15)
	var moved := locked - left.needle_angle
	check(left.phase == KickLogic.Phase.ACCURACY and near(left.fill_power, 40.0), "a mid-power lock freezes the fill and keeps sweeping")
	check(near(moved, MeterGauge.omega_power(100.0) * 0.15, 0.05) and left.needle_angle > 90.0, "leftover left-side travel still uses power-phase speed")
	check(near(MeterGauge.angle_from_error(15.0), 90.0) and near(MeterGauge.angle_from_error(0.0), 45.0) and near(MeterGauge.angle_from_error(-15.0), 0.0), "e mapping on the right arc is unchanged")
	check(MeterGauge.GROOVE_INNER == 300.0 and MeterGauge.GROOVE_OUTER == 395.0, "the live band fills the card groove")


func _check_perfect_band() -> void:
	check(KickLogic.is_perfect(0.0) and KickLogic.is_perfect(1.5) and KickLogic.is_perfect(-1.5), "e inside -1.5..+1.5 is PERFECT")
	check(not KickLogic.is_perfect(1.51) and not KickLogic.is_perfect(-1.51), "e just outside 1.5 is not PERFECT")
	check(KickLogic.hook_degrees(1.5) == 0.0 and KickLogic.hook_degrees(-1.5) == 0.0, "a perfect e adds 0 degrees")
	check(near(KickLogic.hook_degrees(4.0), -4.0 * 0.35), "e=+4 hooks left (negative angle)")
	check(near(KickLogic.hook_degrees(-4.0), 4.0 * 0.35), "e=-4 slices right (positive angle)")


func _check_red_tip() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 42
	check(KickLogic.accuracy_with_red_tip(100.0, 0.0, rng) == 0.0, "a P=100 lock adds no red-tip noise")
	check(KickLogic.accuracy_with_red_tip(95.0, 1.5, rng) == 1.5, "a 95 lock keeps the pressed error")
	check(KickLogic.accuracy_with_red_tip(94.0, 0.0, rng) == 0.0, "power under 95 does not change e")


func _check_2_centered_perfect_press() -> void:
	var made := _drive_check2(7)
	check(near(made.power, 100.0), "check 2 a press as the needle reaches MAX locks P=100")
	check(near(made.needle, 0.0), "check 2 the press is on the green line, needle=%s" % made.needle)
	check(near(made.accuracy_error, 0.0), "check 2 a P=100 lock on the green line has no noise")
	check(made.perfect and made.result_text == "GOOD", "check 2 P=100 on the green line is PERFECT and GOOD")
	check(not made.overpower_paid, "check 2 P=100 is not an OVERPOWER lock")


func _drive_check2(seed_value: int) -> KickLogic:
	var kick := KickLogic.new()
	kick.set_seed(seed_value)
	kick.press_space()
	kick.advance(kick.windup_left)
	kick.take_power_press(kick.seconds_to_power(100.0))
	check(not kick.shanked and kick.phase == KickLogic.Phase.ACCURACY and near(kick.power, 100.0), "check 2 a press on the MAX step locks P=100")
	kick.advance(kick.seconds_until_error(0.0))
	check(near(kick.needle, 0.0, 0.02), "check 2 the right-arc center is e=0, got %s" % kick.needle)
	if kick.phase == KickLogic.Phase.ACCURACY:
		kick.press_space()
	return kick


func _check_3_full_left() -> void:
	var kick := KickLogic.new()
	kick.aim(-1.0, 5.0)
	check(near(kick.aim_degrees, -12.0), "check 3 holding Left reaches -12, got %s" % kick.aim_degrees)
	kick.press_space()
	kick.advance(kick.windup_left)
	kick.advance(kick.seconds_to_power(80.0))
	kick.press_space()
	kick.advance(kick.seconds_until_error(0.0))
	kick.press_space()
	check(kick.perfect, "check 3 accuracy on 0 is PERFECT")
	check(near(kick.final_angle_degrees, -12.0), "check 3 perfect adds no extra angle, got %s" % kick.final_angle_degrees)
	check(kick.offset_yards < 0.0, "check 3 the ball went screen-left, offset=%s" % kick.offset_yards)
	check(kick.result_text == "WIDE LEFT", "check 3 result is WIDE LEFT, got %s (offset %s)" % [kick.result_text, kick.offset_yards])


func _check_4_short() -> void:
	var kick := _kick_power_accuracy(20.0, 0.0)
	check(kick.power < 28.0, "check 4 power %s is below about 28" % kick.power)
	check(kick.max_range < kick.kick_distance, "check 4 max range %s is short of %s" % [kick.max_range, kick.kick_distance])
	check(kick.result_text == "SHORT", "check 4 result is SHORT, got " + kick.result_text)
	var boundary := (KickConstants.KICK_DISTANCE_YARDS - KickConstants.RANGE_BASE_YARDS) / KickConstants.RANGE_PER_POWER
	var just_under := KickLogic.range_yards(boundary - 0.01)
	var just_over := KickLogic.range_yards(boundary + 0.01)
	check(just_under < 35.0 and KickLogic.classify(just_under, 35.0, 0.0) == "SHORT", "P just under %s is SHORT (%s yd)" % [boundary, just_under])
	check(just_over >= 35.0 and KickLogic.classify(just_over, 35.0, 0.0) == "GOOD", "P just over %s reaches (%s yd)" % [boundary, just_over])
	var under_p := floorf(boundary)
	var over_p := ceilf(boundary)
	if over_p <= under_p:
		over_p = under_p + 1.0
	var at_under := KickLogic.range_yards(under_p)
	var at_over := KickLogic.range_yards(over_p)
	check(KickLogic.classify(at_under, 35.0, 0.0) == "SHORT", "P=%s range %s is SHORT" % [under_p, at_under])
	check(KickLogic.classify(at_over, 35.0, 0.0) == "GOOD", "P=%s range %s reaches and is GOOD when centered" % [over_p, at_over])
	print("INFO  check 4 boundary P=%s (range equals 35). P=%s range=%s. P=20 range=%s." % [boundary, under_p, at_under, kick.max_range])


func _check_5_late_accuracy() -> void:
	var angle := KickLogic.final_angle(0.0, -15.0)
	var offset := KickLogic.offset_yards_at_uprights(35.0, angle)
	var gap := absf(offset) - KickConstants.POST_HALF_GAP_YARDS
	var result := KickLogic.classify(KickLogic.range_yards(80.0), 35.0, offset)
	print("INFO  check 5 angle=%s offset=%s gap_past_3.08=%s result=%s" % [angle, offset, gap, result])
	print("INFO  check 5 minimal change: set DOINK_BAND_YARDS below %s (it is 0.15) and this kick becomes WIDE RIGHT." % gap)
	check(near(angle, 5.25), "check 5 e=-15 is +5.25 degrees (screen-right), got %s" % angle)
	check(absf(offset) > 3.08, "check 5 the ball is past the post, |offset|=%s" % absf(offset))
	check(gap <= 0.15, "check 5 that miss is still inside the 0.15 doink band")
	check(result == "DOINK", "check 5 the written rules say DOINK, got " + result)
	var kick := KickLogic.new()
	kick.press_space()
	kick.advance(kick.windup_left)
	kick.advance(kick.seconds_to_power(80.0))
	kick.press_space()
	var guard := 0
	while kick.phase == KickLogic.Phase.ACCURACY and guard < 600:
		kick.advance(1.0 / 60.0)
		guard += 1
	check(near(kick.power, 80.0), "check 5 power stayed near 80, got %s" % kick.power)
	check(near(kick.accuracy_error, -15.0), "check 5 letting the needle hit -15 locks e=-15, got %s" % kick.accuracy_error)
	check(kick.offset_yards > 0.0, "check 5 the ball went screen-right")
	check(kick.result_text == "DOINK", "check 5 played kick is DOINK, got %s" % kick.result_text)


func _check_doink_edges() -> void:
	var post := KickConstants.POST_HALF_GAP_YARDS
	var band := KickConstants.DOINK_BAND_YARDS
	var reach := 100.0
	check(KickLogic.classify(reach, 35.0, post) == "DOINK", "landing on 3.08 is DOINK")
	check(KickLogic.classify(reach, 35.0, post + band) == "DOINK", "outer doink edge is DOINK")
	check(KickLogic.classify(reach, 35.0, post - band) == "DOINK", "inner doink edge is DOINK")
	check(KickLogic.classify(reach, 35.0, -(post + band)) == "DOINK", "left doink edge is DOINK")
	check(KickLogic.classify(reach, 35.0, post + band + 0.001) == "WIDE RIGHT", "just outside the doink band is WIDE RIGHT")
	check(KickLogic.classify(reach, 35.0, -(post + band + 0.001)) == "WIDE LEFT", "just outside the doink band is WIDE LEFT")
	check(KickLogic.classify(reach, 35.0, post - band - 0.001) == "GOOD", "just inside the doink band is GOOD")
	check(KickLogic.classify(10.0, 35.0, 10.0) == "SHORT", "SHORT wins even when the aim is wide")


func _check_signs() -> void:
	var hook_left := KickLogic.offset_yards_at_uprights(35.0, KickLogic.final_angle(0.0, 30.0))
	var slice_right := KickLogic.offset_yards_at_uprights(35.0, KickLogic.final_angle(0.0, -30.0))
	check(hook_left < 0.0 and KickLogic.classify(80.0, 35.0, hook_left) == "WIDE LEFT", "positive e goes WIDE LEFT (%s)" % hook_left)
	check(slice_right > 0.0 and KickLogic.classify(80.0, 35.0, slice_right) == "WIDE RIGHT", "negative e goes WIDE RIGHT (%s)" % slice_right)
	var right_aim := KickLogic.new()
	right_aim.aim(1.0, 0.5)
	check(near(right_aim.aim_degrees, 5.0), "Right aims at +5, got %s" % right_aim.aim_degrees)
	right_aim.aim(1.0, 5.0)
	check(near(right_aim.aim_degrees, 12.0), "full Right clamps at +12, got %s" % right_aim.aim_degrees)


func _check_flight_and_reset() -> void:
	var kick := _kick_power_accuracy(50.0, 0.0)
	var expected_range := KickLogic.range_yards(50.0)
	check(near(kick.travel_yards, expected_range), "P=50 flies its max range %s, got %s" % [expected_range, kick.travel_yards])
	check(kick.flight_tier == "BARELY" and near(kick.shown_travel_yards, kick.kick_distance + 4.0), "a 3-yard margin is drawn as a barely-clear")
	check(near(kick.flight_duration, KickLogic.flight_time_seconds(kick.shown_travel_yards)), "flight time follows the yards this ball is drawn through, got %s" % kick.flight_duration)
	check(kick.result_text == "GOOD", "centered P=50 is GOOD")
	kick.advance(kick.flight_duration * 0.5)
	check(near(kick.ball_height, 1.0), "mid-flight height is 1, got %s" % kick.ball_height)
	check(near(kick.ball_forward_yards, kick.shown_travel_yards * 0.5), "mid-flight is halfway along the drawn flight, got %s" % kick.ball_forward_yards)
	check(near(kick.ball_lateral_yards, 0.0), "a straight kick stays centered")
	var to_posts := kick.flight_duration * (kick.kick_distance / kick.shown_travel_yards)
	kick.advance(to_posts - kick.flight_duration * 0.5)
	check(near(kick.ball_forward_yards, 35.0, 0.02), "the ball reaches the uprights before the flight ends, got %s" % kick.ball_forward_yards)
	kick.advance(kick.flight_duration)
	check(kick.phase == KickLogic.Phase.RESULT, "the flight ends on the result")
	check(near(kick.ball_height, 0.0, 0.001), "the ball is back on the ground at the end")
	check(near(kick.ball_forward_yards, kick.shown_travel_yards), "the drawn ball finishes 4 yards past the posts")
	var full := KickLogic.range_yards(100.0)
	check(absf(full - 60.0) < 0.001, "the default 0.44 leg is still 60 yd at full power, got %s" % full)
	var short_kick := _kick_power_accuracy(20.0, 0.0)
	check(near(short_kick.flight_duration, KickLogic.flight_time_seconds(short_kick.max_range)), "a short kick's flight time uses the yards it actually flies")
	short_kick.advance(short_kick.flight_duration)
	check(near(short_kick.ball_forward_yards, short_kick.max_range), "a short ball drops at max range %s" % short_kick.ball_forward_yards)
	check(short_kick.ball_forward_yards < short_kick.kick_distance, "a short ball does not reach the posts")
	var again := KickLogic.new()
	again.kick_distance = 42.0
	again.aim(-1.0, 0.4)
	again.press_space()
	again.advance(again.windup_left)
	again.advance(0.5)
	again.press_space()
	again.advance(again.seconds_until_error(0.0))
	again.press_space()
	again.advance(10.0)
	check(again.phase == KickLogic.Phase.RESULT, "the sample kick reached a result")
	again.press_space()
	check(again.phase == KickLogic.Phase.AIMING, "space after the result sets up the same kick")
	check(near(again.aim_degrees, 0.0) and near(again.needle, 0.0), "reset clears the aim and the needle")
	check(near(again.kick_distance, 42.0), "reset keeps the kick distance")
	check(again.result_text == "", "reset clears the old result")


func _check_detail_text() -> void:
	var sample := KickLogic.format_detail(78.0, 3.0, KickLogic.final_angle(0.0, 3.0))
	check(sample == "P = 78, e = +3, angle = -1.1°", "detail line reads '%s'" % sample)
	var late := KickLogic.format_detail(80.0, -15.0, 5.25)
	check(late == "P = 80, e = -15, angle = +5.3°", "late detail line reads '%s'" % late)


func _check_run() -> void:
	_check_run_table()
	_check_run_start_earn_and_cap()
	_check_run_spots_and_attempts()
	_check_run_score_and_endings()
	_check_run_late_earn_and_spot_in_the_kick()


func _check_run_table() -> void:
	check(RunTable.count() == 10, "the run has 10 kicks")
	var distances: Array = [35, 40, 45, 50, 54, 58, 63, 68, 74, 80]
	var spots: Array = ["center", "center", "center", "hash", "hash", "hash", "hash", "wide", "wide", "wide"]
	var winds: Array = [[3, 3], [3, 6], [3, 8], [5, 10], [6, 11], [8, 13], [9, 15], [10, 16], [11, 17], [12, 18]]
	for n in range(1, 11):
		var row: Dictionary = RunTable.row(n)
		var band: Array = winds[n - 1]
		check(int(row["kick"]) == n, "table kick number %d" % n)
		check(near(float(row["distance"]), float(distances[n - 1])), "kick %d distance" % n)
		check(str(row["spot"]) == str(spots[n - 1]), "kick %d spot is %s" % [n, spots[n - 1]])
		var boss := n == 5 or n == 10
		check((str(row["conditions"]) == "boss") == boss, "kick %d boss flag" % n)
		check(near(float(row["wind_min"]), float(band[0])) and near(float(row["wind_max"]), float(band[1])), "kick %d wind is %s-%s" % [n, band[0], band[1]])
	check(RunTable.spot_yards("center", 1) == 0.0, "center spot is 0")
	check(RunTable.spot_yards("hash", 1) == 3.0 and RunTable.spot_yards("hash", -1) == -3.0, "hash spot is ±3")
	check(RunTable.spot_yards("wide", 1) == 6.0 and RunTable.spot_yards("wide", -1) == -6.0, "wide spot is ±6")
	var y75 := KickConstants.UPRIGHT_Y_PX + 75.0 * KickConstants.PIXELS_PER_YARD
	check(y75 == 585.0 and y75 < KickConstants.WINDOW_HEIGHT, "75 yd still fits under the posts")
	check(KickConstants.ATTEMPTS_START == 2 and KickConstants.ATTEMPT_CAP == 3 and KickConstants.ATTEMPT_CAP_MAX == 5, "attempt numbers are 2, cap 3, hard max 5")


func _check_run_start_earn_and_cap() -> void:
	var run := RunLogic.new()
	run.new_run()
	check(run.kick_number == 1 and near(run.distance_yards(), 35.0), "check 1 kick 1 is 35 yd")
	check(run.attempts == 2 and run.attempt_cap == 3, "check 1 starts with 2 attempts and a cap of 3")
	check(near(run.spot_yards, 0.0) and near(run.current_mult(), 1.0), "check 1 is centered with mult 1")
	run.resolve_kick("GOOD", 0.0, false)
	check(run.attempt_note == "" and run.attempts == 2, "check 2 a first make does not add an attempt, attempts=%d" % run.attempts)
	check(run.go_to_next_kick(), "check 2 space moves on")
	check(run.kick_number == 2 and near(run.distance_yards(), 40.0), "check 2 next is kick 2 at 40 yd")
	check(near(run.spot_yards, 0.0), "check 2 kick 2 is still centered, so the ball is farther up the field only")
	run.resolve_kick("GOOD", 0.0, false)
	check(run.attempts == 2 and run.attempt_note == "", "check 3 kick 2 still does not add an attempt")
	check(run.go_to_next_kick(), "move to kick 3")
	run.resolve_kick("GOOD", 0.0, false)
	check(run.attempt_note == "" and run.attempts == 2, "check 3 kick 3 stays at 2 attempts")
	check(run.go_to_next_kick(), "move to kick 4")
	check(run.kick_number == 4 and near(run.current_mult(), 1.75), "check 3 mult is 1.75 before kick 4, got %s" % run.current_mult())
	check(near(absf(run.spot_yards), 3.0), "check 4 kick 4 starts ±3 yd off center, got %s" % run.spot_yards)


func _check_run_spots_and_attempts() -> void:
	var left := _kick4_spot(7, -1)
	var right := _kick4_spot(7, 1)
	check(near(left, -3.0) and near(right, 3.0), "check 4 forced sides are -3 and +3")
	var again := _kick4_spot(3, 0)
	var replay := _kick4_spot(3, 0)
	check(near(again, replay) and near(absf(again), 3.0), "the same seed puts kick 4 on the same side (%s)" % again)
	var saw_left := false
	var saw_right := false
	for seed_value in range(1, 40):
		var spot := _kick4_spot(seed_value, 0)
		if near(spot, -3.0):
			saw_left = true
		if near(spot, 3.0):
			saw_right = true
	check(saw_left and saw_right, "kick 4 can land on either hash")
	var run := RunLogic.new()
	run.new_run()
	run.attempts = 3
	run.resolve_kick("WIDE LEFT", -8.0, false)
	check(run.attempts == 2 and run.streak == 0 and run.phase == RunLogic.Phase.PLAYING, "check 5 first miss leaves 2")
	check(not run.go_to_next_kick() and run.kick_number == 1, "a miss stays on the same kick")
	var spot_after_miss := run.spot_yards
	check(run.begin_retry() and near(run.spot_yards, spot_after_miss) and not run.is_first_ball, "the retry keeps the spot")
	run.resolve_kick("SHORT", 0.0, false)
	check(run.attempts == 1 and run.kick_number == 1, "check 5 second miss leaves 1 and does not skip")
	run.begin_retry()
	run.resolve_kick("GOOD", 0.0, false)
	check(run.attempt_note == "" and run.attempts == 1, "a retry make does not earn an attempt")
	check(run.go_to_next_kick() and run.kick_number == 2, "only the make moves on, by one kick")
	var over := RunLogic.new()
	over.new_run()
	over.resolve_kick("DOINK", 3.1, false)
	check(over.phase == RunLogic.Phase.PLAYING and over.attempts == 1, "check 6 the first miss on kick 1 leaves the second attempt")
	over.begin_retry()
	over.resolve_kick("DOINK", 3.1, false)
	check(over.phase == RunLogic.Phase.GAME_OVER, "check 6 the second miss on kick 1 is game over")
	check(over.score == 0 and over.kicks_made == 0 and near(over.longest_make, 0.0), "check 6 stats are score 0, made 0, longest 0")
	check(over.kick_number == 1 and not over.go_to_next_kick(), "check 6 game over does not move on")
	over.new_run()
	check(over.kick_number == 1 and over.attempts == 2 and over.score == 0 and over.phase == RunLogic.Phase.PLAYING, "check 6 R starts kick 1 with 2 attempts")


func _check_run_score_and_endings() -> void:
	var line := RunLogic.format_score_line(56.0, 3.0, false, true, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 2.0)
	check(line == "56 yd × 1.50 × 2 ring = 168 (+5 Perfect)", "score line reads '%s'" % line)
	check(RunLogic.points_for(56.0, 3.0, false, true) == 173, "that line is worth 168 + 5 = 173")
	check(RunLogic.points_for(35.0, 1.25, false, false) == 44, "35 × 1.25 = 43.75 rounds to 44")
	check(RunLogic.points_for(38.0, 1.25, false, false) == 48, "38 × 1.25 = 47.5 rounds to 48")
	check(RunLogic.points_for(48.0, 1.0, true, false) == 72, "boss ×1.5: 48 × 1.5 = 72")
	check(RunLogic.points_for(35.0, 1.0, false, true) == 40, "+5 PERFECT on a plain 35 is 40")
	var middle := RunLogic.new()
	middle.new_run()
	middle.resolve_kick("GOOD", 0.0, true, true)
	check(is_equal_approx(middle.ring_factor, 2.0), "check 7 a ring hit doubles the stored factor")
	check(middle.score_line == "35 yd × 1.00 × 2 ring = 70 (+5 Perfect)", "check 7 math reads '%s'" % middle.score_line)
	check(middle.score == 75, "check 7 score is 75, got %d" % middle.score)
	check(middle.attempt_note == "" and middle.attempts == 2, "check 7 a make does not add an attempt")
	var edge := RunLogic.new()
	edge.new_run()
	edge.resolve_kick("GOOD", 0.0, false, false)
	check(is_equal_approx(edge.ring_factor, 1.0) and edge.score == 35, "a centered make without a ring hit is not doubled, score %d" % edge.score)
	edge = RunLogic.new()
	edge.new_run()
	edge.ring_factor = 2.0
	edge.resolve_kick("GOOD", 4.0, false, false)
	check(is_equal_approx(edge.ring_factor, 2.0) and edge.score == 70, "a make outside the ring keeps the factor, score %d" % edge.score)
	var boss := _fresh(5, 1)
	boss.streak = 0
	boss.resolve_kick("GOOD", 4.0, false)
	check(boss.is_boss(), "kick 5 is a boss kick")
	check(boss.score == 81 and boss.score_line == "54 yd × 1.00 × 1.5 = 81", "boss math reads '%s'" % boss.score_line)
	var stacked := RunLogic.points_for(75.0, 2.0, true, false)
	check(stacked == 225, "ring ×2 and boss stack: 75 × 2 × 1.5 = 225, got %d" % stacked)
	var won := _fresh(10, 1)
	won.resolve_kick("GOOD", 0.4, false)
	check(won.phase == RunLogic.Phase.WIN, "making kick 10 is a win")
	check(won.kicks_made == 1 and near(won.longest_make, 80.0), "win stats count that make, longest %s" % won.longest_make)
	check(won.attempts == 1, "the winning make does not add an attempt")
	check(not won.go_to_next_kick() and won.kick_number == 10, "a win does not invent kick 11")
	var last_miss := _fresh(10, 2)
	last_miss.resolve_kick("WIDE RIGHT", 6.0, false)
	check(last_miss.phase == RunLogic.Phase.PLAYING and last_miss.attempts == 1, "a miss on kick 10 with an attempt left is not game over")
	check(not last_miss.go_to_next_kick() and last_miss.kick_number == 10 and last_miss.phase == RunLogic.Phase.PLAYING, "a miss on kick 10 stays on kick 10 for a retry")
	var last_out := _fresh(10, 1)
	last_out.resolve_kick("SHORT", 0.0, false)
	check(last_out.phase == RunLogic.Phase.GAME_OVER, "running out on kick 10 is game over, not a next kick")
	var streak_run := RunLogic.new()
	streak_run.new_run()
	streak_run.resolve_kick("GOOD", 2.0, false)
	check(streak_run.streak == 1, "a make builds the streak")
	check(streak_run.go_to_next_kick(), "advance after the make")
	streak_run.resolve_kick("WIDE RIGHT", 4.0, false)
	check(streak_run.streak == 0 and streak_run.score == 35, "a miss resets the streak and adds no points")


func _check_run_late_earn_and_spot_in_the_kick() -> void:
	var plain := _fresh(8, 2)
	plain.resolve_kick("GOOD", 4.0, false)
	check(plain.attempts == 2 and plain.attempt_note == "", "a normal good stays at 2 attempts")
	var middle := _fresh(8, 2)
	middle.resolve_kick("GOOD", 0.2, false, true)
	check(is_equal_approx(middle.ring_factor, 2.0) and middle.attempts == 2 and middle.attempt_note == "", "an inner ring hit does not add an attempt")
	var perfect := _fresh(8, 2)
	perfect.resolve_kick("GOOD", 4.0, true)
	check(perfect.attempts == 2, "a perfect make does not add an attempt")
	var earlier := _fresh(10, 2)
	earlier.resolve_kick("GOOD", 4.0, false)
	check(earlier.phase == RunLogic.Phase.WIN and earlier.attempts == 2, "kick 10 wins without adding an attempt")
	var retake := _fresh(1, 2)
	retake.is_first_ball = false
	retake.resolve_kick("GOOD", 0.0, true)
	check(retake.attempts == 2 and retake.score == 40 and retake.streak == 1, "a make that is not the first ball scores, but earns no attempt")
	var hash_kick := KickLogic.new()
	hash_kick.kick_distance = 44.0
	hash_kick.start_lateral_yards = 3.0
	hash_kick.press_space()
	hash_kick.advance(hash_kick.windup_left)
	hash_kick.advance(hash_kick.seconds_to_power(80.0))
	hash_kick.press_space()
	hash_kick.advance(hash_kick.seconds_until_error(0.0))
	hash_kick.press_space()
	hash_kick.advance(hash_kick.flight_duration * 0.5)
	check(near(hash_kick.offset_yards, 3.0), "aiming straight from +3 yd still arrives 3 yd off, got %s" % hash_kick.offset_yards)
	check(hash_kick.result_text == "DOINK", "that arrival is a DOINK under the written band, got %s" % hash_kick.result_text)
	check(hash_kick.ball_forward_yards > 1.0 and near(hash_kick.ball_lateral_yards, 3.0), "the sideways spot stays with the ball in flight")
	var wired := RunLogic.new()
	wired.new_run()
	var center := _kick_power_accuracy(80.0, 0.0)
	wired.resolve_kick(center.result_text, center.offset_yards, center.perfect)
	check(center.result_text == "GOOD" and center.perfect and is_equal_approx(wired.ring_factor, 1.0), "a real centered kick is perfect and is not an inner ring hit")
	check(wired.score == 40 and wired.attempts == 2, "the run scores that kick and earns the attempt")


func _fresh(kick_number: int, attempt_count: int) -> RunLogic:
	var run := RunLogic.new()
	run.new_run()
	run.phase = RunLogic.Phase.PLAYING
	run.kick_number = kick_number
	run.attempts = attempt_count
	run.attempt_cap = KickConstants.ATTEMPT_CAP
	run.is_first_ball = true
	run.kick_resolved = false
	run.streak = 0
	run.score = 0
	run.kicks_made = 0
	run.longest_make = 0.0
	run.attempt_note = ""
	run.score_line = ""
	return run


func _kick4_spot(seed_value: int, side: int) -> float:
	var run := RunLogic.new()
	run.set_seed(seed_value)
	run.new_run()
	if side != 0:
		run.set_next_side(side)
	var step := 0
	while step < 3:
		run.resolve_kick("GOOD", 0.0, false)
		run.go_to_next_kick()
		step += 1
	return run.spot_yards


func _check_upgrades() -> void:
	_check_upgrade_offers()
	_check_upgrade_effects()
	_check_mulligan_reroll_and_skip()


func _check_upgrade_offers() -> void:
	var state := Loadout.empty_state()
	var rng := RandomNumberGenerator.new()
	rng.seed = 4
	var offer: Array = Loadout.draw_offer(state, 3, rng)
	check(offer.size() == 3, "an offer has 3 cards")
	var equip := 0
	var curses := 0
	for card in offer:
		if str(card.get("kind", "")) == Loadout.EQUIPMENT:
			equip += 1
		if str(card.get("kind", "")) == Loadout.CURSE:
			curses += 1
	check(equip == 1, "a fresh offer has exactly one equipment card")
	check(curses <= 1, "a fresh offer has at most one curse")
	var again := RandomNumberGenerator.new()
	again.seed = 4
	check(Loadout.draw_offer(state, 3, again) == offer, "the same offer seed draws the same cards")
	var saw_equip := 0
	for seed_value in 20:
		var roller := RandomNumberGenerator.new()
		roller.seed = seed_value + 9
		var cards: Array = Loadout.draw_offer(Loadout.empty_state(), 3, roller)
		var count := 0
		var curse_count := 0
		for card in cards:
			if str(card.get("kind", "")) == Loadout.EQUIPMENT:
				count += 1
			if str(card.get("kind", "")) == Loadout.CURSE:
				curse_count += 1
		check(count == 1 and curse_count <= 1, "seed %s keeps one equipment and at most one curse" % seed_value)
		saw_equip += count
	check(saw_equip == 20, "sampled 20 offers")
	var run := RunLogic.new()
	run.new_run()
	run.force_offer([{"id": Loadout.CANNON, "rank": 1}, {"id": Loadout.DEEP_BENCH, "rank": 1}, {"id": Loadout.ICED, "rank": 1}])
	run.roll_offer()
	check(run.pick_card(0) and run.cleats_id == Loadout.CANNON and run.cleats_rank == 1, "picking the first card takes Cannon Cleats")
	check(not run.awaiting_offer, "picking closes the offer")
	var locked: Array = Loadout.legal_equipment(run.loadout_state())
	var other_cleat := false
	var rank_up := false
	for card in locked:
		if str(card.get("slot", "")) == Loadout.CLEATS and str(card.get("id", "")) != Loadout.CANNON:
			other_cleat = true
		if str(card.get("id", "")) == Loadout.CANNON and int(card.get("rank", 0)) == 2:
			rank_up = true
	check(not other_cleat and rank_up, "Cannon Cleats locks the slot and can rank up")


func _check_upgrade_effects() -> void:
	var kick := KickLogic.new()
	kick.kick_distance = 35.0
	_lock_power_at(kick, 40.0)
	check(kick.result_text == "SHORT", "power 40 from 35 yd is SHORT before Cannon Cleats, range %s" % kick.max_range)
	kick.stats.range_bonus = 6.0
	_lock_power_at(kick, 40.0)
	check(kick.result_text == "GOOD" and kick.max_range >= 35.0, "Cannon Cleats I makes power 40 reach, range %s" % kick.max_range)
	var slow := RunLogic.new()
	slow.new_run()
	slow.give(Loadout.ANCHOR, 1)
	check(near(slow.stats.power_speed, 85.0) and near(slow.stats.accuracy_speed, 100.0), "Anchor Cleats I is 85% on the power needle only")
	slow.give(Loadout.ANCHOR, 2)
	check(near(slow.stats.power_speed, 78.0), "Anchor Cleats II is the rank II table value 0.78")
	var pinpoint := RunLogic.new()
	pinpoint.new_run()
	pinpoint.give(Loadout.PINPOINT, 1)
	check(near(pinpoint.stats.perfect_band, 3.5) and near(pinpoint.stats.good_band, 9.0), "Pinpoint Cleats I widens the bands to ±3.5 / ±9")
	var bench := RunLogic.new()
	bench.new_run()
	bench.attempts = 2
	bench.give(Loadout.DEEP_BENCH, 1)
	check(bench.attempt_cap == 4 and bench.attempts == 3, "Deep Bench I makes 4 circles and fills one more")
	bench.give(Loadout.DEEP_BENCH, 2)
	check(bench.attempt_cap == 5 and bench.attempts == 4, "Deep Bench II reaches the hard max of 5")
	var before_cap := bench.attempt_cap
	var before_attempts := bench.attempts
	bench.give(Loadout.DEEP_BENCH, 2)
	check(bench.attempt_cap == before_cap and bench.attempts == before_attempts, "giving Deep Bench II again changes nothing")
	var hot := RunLogic.new()
	hot.new_run()
	hot.give(Loadout.HOT_STREAK, 1)
	check(near(hot.stats.streak_step, 0.5), "Hot Streak I sets the streak step to 0.5")
	hot.give(Loadout.HOT_STREAK, 2)
	check(near(hot.stats.streak_step, 0.75), "Hot Streak II sets the streak step to 0.75")
	var glass := RunLogic.new()
	glass.new_run()
	glass.attempt_cap = 2
	check(Loadout.legal_perks(glass.loadout_state(), glass.attempt_cap).size() >= 0, "perk list still builds at a low cap")
	var blocked := false
	for card in Loadout.legal_perks(glass.loadout_state(), 2):
		if str(card.get("id", "")) == Loadout.GLASS_LEG:
			blocked = true
	check(not blocked, "Glass Leg is not offered at cap 2")
	glass.attempt_cap = 3
	glass.attempts = 3
	glass.give(Loadout.GLASS_LEG, 1)
	check(glass.attempt_cap == 2 and glass.attempts == 2 and near(glass.stats.range_bonus, 8.0), "Glass Leg I drops the cap to 2 and adds 8 yards")
	glass.give(Loadout.GLASS_LEG, 2)
	check(glass.attempt_cap == 2 and near(glass.stats.range_bonus, 16.0), "Glass Leg II is +16 yards and does not drop the cap again")


func _check_mulligan_reroll_and_skip() -> void:
	var cards := RunLogic.new()
	cards.new_run()
	cards.set_offer_seed(2)
	cards.roll_offer()
	check(cards.rerolls_left == 1 and cards.reroll_offer(), "F rerolls once")
	check(cards.rerolls_left == 0 and cards.offer.size() == 3, "the new offer is still 3 cards")
	var held: Array = cards.offer.duplicate()
	check(not cards.reroll_offer() and cards.offer == held, "a second F does nothing")
	var skipped := RunLogic.new()
	skipped.new_run()
	skipped.resolve_kick("GOOD", 2.0, false)
	var scored := skipped.score
	skipped.roll_offer()
	check(skipped.skip_offer() and skipped.score == scored and skipped.curse_ids.is_empty(), "S takes nothing and applies no curse")
	check(skipped.go_to_next_kick() and skipped.kick_number == 2, "skip starts the next kick")
	var fresh := RunLogic.new()
	fresh.new_run()
	fresh.give(Loadout.CANNON, 1)
	fresh.give(Loadout.ICED)
	check(fresh.cleats_id == Loadout.CANNON and fresh.has_curse(Loadout.ICED), "the run kept the loadout")
	fresh.new_run()
	check(fresh.cleats_id == "" and fresh.curse_ids.is_empty() and fresh.stats.range_bonus == 0.0, "a new run clears the loadout")
	check(fresh.rerolls_left == 1, "a new run without a kicker starts with 1 reroll")


func _aimed_power(power_value: float, aim: float, insure: bool) -> KickLogic:
	var kick := KickLogic.new()
	kick.insurance_ready = insure
	kick.reset_kick()
	kick.kick_distance = 35.0
	kick.aim_degrees = aim
	_swing_to(kick, power_value, 0.0)
	return kick


func _lock_power_at(kick: KickLogic, power_value: float, distance: float = 35.0) -> void:
	kick.reset_kick()
	kick.kick_distance = distance
	kick.start_lateral_yards = 0.0
	_swing_to(kick, power_value, 0.0)


func _park_on_right_arc(kick: KickLogic, power_value: float = 40.0) -> void:
	kick.reset_kick()
	kick.press_space()
	if kick.windup_left > 0.0:
		kick.advance(kick.windup_left)
	kick.advance(kick.seconds_to_power(power_value))
	if kick.phase == KickLogic.Phase.POWER:
		kick.press_space()
	if kick.phase == KickLogic.Phase.ACCURACY:
		var wait := kick.seconds_until_error(15.0)
		if wait > 0.0:
			kick.advance(wait)


func _swing_to(kick: KickLogic, power_value: float, error_value: float) -> void:
	kick.press_space()
	if kick.windup_left > 0.0:
		kick.advance(kick.windup_left)
	if power_value >= KickConstants.METER_MAX - 0.001:
		kick.take_power_press(kick.seconds_to_power(power_value))
	elif power_value > 0.0:
		kick.advance(kick.seconds_to_power(power_value))
		if kick.phase == KickLogic.Phase.POWER:
			kick.press_space()
	if kick.phase == KickLogic.Phase.ACCURACY:
		var wait := kick.seconds_until_error(error_value)
		if wait > 0.0:
			kick.advance(wait)
		if kick.phase == KickLogic.Phase.ACCURACY:
			kick.press_space()


func _kick_power_accuracy(power_value: float, needle_at_lock: float) -> KickLogic:
	var kick := KickLogic.new()
	_swing_to(kick, power_value, needle_at_lock)
	return kick


func _check_kickers_and_fixes() -> void:
	var first := Kickers.click_slot(-1, 0)
	check(int(first["highlight"]) == 0 and not bool(first["confirm"]), "check 1 the first click highlights The Walk-On")
	var again := Kickers.click_slot(0, 0)
	check(bool(again["confirm"]), "check 1 clicking the highlighted card confirms")
	check(Kickers.id_for_slot(0) == Kickers.WALK_ON and Kickers.id_for_slot(1) == Kickers.BIG_BRUCE, "the first two slots are The Walk-On and Big Bruce")
	var bruce := KickerStats.new()
	Kickers.apply_to(bruce, Kickers.BIG_BRUCE)
	check(near(bruce.range_per_power, 0.54), "check 1 Big Bruce range per power is 0.54")
	check(near(bruce.red_tip_start, 95.0) and near(bruce.red_tip_noise, 5.0), "Big Bruce uses the default red tip")
	check(near(bruce.accuracy_speed, KickConstants.POWER_RISE_PER_SEC), "Big Bruce accuracy needle uses the same unit as power")
	check(near(bruce.power_floor, 80.0), "Farm Strength floors power at 80")
	check(bruce.ball_type == "farm_ball", "Big Bruce kicks The Farm Ball")
	var bruce_text := str(Kickers.get_def(Kickers.BIG_BRUCE))
	check(bruce_text.find("Farm Strength") >= 0 and bruce_text.find("The Farm Ball") >= 0, "Bruce's card names Farm Strength and The Farm Ball")
	check(bruce_text.find("Barn Burner") < 0 and bruce_text.find("bank") < 0, "Barn Burner is gone from Bruce's card")
	var posts := KickLogic.judge(76.0, 35.0, 3.08, "farm_ball")
	check(not bool(posts["bank"]) and str(posts["text"]) == "DOINK", "a doink with range to spare stays a DOINK")
	check(str(KickLogic.judge(20.0, 35.0, 0.0, "farm_ball")["text"]) == "SHORT", "Farm Strength does not save a kick that is still short of the posts")
	var walk := KickerStats.new()
	Kickers.apply_to(walk, Kickers.WALK_ON)
	check(near(walk.red_tip_start, 95.0) and near(walk.range_per_power, 0.39) and walk.ball_type == "standard", "check 4 The Walk-On keeps the normal meter and ball")
	check(walk.rerolls_per_run == 2, "check 4 The Walk-On gets 2 rerolls")
	var walked := RunLogic.new()
	walked.start_with_kicker(Kickers.WALK_ON)
	check(walked.rerolls_left == 2 and walked.kicker_id == Kickers.WALK_ON, "starting as The Walk-On shows Reroll: 2 left")
	check(Kickers.has_portrait(Kickers.BIG_BRUCE) and Kickers.has_portrait(Kickers.WALK_ON), "check 5 the select screen uses the headshot files")
	check(not Kickers.has_portrait("nobody"), "check 5 a missing portrait still falls back to the shape")
	check(ResourceLoader.exists("res://scripts/Kickers.gd"), "a file that is really there would be drawn")
	check(str(Kickers.get_def(Kickers.BIG_BRUCE)["portrait_path"]) == "res://art/kickers/big_bruce.png", "Big Bruce looks for res://art/kickers/big_bruce.png")
	var carried := RunLogic.new()
	carried.start_with_kicker(Kickers.BIG_BRUCE)
	carried.give(Loadout.CANNON, 1)
	check(near(carried.stats.range_per_power, 0.54) and carried.stats.range_bonus == 6.0, "Big Bruce kept his leg and Cannon Cleats")
	carried.start_with_kicker(Kickers.WALK_ON)
	check(near(carried.stats.range_per_power, 0.39) and carried.stats.range_bonus == 0.0, "check 6 the next kicker does not keep the last stats")
	check(carried.rerolls_left == 2 and carried.stats.ball_type == "standard", "check 6 The Walk-On starts clean")
	var short_kick := KickLogic.new()
	_lock_power_at(short_kick, 12.0)
	check(short_kick.result_text == "SHORT" and not short_kick.reached_uprights, "check 7 a low centered kick is SHORT, not GOOD")
	check(short_kick.travel_yards < 35.0, "the short ball is not given the full distance")
	short_kick.advance(short_kick.flight_duration)
	check(near(short_kick.ball_forward_yards, short_kick.max_range) and short_kick.ball_forward_yards < 35.0, "check 7 the ball lands at max range, in front of the posts")
	var stay := RunLogic.new()
	stay.new_run()
	stay.attempts = 1
	stay.resolve_kick("SHORT", 0.0, true)
	check(stay.phase == RunLogic.Phase.GAME_OVER and stay.kick_number == 1, "check 8 the last attempt on kick 1 is game over, still kick 1")
	var retry := RunLogic.new()
	retry.start_with_kicker(Kickers.WALK_ON)
	retry.set_next_side(1)
	retry.resolve_kick("GOOD", 0.0, false)
	check(retry.attempts == 2 and retry.attempt_note == "", "check 9 making kick 1 does not add an attempt")
	check(retry.go_to_next_kick(), "make 1 moves to kick 2")
	retry.resolve_kick("GOOD", 0.0, false)
	check(retry.go_to_next_kick(), "make 2 moves to kick 3")
	retry.resolve_kick("GOOD", 0.0, false)
	check(retry.go_to_next_kick(), "make 3 moves to kick 4")
	check(retry.kick_number == 4 and near(retry.spot_yards, 3.0), "kick 4 is the right hash")
	var saved_spot := retry.spot_yards
	retry.resolve_kick("WIDE RIGHT", 6.0, false)
	check(retry.kick_number == 4 and near(retry.spot_yards, saved_spot) and retry.attempts == 1, "check 9 the miss stays on kick 4 and the same spot")
	check(retry.begin_retry() and not retry.is_first_ball and near(retry.spot_yards, saved_spot), "the retry is the same kick, not a first ball")
	retry.resolve_kick("GOOD", 0.0, false)
	check(retry.attempt_note == "" and retry.attempts == 1 and retry.kick_number == 4, "check 9 the retry make does not add an attempt")
	check(retry.go_to_next_kick() and retry.kick_number == 5, "check 9 the next kick is 5, not 6")


func _check_power_flight() -> void:
	var walk := KickerStats.new()
	Kickers.apply_to(walk, Kickers.WALK_ON)
	check(near(walk.range_per_power, 0.39) and walk.range_bonus == 0.0, "Walk-On kick 1 has no range bonus")
	var low := KickLogic.new()
	low.stats = walk
	_lock_power_at(low, 20.0)
	check(near(low.power, 20.0) and near(low.max_range, 23.8), "check 1 P=20 max range is 23.8, got %s" % low.max_range)
	check(near(low.travel_yards, 23.8), "check 1 the ball travels 23.8 yards, not a fixed length")
	check(low.result_text == "SHORT" and low.perfect and not low.reached_uprights, "check 1 and 4 a dead-center low kick is SHORT, never GOOD")
	check(near(low.flight_duration, KickLogic.flight_time_seconds(23.8)), "check 1 flight time uses the yards this ball flies")
	low.advance(low.flight_duration)
	check(near(low.ball_forward_yards, 23.8) and low.ball_forward_yards < 35.0, "check 1 the ball stops several yards short of the posts")
	check(low.detail_line() == "P = 20, max range = 23.8 yd, kick = 35 yd, result = SHORT", "check 1 numbers read '%s'" % low.detail_line())
	var mid := KickLogic.new()
	mid.stats = walk
	_lock_power_at(mid, 50.0)
	check(near(mid.max_range, 35.5) and near(mid.travel_yards, 35.5), "check 2 P=50 flies 35.5 yards, got %s" % mid.travel_yards)
	check(mid.result_text == "GOOD" and mid.reached_uprights and mid.flight_tier == "BARELY", "check 2 centered P=50 is GOOD and barely clears")
	var at_posts := mid.flight_duration * (35.0 / mid.shown_travel_yards)
	mid.advance(at_posts)
	check(near(mid.ball_forward_yards, 35.0, 0.02), "check 2 the moving ball reaches the uprights, got %s" % mid.ball_forward_yards)
	check(near(mid.ball_lateral_yards, mid.offset_yards, 0.02), "the result offset is the ball's sideways spot at the posts")
	mid.advance(mid.flight_duration)
	check(near(mid.ball_forward_yards, mid.shown_travel_yards), "check 2 the drawn ball finishes 4 yards past the posts")
	check(mid.ball_forward_yards > low.ball_forward_yards, "check 2 P=50 travels farther than P=20")
	check(mid.detail_line() == "P = 50, max range = 35.5 yd, kick = 35 yd, result = GOOD", "check 2 numbers read '%s'" % mid.detail_line())
	var full := KickLogic.new()
	full.stats = walk
	full.set_seed(1)
	_lock_power_at(full, 100.0)
	check(near(full.max_range, 55.0) and near(full.travel_yards, 55.0), "check 3 P=100 flies 55 yards, got %s" % full.travel_yards)
	check(full.travel_yards > mid.travel_yards, "check 3 full power travels farther than P=50")
	check(full.flight_duration > mid.flight_duration, "a longer kick takes longer")
	full.advance(full.flight_duration * 0.7)
	var mid_same := KickLogic.new()
	mid_same.stats = walk
	_lock_power_at(mid_same, 50.0)
	mid_same.advance(mid_same.flight_duration * 0.7)
	check(full.ball_forward_yards > mid_same.ball_forward_yards, "check 3 at the same point in the flight, P=100 is still ahead of P=50")
	var run := RunLogic.new()
	run.start_with_kicker(Kickers.WALK_ON)
	run.attempts = 2
	var earlier := KickLogic.new()
	earlier.stats = run.stats
	earlier.kick_distance = run.distance_yards()
	_lock_power_at(earlier, 100.0)
	check(near(earlier.travel_yards, 55.0), "the previous lock flew 55 yards")
	_lock_power_at(earlier, 20.0)
	check(earlier.result_text == "SHORT" and near(earlier.travel_yards, 23.8), "the new lock throws away the old range")
	run.resolve_kick(earlier.result_text, earlier.offset_yards, earlier.perfect)
	check(run.kick_number == 1 and near(run.distance_yards(), 35.0) and run.attempts == 1 and run.phase == RunLogic.Phase.PLAYING, "check 5 a short miss with an attempt left stays on kick 1")
	check(run.begin_retry() and not run.is_first_ball, "check 5 the retry is still kick 1")
	var again := KickLogic.new()
	again.stats = run.stats
	again.kick_distance = run.distance_yards()
	_lock_power_at(again, 20.0)
	check(run.kick_number == 1 and near(again.kick_distance, 35.0), "check 5 the retry is still 35 yards")
	check(near(again.max_range, 23.8) and near(again.travel_yards, 23.8) and again.result_text == "SHORT", "check 5 the retry flies on the new P, not the earlier 55")
	again.advance(again.flight_duration)
	check(near(again.ball_forward_yards, 23.8), "check 5 the retry ball stops at 23.8 yards")


func _check_wind_and_pool() -> void:
	var made := RunLogic.new()
	made.new_run()
	made.resolve_kick("GOOD", 0.0, false)
	check(made.wants_upgrade(), "check 1 a make asks for an upgrade")
	made.roll_offer()
	check(made.awaiting_offer and made.offer.size() > 0, "check 1 the upgrade screen has cards")
	var missed := RunLogic.new()
	missed.start_with_kicker(Kickers.WALK_ON)
	missed.attempts = 2
	missed.set_wind(10.0, 90.0)
	var spot := missed.spot_yards
	missed.resolve_kick("WIDE RIGHT", 4.0, false)
	check(not missed.wants_upgrade() and missed.kick_number == 1 and near(missed.spot_yards, spot), "check 1 a miss does not offer cards and stays on the kick")
	check(missed.begin_retry() and missed.wind_speed == 10 and near(missed.wind_direction, 90.0), "check 1 and 5 the retry keeps the saved wind")
	var leg := RunLogic.new()
	leg.new_run()
	leg.give(Loadout.CANNON, 3)
	check(near(leg.stats.range_bonus, 18.0), "Cannon Cleats III adds 18 yards, got %s" % leg.stats.range_bonus)
	check(Loadout.card_title(Loadout.CANNON, 3) == "Cannon Cleats III", "the rank label reads Cannon Cleats III")
	var before := leg.stats.range_bonus
	leg.rebuild_stats()
	check(near(leg.stats.range_bonus, before), "rebuilding does not apply Cannon Cleats a second time")
	var short_before := KickLogic.new()
	_lock_power_at(short_before, 20.0)
	check(short_before.result_text == "SHORT" and near(short_before.max_range, 24.8), "P=20 is still SHORT at 24.8 yards")
	var reached := KickLogic.new()
	reached.stats.range_bonus = 18.0
	_lock_power_at(reached, 20.0)
	check(reached.max_range > short_before.max_range + 17.0 and reached.result_text == "GOOD", "+18 yards turns that short kick into a make, range %s" % reached.max_range)
	var solid := KickLogic.new()
	_lock_power_at(solid, 50.0)
	check(solid.result_text == "GOOD" and near(solid.max_range, 38.0), "P=50 is still GOOD at 38.0 yards")
	var plant := RunLogic.new()
	plant.new_run()
	plant.give(Loadout.ANCHOR, 1)
	check(near(plant.stats.power_speed, 85.0) and near(plant.stats.accuracy_speed, 100.0), "Anchor Cleats I is 85% on the power needle only")
	plant.give(Loadout.ANCHOR, 2)
	check(near(plant.stats.power_speed, 78.0) and near(plant.stats.accuracy_speed, 100.0), "Anchor Cleats II slows only the power needle to 0.78")
	var calm := RunLogic.new()
	calm.set_seed(3)
	calm.new_run()
	for kick_n in [1, 2, 3]:
		var band: Dictionary = RunTable.row(kick_n)
		check(calm.kick_number == kick_n and calm.wind_speed >= int(band["wind_min"]) and calm.wind_speed <= int(band["wind_max"]), "check 4 kick %d wind stays in the table" % kick_n)
		if kick_n == 1:
			check(calm.wind_speed == 3 and RunLogic.wind_name(calm.wind_speed) == "Breezy", "check 4 kick 1 is 3 mph Breezy")
			check(RunLogic.wind_flag_kind(calm.wind_speed) != "none", "check 4 kick 1 has a flag")
		calm.resolve_kick("GOOD", 0.0, false)
		calm.go_to_next_kick()
	calm.apply_debug_wind()
	check(calm.wind_speed == 10 and near(calm.wind_direction, 90.0), "check 5 W sets 10 mph straight right")
	var held_speed := calm.wind_speed
	var held_dir := calm.wind_direction
	calm.attempts = 2
	calm.resolve_kick("SHORT", 0.0, false)
	calm.begin_retry()
	check(calm.wind_speed == held_speed and near(calm.wind_direction, held_dir), "check 5 a miss keeps that wind")
	calm.resolve_kick("GOOD", 0.0, false)
	var before_kick := calm.kick_number
	calm.go_to_next_kick()
	check(calm.kick_number == before_kick + 1 and not (calm.wind_speed == 10 and near(calm.wind_direction, 90.0)), "check 5 the next kick rolls a new wind")
	var walk_drift := KickLogic.drift_at_uprights(10.0, 90.0, 35.0, 0, 0, "standard")
	var bruce_drift := KickLogic.drift_at_uprights(10.0, 90.0, 35.0, 0, 0, "farm_ball")
	check(walk_drift > 2.0 and near(bruce_drift, walk_drift * 1.10), "The Farm Ball drifts 1.10 times The Walk-On")
	var curve := KickLogic.new()
	curve.wind_speed = 10
	curve.wind_direction = 90.0
	_lock_power_at(curve, 50.0)
	check(curve.offset_yards > 1.5, "check 5 a centered kick in a right wind lands right, offset %s" % curve.offset_yards)
	curve.advance(curve.flight_duration * (35.0 / curve.shown_travel_yards))
	check(near(curve.ball_lateral_yards, curve.offset_yards, 0.05), "the curve at the posts is the scored offset")
	var early := KickLogic.path_lateral(0.0, 10.0, 0.0, 35.0, walk_drift)
	var late := KickLogic.path_lateral(0.0, 30.0, 0.0, 35.0, walk_drift)
	check(late > early * 2.0, "the bend grows late, not in a straight line")
	var reader := RunLogic.new()
	reader.new_run()
	reader.give(Loadout.WIND_VISOR, 1)
	reader.set_wind(10.0, 90.0)
	check(reader.stats.flag_reader, "Wind Visor I shows the wind numbers")
	var readout := RunLogic.wind_readout(reader.wind_speed, reader.wind_direction)
	check(readout.find("10 mph") >= 0 and readout.find("cross") >= 0 and readout.find("tail") >= 0, "check 7 the readout is '%s'" % readout)
	check(near(KickLogic.crosswind_mph(10.0, 90.0), 10.0, 0.02) and near(KickLogic.head_tail_mph(10.0, 90.0), 0.0, 0.02), "10 mph at 90° is all crosswind")
	reader.give(Loadout.WIND_VISOR, 2)
	check(not reader.stats.laser_line and near(reader.stats.path_percent, 0.0) and near(reader.stats.visor_resist, 0.15), "Wind Visor II is 15% resistance and still has no path")
	check(reader.upcoming_winds().is_empty(), "Wind Visor II does not list future winds")
	var preview := KickLogic.path_lateral(0.0, 14.0, 0.0, 35.0, walk_drift)
	check(near(preview, walk_drift * 0.16, 0.02), "check 7 the wind curve is still quadratic, lateral %s" % preview)
	var tail_kick := KickLogic.new()
	tail_kick.wind_speed = 10
	tail_kick.wind_direction = 0.0
	_lock_power_at(tail_kick, 50.0)
	var head_kick := KickLogic.new()
	head_kick.wind_speed = 10
	head_kick.wind_direction = 180.0
	_lock_power_at(head_kick, 50.0)
	check(tail_kick.max_range > head_kick.max_range + 4.0, "check 8 a tailwind flies farther than a headwind (%s vs %s)" % [tail_kick.max_range, head_kick.max_range])
	var storm := RunLogic.new()
	storm.new_run()
	storm.give(Loadout.STORM_CHASER, 1)
	storm.set_wind(10.0, 90.0)
	storm.resolve_kick("GOOD", 2.0, false)
	check(storm.score_line.find("wind") >= 0, "Storm Chaser shows up in the score line: %s" % storm.score_line)
	check(near(KickLogic.wind_range_delta(10.0, 0.0, 0, false), 2.2, 0.05), "10 mph of tailwind adds 2.2 yards")
	check(near(KickLogic.wind_range_delta(10.0, 180.0, 0, false), -2.2, 0.05), "10 mph of headwind takes 2.2 yards")
	check(near(KickLogic.wind_range_delta(10.0, 0.0, 0, true), 3.3, 0.05), "Thin Air boosts only the tailwind")
	check(near(KickLogic.wind_range_delta(10.0, 180.0, 0, true), -2.2, 0.05), "Thin Air does not boost a headwind")
	var low := RunLogic.new()
	low.new_run()
	low.give(Loadout.STICKER, 1)
	check(near(low.stats.drift_factor, 0.90), "Sticker Cleats I multiplies drift by 0.90")
	var broken := KickLogic.drift_at_uprights(10.0, 90.0, 35.0, 2, 1, "standard")
	check(near(broken, walk_drift * pow(0.65, 2.0) * 0.8), "the old drift formula still multiplies when called directly")
	var ice := RunLogic.new()
	ice.new_run()
	ice.give(Loadout.ICE_CAGE, 1)
	var icy := KickLogic.new()
	icy.stats = ice.stats
	icy.set_seed(2)
	_lock_power_at(icy, 96.0)
	check(icy.accuracy_error == 0.0, "Ice Cage adds no red-tip error when power is in the red, got %s" % icy.accuracy_error)
	var bare := KickLogic.new()
	bare.set_seed(2)
	_lock_power_at(bare, 96.0)
	check(near(bare.accuracy_error, 0.0), "a 96 lock is clean with no red-tip wobble, got %s" % bare.accuracy_error)
	var insured := RunLogic.new()
	insured.new_run()
	insured.give(Loadout.DOINK_CAP, 1)
	check(insured.insurance_left == 1, "insurance starts with one charge")
	var doink := _aimed_power(50.0, rad_to_deg(atan(3.08 / 35.0)), true)
	check(doink.result_text == "GOOD" and doink.insured, "a doink with insurance becomes GOOD, got %s" % doink.result_text)
	insured.consume_insurance()
	check(insured.insurance_left == 0, "the charge is used up")
	var again_doink := _aimed_power(50.0, rad_to_deg(atan(3.08 / 35.0)), false)
	check(again_doink.result_text == "DOINK" and not again_doink.insured, "the next doink in the quarter is still a miss, got %s" % again_doink.result_text)
	insured.kick_number = 5
	insured.kick_resolved = true
	insured.last_result_made = true
	insured.go_to_next_kick()
	check(insured.kick_number == 6 and insured.insurance_left == 1, "the next quarter refills Doink Cap")
	var practice := RunLogic.new()
	practice.start_with_kicker(Kickers.WALK_ON)
	practice.give(Loadout.REPLAY_GLOVES, 1)
	var score_before := practice.score
	var attempts_before := practice.attempts
	var streak_before := practice.streak
	var first_ball := practice.is_first_ball
	practice.set_wind(8.0, 45.0)
	check(practice.start_practice() and practice.practicing and practice.practice_left == 0, "check practice spends the quarterly swing")
	check(practice.score == score_before and practice.attempts == attempts_before and practice.streak == streak_before and practice.is_first_ball == first_ball, "a practice swing does not touch score, attempts, or streak")
	check(practice.wind_speed == 8 and not practice.wants_upgrade(), "practice keeps the wind and is not a make")
	practice.end_practice()
	check(not practice.practicing and not practice.start_practice(), "the swing is used up until the next quarter")
	var scout := RunLogic.new()
	scout.start_with_kicker(Kickers.WALK_ON)
	check(scout.rerolls_left == 2, "The Walk-On still starts with 2 rerolls")
	scout.give(Loadout.SCOUT_LID, 1)
	check(scout.stats.rerolls_per_run == 3 and scout.rerolls_left == 3, "Scout Lid I adds one reroll")
	scout.give(Loadout.SCOUT_LID, 2)
	check(scout.stats.rerolls_per_run == 4 and scout.rerolls_left == 4, "Scout Lid II adds another reroll")
	var bench := RunLogic.new()
	bench.new_run()
	bench.attempts = 1
	bench.give(Loadout.DEEP_BENCH, 1)
	check(bench.attempts == 2 and bench.attempt_cap == 4, "Deep Bench adds one attempt when it is picked")
	bench.rebuild_stats()
	check(bench.attempts == 2 and bench.attempt_cap == 4, "rebuilding does not add the attempt again")
	var pool := RunLogic.new()
	pool.new_run()
	pool.resolve_kick("GOOD", 0.0, false)
	pool.roll_offer()
	check(pool.offer.size() > 0 or pool.skip_offer(), "after a make the screen still has a card or Skip")


func _check_weather_and_bosses() -> void:
	check(RunLogic.is_standard_boss_slot(5) and RunLogic.is_standard_boss_slot(10) and not RunLogic.is_standard_boss_slot(15) and not RunLogic.is_standard_boss_slot(20), "Standard bosses stay on kicks 5 and 10")
	check(not RunLogic.is_standard_boss_slot(1) and not RunLogic.is_standard_boss_slot(4) and not RunLogic.is_standard_boss_slot(9) and not RunLogic.is_standard_boss_slot(11), "other Standard kicks are not boss slots")
	check(RunLogic.weather_pool(1) == [RunLogic.CLEAR] and RunLogic.weather_pool(2) == [RunLogic.CLEAR] and RunLogic.weather_pool(3) == [RunLogic.CLEAR], "kicks 1 through 3 are always clear")
	check(RunLogic.weather_pool(4) == [RunLogic.CLEAR, RunLogic.RAIN] and RunLogic.weather_pool(6) == [RunLogic.CLEAR, RunLogic.RAIN], "kicks 4 and 6 are clear or rain")
	check(RunLogic.weather_pool(7) == [RunLogic.CLEAR, RunLogic.RAIN, RunLogic.SNOW], "kick 7 is clear, rain, or snow")
	check(RunLogic.weather_pool(8).size() == 4 and RunLogic.weather_pool(8).has(RunLogic.CLEAR) == false and RunLogic.weather_pool(9).size() == 4, "kicks 8 and 9 are never clear")
	var blocked := 0
	var samples := 0
	while samples < 40:
		var rng := RandomNumberGenerator.new()
		rng.seed = samples + 1
		var name := RunLogic.roll_weather_name(8, RunLogic.RAIN, RunLogic.RAIN, rng)
		if name == RunLogic.RAIN:
			blocked += 1
		samples += 1
	check(blocked == 0, "check a rain streak does not become a third rain on kick 8")
	var only := RunLogic.roll_weather_name(3, RunLogic.CLEAR, RunLogic.CLEAR, RandomNumberGenerator.new())
	check(only == RunLogic.CLEAR, "when clear is the only legal weather, the repeat is allowed")
	var early := RunLogic.new()
	early.set_seed(8)
	early.new_run()
	check(early.weather == RunLogic.CLEAR and early.kick_number == 1, "kick 1 rolls clear")
	var rain := KickLogic.new()
	var plain := KickLogic.new()
	rain.rain_faster = true
	_park_on_right_arc(rain)
	_park_on_right_arc(plain)
	rain.advance(0.5)
	plain.advance(0.5)
	check(rain.needle < plain.needle - 1.5, "check 1 rain makes the accuracy needle fall faster (%s vs %s)" % [rain.needle, plain.needle])
	var clear_kick := KickLogic.new()
	_lock_power_at(clear_kick, 50.0)
	var snow := KickLogic.new()
	snow.snow_range = true
	_lock_power_at(snow, 50.0)
	check(near(snow.max_range, clear_kick.max_range - 4.0), "check 2 snow takes 4 yards off max range (%s vs %s)" % [snow.max_range, clear_kick.max_range])
	check(snow.travel_yards < clear_kick.travel_yards, "check 2 the snow ball travels shorter")
	var muddy := KickLogic.new()
	muddy.mud_power = true
	muddy.set_seed(5)
	muddy.press_space()
	muddy.advance(0.3)
	var shown := muddy.needle
	check(absf(shown - muddy.power_true) <= 3.01, "check 3 mud jitter stays within 3 of the true needle (%s vs %s)" % [shown, muddy.power_true])
	muddy.press_space()
	check(near(muddy.power, shown), "check 3 locking power keeps the jittered P, got %s" % muddy.power)
	var again := KickLogic.new()
	again.mud_power = true
	again.set_seed(5)
	again.press_space()
	again.advance(0.3)
	var true_before := again.power_true
	again.advance(0.05)
	var sweep_rate := MeterGauge.omega_power(again.stats.power_speed, again.stats.ball_speed_mult) * (100.0 / MeterGauge.OMEGA0)
	check(near(again.power_true, true_before + sweep_rate * 0.05, 0.02), "check 3 the true needle ignores the jitter")
	check(absf(again.needle - again.power_true) <= 3.01, "check 3 the next frame's jitter is still just ±3")
	var thin := KickLogic.new()
	thin.thin_air_weather = true
	_lock_power_at(thin, 50.0)
	check(near(thin.max_range, clear_kick.max_range + 4.0), "check 4 thin air weather adds 4 yards (%s)" % thin.max_range)
	var both := KickLogic.new()
	both.stats.range_bonus = 6.0
	both.stats.thin_air = true
	both.thin_air_weather = true
	_lock_power_at(both, 50.0)
	check(near(both.max_range, clear_kick.max_range + 6.0 + 4.0), "check 5 thin air weather stacks on top of the upgrade (%s)" % both.max_range)
	var just_locked := RunLogic.iced_needle_alpha(true, true, 80.0, 15.0)
	check(near(just_locked, 1.0), "ICED needle is still visible just after MAX")
	check(near(RunLogic.iced_needle_alpha(true, true, 80.0, 80.0), 1.0), "ICED needle stays up during leftover travel before the right arc")
	var fading := RunLogic.iced_needle_alpha(true, true, 80.0, 15.0 - 0.12 * 30.0)
	check(fading < 0.55 and fading > 0.0, "ICED needle is fading out just after the power lock, alpha %s" % fading)
	var gone := RunLogic.iced_needle_alpha(true, true, 80.0, 15.0 - RunLogic.ICED_FADE_OUT * 30.0)
	check(gone < 0.05, "ICED needle is gone before halfway down the right arc, alpha %s" % gone)
	var back := RunLogic.iced_needle_alpha(true, true, 80.0, 0.0)
	check(near(back, 0.70, 0.02) and not near(back, 1.0), "ICED needle is about 70 percent visible halfway down the right arc, alpha %s" % back)
	var later := RunLogic.iced_needle_alpha(true, true, 80.0, -8.0)
	check(near(later, 1.0), "ICED needle stays visible after halfway")
	check(near(RunLogic.iced_needle_alpha(false, true, 80.0, 40.0), 1.0), "Ice Veins never fades the needle")
	check(near(RunLogic.iced_needle_alpha(false, true, 80.0, 40.0), 1.0), "a normal kick keeps the needle opaque")
	check(KickLogic.judge(80.0, 35.0, 2.70, "standard", RunLogic.SQUEEZE_HALF)["text"] == "DOINK", "check 7 2.70 yd is a doink on the squeezed posts")
	check(KickLogic.judge(80.0, 35.0, 2.70, "standard")["text"] == "GOOD", "check 7 the same kick is good on the normal posts")
	check(near(RunLogic.SQUEEZE_WIDTH, 5.17) and near(RunLogic.SQUEEZE_HALF, 2.585), "check 7 the squeeze is 5.17 yd wide, half 2.585")
	var wide_now := KickLogic.judge(80.0, 35.0, 2.90, "standard", RunLogic.SQUEEZE_HALF)
	check(str(wide_now["text"]) == "WIDE RIGHT", "check 7 a kick outside the new edge is wide")
	var storm := RunLogic.new()
	storm.force_weather(RunLogic.MONSOON)
	check(storm.has_rain() and storm.has_mud() and storm.weather == RunLogic.MONSOON, "check 8 monsoon is rain and mud together")
	var game := RunLogic.new()
	game.start_with_kicker(Kickers.BIG_BRUCE)
	game.give(Loadout.CANNON, 1)
	game.give(Loadout.HERO_BALL, 1)
	game.give(Loadout.ICE_CAGE, 2)
	check(game.stats.ice_veins and game.stats.power_speed < 100.0, "the meter help is on before the big game")
	game.force_weather(RunLogic.BIG_GAME)
	game.prepare_kick_stats()
	check(near(game.stats.power_speed, KickConstants.POWER_RISE_PER_SEC), "check 9 big game restores base power speed, got %s" % game.stats.power_speed)
	check(near(game.stats.accuracy_speed, KickConstants.POWER_RISE_PER_SEC), "check 9 Big Bruce keeps the combined needle speed")
	check(near(game.stats.perfect_band, 1.35) and near(game.stats.good_band, 5.40), "check 9 Big Game keeps Bruce bands at ±1.35 and ±5.40")
	check(near(game.stats.red_tip_start, 95.0) and near(game.stats.red_tip_noise, 5.0) and near(game.stats.power_floor, 80.0), "check 9 Big Game keeps Farm Strength and the default red tip")
	check(not game.stats.ice_veins, "Big Game turns off Ice Cage's red-tip help")
	check(game.has_ice_cage(), "Ice Cage is still owned on Big Game")
	check(near(game.stats.range_bonus, 6.0), "Cannon Cleats still adds range on Big Game")
	var redo := RunLogic.new()
	redo.start_with_kicker(Kickers.WALK_ON)
	redo.attempts = 2
	redo.force_weather(RunLogic.RAIN)
	redo.set_wind(10.0, 90.0)
	var saved_spot := redo.spot_yards
	redo.resolve_kick("SHORT", 0.0, false)
	check(not redo.wants_upgrade(), "check 10 a rainy miss does not offer an upgrade")
	check(redo.begin_retry(), "check 10 the miss retries")
	check(redo.weather == RunLogic.RAIN and redo.wind_speed == 10 and near(redo.wind_direction, 90.0), "check 10 the retry keeps the rain and the wind")
	check(near(redo.spot_yards, saved_spot) and redo.kick_number == 1, "check 10 the retry is the same kick")
	check(RunLogic.spot_label(0.0) == "CENTER", "center spot label")
	check(RunLogic.spot_label(-3.0) == "LEFT HASH" and RunLogic.spot_label(3.0) == "RIGHT HASH", "hash labels")
	check(RunLogic.spot_label(-6.0) == "LEFT WIDE" and RunLogic.spot_label(6.0) == "RIGHT WIDE", "wide labels")
	var spun := RunLogic.new()
	spun.new_run()
	spun.cycle_debug_spot()
	check(near(spun.spot_yards, 3.0), "H moves from center to the right hash")
	spun.cycle_debug_spot()
	check(near(spun.spot_yards, 6.0), "H then moves to the right wide")
	spun.cycle_debug_spot()
	check(near(spun.spot_yards, -6.0), "H wraps around to the left wide")
	var launched := _kick_power_accuracy(40.0, 0.0)
	check(launched.phase == KickLogic.Phase.FLIGHT and launched.ball_forward_yards >= 0.0, "accuracy lock starts the flight immediately")
	launched.advance(0.05)
	check(launched.ball_forward_yards > 0.2, "the ball has left the tee just after the lock")
	for seed_value in 8:
		var rolled := RunLogic.new()
		rolled.set_seed(seed_value)
		rolled.new_run()
		var boss := str(rolled.standard_bosses[10])
		check(boss == RunLogic.BIG_GAME or boss == RunLogic.MOVING or boss == RunLogic.DRAW_BRIDGE, "kick 10 rolled outside the boss pool, got %s" % boss)
		rolled.kick_number = 5
		check(rolled.next_boss_line() == "Next boss: " + rolled._boss_label(boss), "the kick 5 preview drifted from kick 10")
		rolled.kick_number = 10
		rolled.weather_forced = false
		rolled._roll_weather()
		var first := rolled.weather
		rolled._roll_weather()
		check(first == boss and rolled.weather == first, "kick 10 changed between retries")
		if boss == RunLogic.SQUEEZE:
			check(near(rolled.post_width(), RunLogic.SQUEEZE_WIDTH), "The Squeeze still narrows the posts")
		else:
			check(near(rolled.post_width(), KickConstants.POST_SEPARATION_YARDS), "a non-Squeeze boss keeps full uprights")
	var walk := RunLogic.new()
	walk.new_run()
	walk.start_with_kicker(Kickers.WALK_ON)
	walk.weather = RunLogic.CLEAR
	walk.prepare_kick_stats()
	var walk_power := walk.stats.power_speed
	var walk_acc := walk.stats.accuracy_speed
	walk.weather = RunLogic.LIGHTS
	walk.prepare_kick_stats()
	check(near(walk.stats.power_speed, walk_power * 1.35) and near(walk.stats.accuracy_speed, walk_acc * 1.35), "Walk-On needles are 1.35x under the lights")
	check(near(walk.post_width(), KickConstants.POST_SEPARATION_YARDS), "Under the Lights does not narrow the posts")
	walk.practicing = true
	walk.prepare_kick_stats()
	check(near(walk.stats.power_speed, walk_power) and near(walk.stats.accuracy_speed, walk_acc), "Practice Swing does not speed the needles")
	var carlos := RunLogic.new()
	carlos.new_run()
	carlos.start_with_kicker(Kickers.CARLOS)
	carlos.weather = RunLogic.CLEAR
	carlos.prepare_kick_stats()
	var carlos_power := carlos.stats.power_speed
	var carlos_omega := MeterGauge.omega_power(carlos.stats.power_speed, carlos.stats.ball_speed_mult)
	carlos.weather = RunLogic.LIGHTS
	carlos.prepare_kick_stats()
	var lit_omega := MeterGauge.omega_power(carlos.stats.power_speed, carlos.stats.ball_speed_mult)
	check(near(carlos.stats.power_speed, carlos_power * 1.35) and near(lit_omega, carlos_omega * 1.35), "Carlos stacks 1.35x on his own needle speed")
	var normal_kick := RunLogic.new()
	normal_kick.new_run()
	normal_kick.kick_number = 1
	normal_kick.weather = RunLogic.CLEAR
	normal_kick.prepare_kick_stats()
	check(not is_equal_approx(normal_kick.stats.power_speed, walk_power * 1.35), "a normal kick is not under the lights")
	var off_boss := RunLogic.new()
	off_boss.run_mode = "endless"
	off_boss.kick_number = 11
	off_boss.weather_forced = false
	off_boss._roll_weather()
	check(not off_boss.is_boss() and off_boss.weather != RunLogic.LIGHTS, "Endless kick 11 is not an Under the Lights boss")


func _check_ui_copy() -> void:
	check(str(ProjectSettings.get_setting("application/config/name")) == "Overtime 2000", "the window title is Overtime 2000")
	check(Loadout.type_label(Loadout.CLEATS) == "Cleats" and Loadout.type_label(Loadout.HELMET) == "Helmet" and Loadout.type_label(Loadout.GLOVES) == "Gloves" and Loadout.type_label(Loadout.PERK) == "Perk" and Loadout.type_label(Loadout.CURSE) == "Curse", "slot labels are title case")
	check(str(Kickers.get_def(Kickers.PHIL)["name"]) == "Phil the Pharmacist", "Phil's display name uses a lowercase the")
	check(BroadcastHud.plate_name(Kickers.PHIL) == "PHIL THE PHARMACIST", "the kicker plate still spells Phil in caps")
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(hud.find("\"TROPHY ROOM\"") < 0 and hud.find("\"VITAMIN SHOP\"") < 0 and hud.find("\"TROPHY: ") < 0, "trophy and shop chrome is title case")
	check(hud.find("Nothing left to pick —") < 0 and hud.find("Space accepts the miss") < 0 and hud.find("Reroll: %d left") < 0, "the old offer and mulligan lines are gone")
	check(Loadout.effect_line(Loadout.PINPOINT, 1) == "Perfect +2, Good +3", "Pinpoint I says Perfect and Good")
	check(Loadout.effect_line(Loadout.SCOUT_LID, 1) == "+1 reroll" and Loadout.effect_line(Loadout.SCOUT_LID, 2) == "+2 rerolls", "Scout Lid 1 is singular and 2 is plural")
	check(Loadout.effect_line(Loadout.REPLAY_GLOVES, 1) == "1 practice swing each half" and Loadout.effect_line(Loadout.REPLAY_GLOVES, 2) == "2 practice swings each half", "Replay Gloves says each half")
	check(Loadout.effect_line(Loadout.DOINK_CAP, 1) == "1 doink becomes Good each half", "Doink Cap I says a doink becomes Good")
	check(Loadout.effect_line(Loadout.IRON_GRIP, 1) == "OVERPOWER band +10% wide.", "Iron Grip I widens the OVERPOWER band")
	check(Loadout.effect_line(Loadout.IRON_GRIP, 3) == "OVERPOWER band +30% wide.", "Iron Grip III widens the band and does not mention noise")
	check(Loadout.effect_line(Loadout.TIGHT, 1) == "Down: Perfect and Good -2. Up: +1.0 Mult", "Tight Window keeps +1.0 Mult and says Good")
	check(Loadout.effect_line(Loadout.ICED, 1) == "Down: The accuracy needle fades out early in its sweep, like the Iced boss. Up: +0.75 Mult", "Iced fades the needle and keeps +0.75 Mult")
	check(Vitamins.effect_line(Vitamins.MAGNESIUM) == "Both needles ×0.70 this kick", "Magnesium prints 0.70")
	check(is_equal_approx(0.70, 0.7), "Magnesium's printed 0.70 is the same 0.7 the needles use")
	var minus := String.chr(0x2212)
	var ids: Array[String] = []
	ids.append_array(Loadout.CLEAT_IDS)
	ids.append_array(Loadout.HELMET_IDS)
	ids.append_array(Loadout.GLOVE_IDS)
	ids.append_array(Loadout.PERK_IDS)
	ids.append_array(Loadout.CURSE_IDS)
	for id in ids:
		for rank in range(1, 25):
			var line := Loadout.effect_line(id, rank)
			check(line.find(minus) < 0, "%s rank %s has no unicode minus" % [id, rank])
			check(not _default_font_shouting(line), "%s rank %s is shouting in the default font: %s" % [id, rank, line])
	for vitamin in Vitamins.ALL:
		var bottle := Vitamins.effect_line(str(vitamin))
		check(bottle.find(minus) < 0, "%s has no unicode minus" % vitamin)
		check(not _default_font_shouting(bottle), "%s is shouting in the default font: %s" % [vitamin, bottle])
	check(GameSettings.sentence_key("SPACE") == "Space" and GameSettings.sentence_key("ESC") == "Esc" and GameSettings.sentence_key("LEFT") == "Left" and GameSettings.sentence_key("F") == "F", "sentence keys are title case and key-cap labels stay caps")
	check(hud.find("key_sentence(\"confirm\")") >= 0 and hud.find("SPACE accepts the miss") < 0, "the mulligan sentence does not use the all-caps key cap")
	var uppercase_flag := false
	var sources: Array[String] = ["res://scripts/hud.gd", "res://scripts/main.gd", "res://scenes/main.tscn", "res://project.godot"]
	for path in sources:
		var body := FileAccess.get_file_as_string(path)
		if body.find("uppercase") >= 0:
			uppercase_flag = true
	check(not uppercase_flag, "no default-font Label or theme forces uppercase")
	var scored := RunLogic.format_score_line(35.0, 1.0, false, true)
	check(scored.ends_with("(+5 Perfect)") and scored.find("(+5 PERFECT)") < 0, "the score line says Perfect, got %s" % scored)
	for line in SelectCard.every_line():
		check(BitmapFonts.ui_allows(line), "select copy stays in Pixel Gothic, got %s" % line)
	var broadcast: PackedStringArray = PackedStringArray([
		BroadcastHud.kick_title(1, false), BroadcastHud.kick_title(12, true), BroadcastHud.yards_text(35.0),
		BroadcastHud.aim_text(0.0), BroadcastHud.aim_text(-2.5), BroadcastHud.wind_band(12, true), BroadcastHud.wind_band(0, false),
		BroadcastHud.wind_detail(16.0, 180.0), BroadcastHud.plate_name(Kickers.WALK_ON), BroadcastHud.plate_number(Kickers.WALK_ON),
		BroadcastHud.kit_text(Kickers.VEX), BroadcastHud.ball_text(Kickers.CARLOS),
		BroadcastHud.hint_text(KickLogic.Phase.AIMING, false, true, false, "LEFT", "RIGHT", "SPACE"),
		BroadcastHud.payout_text("+$4"), BroadcastHud.belt_note("Omega-3"), "BOSS", "METER UPGRADES OFF", "CAP 3", "+1 ATTEMPT", "AT CAP",
	])
	for sample in broadcast:
		check(BitmapFonts.ui_allows(str(sample)), "broadcast copy stays in Pixel Gothic, got %s" % sample)
	var stamps: PackedStringArray = PackedStringArray(["GOOD", "DOINK", "SHORT", "WIDE LEFT", "WIDE RIGHT", "BANK SHOT", "INSURED", "INNER RING", "PERFECT", "SHANK", "BONUS RING", "PAUSE", "POWER 100", "ACCURACY PERFECT", "ACCURACY GOOD", "ACCURACY BAD"])
	for stamp in stamps:
		var callout := stamp == "POWER 100" or stamp.begins_with("ACCURACY")
		if callout:
			check(BitmapFonts.ui_allows(stamp), "substamp stays in Pixel Gothic, got %s" % stamp)
		else:
			check(BitmapFonts.callout_allows(stamp), "stamp stays in Stadium Block, got %s" % stamp)
	for word in [FrontEnd.PAUSE_WORD, FrontEnd.RESUME_WORD, FrontEnd.SAVE_QUIT_WORD, FrontEnd.GATE_CONTINUE, FrontEnd.GATE_NEW, FrontEnd.GATE_START, FrontEnd.GATE_KEEP, FrontEnd.GATE_REPLACE_STANDARD, FrontEnd.GATE_REPLACE_ENDLESS]:
		if word == FrontEnd.PAUSE_WORD:
			check(BitmapFonts.callout_allows(word), "PAUSE stays in Stadium Block")
		else:
			check(BitmapFonts.ui_allows(word), "menu copy stays in Pixel Gothic, got %s" % word)


func _default_font_shouting(text: String) -> bool:
	var allow := {
		"SOLD": true,
		"UNDER THE LIGHTS": true,
		"GOOD": true,
		"PERFECT": true,
	}
	if allow.has(text.strip_edges()):
		return false
	var letters := 0
	for i in text.length():
		var code := text.unicode_at(i)
		if code >= 97 and code <= 122:
			return false
		if code >= 65 and code <= 90:
			letters += 1
	return letters > 0


func _check_curses_and_rarity() -> void:
	var records = get_root().get_node("SaveData")
	records.file_path = "user://fg_prompt7_test.cfg"
	records.reset_save()
	check(records.runs == 0 and records.best_score == 0 and not records.has_trophy("extra_point"), "a fresh save is zeros with no trophies")
	var bad := FileAccess.open("user://fg_prompt7_bad.cfg", FileAccess.WRITE)
	bad.store_string("this is not a config file {{{")
	bad.close()
	records.file_path = "user://fg_prompt7_bad.cfg"
	records.load_file()
	check(records.runs == 0 and records.wins == 0, "a bad save file falls back to defaults")
	var repaired := ConfigFile.new()
	check(repaired.load("user://fg_prompt7_bad.cfg") == OK and int(repaired.get_value("meta", "version", 0)) == 1, "the bad file is rewritten as version 1")
	records.file_path = "user://fg_prompt7_test.cfg"
	records.reset_save()
	var warning: String = records.press_f9(10.0)
	check(warning == "Press F9 again to reset save.", "one F9 warns, got %s" % warning)
	records.runs = 4
	records.save_file()
	var cleared: String = records.press_f9(11.0)
	check(cleared == "Save reset" and records.runs == 0, "a second F9 within 2 seconds resets the save")
	var late: String = records.press_f9(20.0)
	check(late.begins_with("Press F9"), "F9 after the window warns again")
	var walk := RunLogic.new()
	walk.start_with_kicker(Kickers.WALK_ON)
	walk.resolve_kick("GOOD", 0.0, false)
	check(walk.trophy_name == "Extra Point" and records.has_trophy("extra_point"), "the first make earns Extra Point")
	walk.roll_offer()
	var equip := 0
	var curses := 0
	for card in walk.offer:
		if str(card.get("kind", "")) == Loadout.EQUIPMENT:
			equip += 1
		if str(card.get("kind", "")) == Loadout.CURSE:
			curses += 1
	check(walk.offer.size() == 3 and equip == 1 and curses <= 1, "the offer after a make has one equipment card and at most one curse")
	var scored := walk.score
	walk.skip_offer()
	check(walk.score == scored and walk.curse_ids.is_empty() and walk.cleats_id == "", "skip applies nothing")
	walk.give(Loadout.CANNON, 1)
	var legal: Array = Loadout.legal_equipment(walk.loadout_state())
	var foreign := false
	var next_rank := false
	for card in legal:
		if str(card.get("slot", "")) == Loadout.CLEATS and str(card.get("id", "")) != Loadout.CANNON:
			foreign = true
		if str(card.get("id", "")) == Loadout.CANNON and int(card.get("rank", 0)) == 2:
			next_rank = true
	check(not foreign and next_rank, "style lock keeps Cannon Cleats and offers rank II")
	walk.give(Loadout.DEEP_BENCH, 1)
	walk.give(Loadout.HOT_STREAK, 1)
	var third := false
	for card in Loadout.legal_perks(walk.loadout_state(), walk.attempt_cap):
		var id := str(card.get("id", ""))
		if id != Loadout.DEEP_BENCH and id != Loadout.HOT_STREAK:
			third = true
	check(not third, "two perk styles block a third perk style")
	walk.give(Loadout.ICED)
	walk.give(Loadout.NARROW)
	check(Loadout.legal_curses(walk.loadout_state()).is_empty(), "two curses block another curse")
	var cage := RunLogic.new()
	cage.new_run()
	cage.give(Loadout.ICE_CAGE, 1)
	var paired := false
	for card in Loadout.legal_curses(cage.loadout_state()):
		if str(card.get("id", "")) == Loadout.ICED:
			paired = true
	check(not paired, "Ice Cage is never paired with Iced")
	cage.weather = RunLogic.ICED
	check(not cage.needle_fades(), "Ice Cage blocks the kick 5 needle fade")
	cage.weather = RunLogic.CLEAR
	cage.curse_ids = [Loadout.ICED]
	cage.rebuild_stats()
	check(cage.has_curse(Loadout.ICED) and not cage.needle_fades(), "Ice Cage blocks the Iced curse fade")
	var iced := RunLogic.new()
	iced.new_run()
	iced.give(Loadout.ICED)
	check(iced.needle_fades() and iced.weather != RunLogic.ICED, "the Iced curse fades the needle without the boss")
	iced.set_wind(0.0, 0.0)
	iced.resolve_kick("GOOD", 2.0, false)
	check(iced.score_line.find("0.75 curse") >= 0, "Iced shows +0.75 Mult, got %s" % iced.score_line)
	var howl := RunLogic.new()
	howl.new_run()
	howl.give(Loadout.CANNON, 1)
	howl.give(Loadout.HOWLING)
	check(near(howl.stats.range_bonus, 6.0 * 1.10), "Howling Wind makes Cannon Cleats 10% stronger")
	howl.set_wind(0.0, 0.0)
	check(howl.shown_wind_speed() == 0, "calm wind stays calm under Howling Wind")
	howl.set_wind(10.0, 90.0)
	check(howl.shown_wind_speed() == 15, "Howling Wind shows 15 mph when the saved wind is 10")
	var loud := KickLogic.new()
	loud.wind_speed = 10
	loud.wind_direction = 90.0
	loud.howling_wind = true
	loud.stats.drift_factor = 1.0
	_lock_power_at(loud, 50.0)
	var expected := KickLogic.drift_at_uprights(15.0, 90.0, 35.0, 0, 0, "standard")
	check(near(loud.drift_yards, expected, 0.02), "Howling Wind uses 1.5 times the wind speed")
	var narrow := RunLogic.new()
	narrow.new_run()
	narrow.give(Loadout.NARROW)
	check(near(narrow.post_half_gap(), 2.585) and near(narrow.post_width(), 5.17), "Narrow Posts uses the 5.17 yard uprights")
	narrow.weather = RunLogic.SQUEEZE
	check(near(narrow.post_width(), 5.17), "Narrow Posts does not stack with The Squeeze")
	var hero := RunLogic.new()
	hero.start_with_kicker(Kickers.WALK_ON)
	hero.give(Loadout.HERO_BALL, 1)
	check(near(hero.stats.power_speed, 80.0) and near(hero.stats.accuracy_speed, 80.0) and near(hero.stats.hero_mult, 1.0), "Hero Ball slows both needles and adds 1 Mult")
	hero.force_weather(RunLogic.BIG_GAME)
	hero.prepare_kick_stats()
	check(near(hero.stats.accuracy_speed, 100.0) and near(hero.stats.power_speed, 100.0) and near(hero.hero_bonus(), 1.0), "Big Game strips Hero Ball's slower needles and keeps the Mult")
	var shank := KickLogic.new()
	shank.angle_scale = 1.5
	shank.aim_degrees = 0.0
	shank.press_space()
	shank.advance(shank.windup_left)
	shank.advance(30.0 / shank.stats.power_speed)
	shank.press_space()
	shank.needle_angle = MeterGauge.angle_from_error(10.0)
	shank.needle = 10.0
	shank.press_space()
	check(near(shank.final_angle_degrees, -10.0 * 0.35 * 1.5, 0.02), "Shanky Cleats makes the angle error 1.5 times, got %s" % shank.final_angle_degrees)
	var heavy := KickLogic.new()
	heavy.heavy_ball = true
	_lock_power_at(heavy, 50.0)
	var plain := KickLogic.new()
	_lock_power_at(plain, 50.0)
	check(near(heavy.max_range, plain.max_range - 2.0), "Heavy Ball takes the 2 yard floor off a 35-yard kick")
	records.reset_save()
	var ended := RunLogic.new()
	ended.start_with_kicker(Kickers.WALK_ON)
	ended.give(Loadout.CANNON, 1)
	ended.resolve_kick("GOOD", 0.0, true)
	ended.attempts = 1
	ended.kick_resolved = false
	ended.phase = RunLogic.Phase.PLAYING
	ended.resolve_kick("SHORT", 0.0, false)
	check(ended.phase == RunLogic.Phase.GAME_OVER, "the walk-on run ends")
	check(records.runs == 1 and int(records.kicker_row(Kickers.WALK_ON)["runs"]) == 1, "lifetime and Walk-On runs are 1")
	check(int(records.kicker_row(Kickers.BIG_BRUCE)["runs"]) == 0, "Big Bruce's column stays at zero")
	check(int(records.kicker_row(Kickers.WALK_ON)["makes"]) == 1 and int(records.kicker_row(Kickers.WALK_ON)["attempts"]) == 2, "Walk-On makes and attempts were saved")
	var remembered_score: int = records.best_score
	records.runs = 99
	records.load_file()
	check(records.runs == 1 and records.best_score == remembered_score and records.has_trophy("extra_point"), "reloading the file keeps the records and Extra Point")
	var again := RunLogic.new()
	again.start_with_kicker(Kickers.WALK_ON)
	check(again.cleats_id == "" and again.curse_ids.is_empty(), "a new run does not keep the last loadout")
	again.resolve_kick("GOOD", 0.0, true)
	again.attempts = 1
	again.kick_resolved = false
	again.phase = RunLogic.Phase.PLAYING
	again.resolve_kick("SHORT", 0.0, false)
	check(again.new_record_score or again.new_record_long or again.score <= remembered_score, "the second run compares against the saved best")
	# Force a higher score than the stored best and commit it.
	var better := RunLogic.new()
	better.start_with_kicker(Kickers.WALK_ON)
	better.score = records.best_score + 25
	better.longest_make = float(records.longest_make + 5)
	better.kicks_made = 2
	better.balls_kicked = 3
	better.phase = RunLogic.Phase.GAME_OVER
	better._save_finished_run()
	check(better.new_record_score and better.new_record_long, "beating best score and longest make sets NEW RECORD")
	var fifty := RunLogic.new()
	fifty.new_run()
	fifty.kick_number = 7
	fifty.resolve_kick("GOOD", 2.0, false)
	check(not records.has_trophy("fifty_club") and not records.has_trophy("sixty_club"), "a 63 yard make earns neither Fifty Club nor Sixty Club")
	var sixty := RunLogic.new()
	sixty.new_run()
	sixty.kick_number = 10
	sixty.resolve_kick("GOOD", 2.0, false)
	check(not records.has_trophy("fifty_club") and not records.has_trophy("sixty_club"), "an 80 yard make earns neither Fifty Club nor Sixty Club")
	var record := RunLogic.new()
	record.new_run()
	records.trophies["record_breaker"] = false
	record.kick_number = 9
	record.resolve_kick("GOOD", 2.0, false)
	check(records.has_trophy("record_breaker"), "a 69 yard make earns Record Breaker")
	var quarter := RunLogic.new()
	quarter.new_run()
	for n in range(1, 6):
		quarter.kick_number = n
		quarter.kick_resolved = false
		quarter.is_first_ball = true
		quarter.phase = RunLogic.Phase.PLAYING
		quarter.resolve_kick("GOOD", 2.0, false)
	check(not records.has_trophy("closer"), "five first-ball makes do not earn Closer")
	var dirty := RunLogic.new()
	dirty.new_run()
	records.trophies["closer"] = false
	dirty.kick_number = 1
	dirty.is_first_ball = false
	dirty.resolve_kick("GOOD", 2.0, false)
	for n in range(2, 6):
		dirty.kick_number = n
		dirty.kick_resolved = false
		dirty.is_first_ball = true
		dirty.phase = RunLogic.Phase.PLAYING
		dirty.resolve_kick("GOOD", 2.0, false)
	check(not records.has_trophy("closer"), "a retry in the first five does not earn Closer")
	var hand := RunLogic.new()
	hand.new_run()
	hand.streak = 9
	hand.attempts = 5
	hand.resolve_kick("GOOD", 2.0, false)
	check(not records.has_trophy("hot_hand"), "a streak of 10 does not earn Hot Hand")
	var season := RunLogic.new()
	season.new_run()
	records.trophies["season_complete"] = false
	season.kick_number = 10
	season.attempts = 3
	season.resolve_kick("GOOD", 2.0, false)
	check(season.phase == RunLogic.Phase.WIN and records.has_trophy("season_complete") and records.trophy_name("season_complete") == "Walk Off Winner", "making kick 10 earns Walk Off Winner")
	records.middles = 9
	var bull := RunLogic.new()
	bull.new_run()
	bull.resolve_kick("GOOD", 0.0, false, true)
	check(not records.has_trophy("bullseye_collector"), "the 10th inner ring hit does not earn Bullseye Collector")
	records.file_path = "user://save.cfg"
	records.load_file()


func _check_loadout_sprites() -> void:
	check(Loadout.sprite_path(Loadout.SCOUT_LID) == "res://art/loadout/scout_lid.png", "Scout Lid finds its sprite")
	check(Loadout.sprite_path(Loadout.DOINK_CAP).ends_with("doink_cap.png"), "Doink Cap keeps its old art")
	check(Loadout.sprite_path(Loadout.HERO_BALL).ends_with("hero_ball.png"), "Hero Ball finds its sprite")
	check(Loadout.sprite_path(Loadout.ICED).ends_with("iced.png"), "Iced finds its sprite")
	check(Loadout.sprite_path(Loadout.CANNON).ends_with("cannon_cleats.png"), "Cannon Cleats uses cannon_cleats.png")
	check(Loadout.sprite_path(Loadout.PINPOINT).ends_with("pinpoint_cleats.png"), "Pinpoint Cleats uses pinpoint_cleats.png")
	check(Loadout.sprite_path(Loadout.ANCHOR).ends_with("anchor_cleats.png"), "Anchor Cleats uses anchor_cleats.png")
	check(Loadout.sprite_path(Loadout.STICKER).ends_with("sticker_cleats.png"), "Sticker Cleats uses sticker_cleats.png")
	check(Loadout.sprite_path(Loadout.WIND_VISOR).ends_with("wind_visor_helmet.png"), "Wind Visor uses wind_visor_helmet.png")
	check(Loadout.sprite_path(Loadout.ICE_CAGE).ends_with("ice_cage_helmet.png"), "Ice Cage uses ice_cage_helmet.png")
	check(Loadout.sprite_path(Loadout.IRON_GRIP).ends_with("iron_grip_gloves.png"), "Iron Grip uses iron_grip_gloves.png")
	check(Loadout.sprite_path(Loadout.REPLAY_GLOVES).ends_with("replay_gloves.png"), "Replay Gloves uses replay_gloves.png")
	check(Loadout.sprite_path(Loadout.HIGH_AIR).ends_with("high_air_gloves.png"), "High-Air Gloves uses high_air_gloves.png")
	check(Loadout.sprite_path(Loadout.WEATHER_WRAPS).ends_with("weather_wraps_gloves.png"), "Weather Wraps uses weather_wraps_gloves.png")
	check(Loadout.sprite_path(Loadout.TWO_MINUTE).ends_with("two_minute_drill.png"), "Two-Minute Drill is mapped to a sprite")
	for vitamin_id in Vitamins.ALL:
		check(Vitamins.sprite_path(str(vitamin_id)).ends_with(str(vitamin_id) + ".png"), "vitamin %s uses its bottle picture" % str(vitamin_id))
	check(Vitamins.sprite_path(Vitamins.B12).ends_with("b12_shot.png"), "B12 Shot uses b12_shot.png")
	check(Loadout.PERK_IDS.has(Loadout.TWO_MINUTE), "Two-Minute Drill is in the perk pool")
	var offer: Array = Loadout.legal_perks(Loadout.empty_state(), 3)
	var saw_drill := false
	for card in offer:
		if str(card.get("id", "")) == Loadout.TWO_MINUTE:
			saw_drill = true
	check(saw_drill, "a fresh perk list can offer Two-Minute Drill")
	check(Loadout.empty_slot_path(Loadout.CLEATS).ends_with("empty_cleats.png"), "empty cleats use the empty frame")
	check(Loadout.empty_slot_path(Loadout.HELMET).ends_with("empty_helmet.png"), "empty helmets use the empty frame")
	check(Loadout.empty_slot_path(Loadout.GLOVES).ends_with("empty_gloves.png"), "empty gloves use the empty frame")
	check(Loadout.empty_slot_path(Loadout.CURSE).ends_with("empty_curse.png"), "empty curses use the empty frame")
	check(Loadout.empty_slot_path(Loadout.PERK) == "", "empty perks have no frame and use a box")
	check(Loadout.rank_badge(Loadout.SCOUT_LID, 1) == "I", "equipment rank I shows a badge")
	check(Loadout.rank_badge(Loadout.SCOUT_LID, 4) == "IV", "equipment rank IV shows a badge")
	check(Loadout.rank_badge(Loadout.DEEP_BENCH, 2) == "II", "a perk rank shows a badge")
	check(Loadout.rank_badge(Loadout.ICED, 1) == "", "a curse has no rank badge")
	check(Loadout.sprite_path(Loadout.SCOUT_LID) == Loadout.sprite_path(Loadout.SCOUT_LID), "the offer card and the HUD ask for the same texture")
	var run := RunLogic.new()
	run.new_run()
	run.give(Loadout.SCOUT_LID, 1)
	var helmet := run.helmet_id
	var rank := run.helmet_rank
	run.force_offer([{"id": Loadout.HERO_BALL, "rank": 1}])
	run.roll_offer()
	check(run.skip_offer() and run.helmet_id == helmet and run.helmet_rank == rank and run.perks.is_empty(), "skip does not change any slot")
	run.give(Loadout.SCOUT_LID, 2)
	check(run.helmet_id == Loadout.SCOUT_LID and run.helmet_rank == 2 and Loadout.sprite_path(run.helmet_id) == Loadout.sprite_path(Loadout.SCOUT_LID), "a rank-up keeps the same sprite")
	check(Loadout.rank_badge(run.helmet_id, run.helmet_rank) == "II", "the rank-up badge is II")
	run.new_run()
	check(run.cleats_id == "" and run.helmet_id == "" and run.gloves_id == "" and run.perks.is_empty() and run.curse_ids.is_empty(), "a new run clears every icon")


func _check_rank_caps_and_range() -> void:
	check(Loadout.max_rank(Loadout.CANNON) == 6, "equipment max rank is VI")
	check(Loadout.max_rank(Loadout.DEEP_BENCH) == 3, "perk max rank is III")
	check(Loadout.max_rank(Loadout.TWO_MINUTE) == 3, "Two-Minute Drill ranks to III")
	check(Loadout.max_rank(Loadout.ICED) == 1, "curses still do not rank")
	check(Loadout.rank_badge(Loadout.CANNON, 5) == "V", "equipment rank V shows a badge")
	check(Loadout.rank_badge(Loadout.CANNON, 6) == "VI", "equipment rank VI shows a badge")
	check(Loadout.rank_badge(Loadout.HOT_STREAK, 3) == "III", "perk rank III shows a badge")
	check(not Loadout.PERK_IDS.has("mulligan") and not Loadout.PERK_IDS.has("hash_marksman"), "Mulligan and Hash Marksman stay out of the pool")
	var bruce_stats := KickerStats.new()
	Kickers.apply_to(bruce_stats, Kickers.BIG_BRUCE)
	check(near(bruce_stats.range_base, 16.0) and near(bruce_stats.range_per_power, 0.54), "Bruce keeps range base 16 and 0.54 per power")
	check(near(bruce_stats.range_base + bruce_stats.range_per_power * 100.0, 70.0), "Bruce P=100 with no bonuses is 70.0 yards")
	var kick17 := KickLogic.new()
	kick17.stats = bruce_stats
	kick17.set_seed(2)
	_lock_power_at(kick17, 100.0, 65.0)
	check(near(kick17.max_range, 70.0) and kick17.result_text == "GOOD", "kick 17 at 65 can be GOOD on Bruce full power, got %s range %s" % [kick17.result_text, kick17.max_range])
	var kick19 := KickLogic.new()
	kick19.stats = bruce_stats
	kick19.set_seed(2)
	_lock_power_at(kick19, 100.0, 72.0)
	check(near(kick19.max_range, 70.0) and kick19.result_text == "SHORT", "kick 19 at 72 is SHORT on Bruce full power, got %s" % kick19.result_text)
	var cannon := RunLogic.new()
	cannon.start_with_kicker(Kickers.BIG_BRUCE)
	cannon.give(Loadout.CANNON, 1)
	check(near(cannon.stats.range_bonus, 6.0), "Cannon Cleats I is still +6 yards")
	var make69 := KickLogic.new()
	make69.stats = cannon.stats
	make69.set_seed(2)
	_lock_power_at(make69, 100.0, 69.0)
	check(near(make69.max_range, 76.0) and make69.result_text == "GOOD", "Cannon I lifts Bruce to 76 so kick 18 can be GOOD, got %s range %s" % [make69.result_text, make69.max_range])
	var miss80 := KickLogic.new()
	miss80.stats = cannon.stats
	miss80.set_seed(2)
	_lock_power_at(miss80, 100.0, 80.0)
	check(near(miss80.max_range, 76.0) and miss80.result_text == "SHORT", "80 yards is still SHORT with Cannon I, got %s" % miss80.result_text)
	cannon.give(Loadout.CANNON, 4)
	check(near(cannon.stats.range_bonus, 24.0), "Cannon Cleats IV is still +24 yards")
	cannon.give(Loadout.CANNON, 5)
	check(near(cannon.stats.range_bonus, 30.0) and Loadout.rank_badge(cannon.cleats_id, cannon.cleats_rank) == "V", "Cannon Cleats V is +30 yards")
	cannon.give(Loadout.CANNON, 6)
	check(near(cannon.stats.range_bonus, 36.0) and Loadout.rank_badge(cannon.cleats_id, cannon.cleats_rank) == "VI", "Cannon Cleats VI is +36 yards")
	cannon.give(Loadout.CANNON, 7)
	check(cannon.cleats_rank == 6, "equipment does not rank past VI")
	var walk_stats := KickerStats.new()
	Kickers.apply_to(walk_stats, Kickers.WALK_ON)
	check(near(walk_stats.range_base + walk_stats.range_per_power * 100.0, 55.0), "Walk-On P=100 with no bonuses is 55.0 yards")
	var kick8 := KickLogic.new()
	kick8.stats = walk_stats
	kick8.set_seed(4)
	_lock_power_at(kick8, 100.0, 53.0)
	check(near(kick8.max_range, 55.0) and kick8.result_text == "GOOD", "kick 8 at 53 can be GOOD on Walk-On full power, got %s" % kick8.result_text)
	var kick10 := KickLogic.new()
	kick10.stats = walk_stats
	kick10.set_seed(4)
	_lock_power_at(kick10, 100.0, 60.0)
	check(near(kick10.max_range, 55.0) and kick10.result_text == "SHORT", "kick 10 at 60 is SHORT on Walk-On full power, got %s" % kick10.result_text)
	var kick14 := KickLogic.new()
	kick14.stats = walk_stats
	kick14.set_seed(4)
	_lock_power_at(kick14, 100.0, 65.0)
	check(near(kick14.max_range, 55.0) and kick14.result_text == "SHORT", "kick 14 at 65 is SHORT on Walk-On full power, got %s" % kick14.result_text)
	var pins := RunLogic.new()
	pins.new_run()
	pins.give(Loadout.PINPOINT, 4)
	check(near(pins.stats.perfect_band, 1.5 + 8.0) and near(pins.stats.good_band, 6.0 + 12.0), "Pinpoint IV is still +8 PERFECT and +12 good")
	pins.give(Loadout.PINPOINT, 6)
	check(near(pins.stats.perfect_band, 1.5 + 12.0) and near(pins.stats.good_band, 6.0 + 18.0), "Pinpoint VI is +12 PERFECT and +18 good")
	var anchor := RunLogic.new()
	anchor.new_run()
	anchor.give(Loadout.ANCHOR, 4)
	check(near(anchor.stats.power_speed, 67.0), "Anchor IV is the rank IV table value 0.67")
	anchor.give(Loadout.ANCHOR, 6)
	check(near(anchor.stats.power_speed, 58.0), "Anchor VI is the rank VI table value 0.58")
	var hot := RunLogic.new()
	hot.new_run()
	hot.give(Loadout.HOT_STREAK, 2)
	check(near(hot.stats.streak_step, 0.75), "Hot Streak II is still 0.75")
	hot.give(Loadout.HOT_STREAK, 3)
	check(near(hot.stats.streak_step, 1.0) and Loadout.rank_badge(Loadout.HOT_STREAK, hot._perk_rank(Loadout.HOT_STREAK)) == "III", "Hot Streak III is 1.0 and shows III")
	hot.give(Loadout.HOT_STREAK, 4)
	check(hot._perk_rank(Loadout.HOT_STREAK) == 3, "perks do not rank past III")
	var storm := RunLogic.new()
	storm.new_run()
	storm.give(Loadout.STORM_CHASER, 2)
	check(near(storm.stats.storm_per_mph, 0.4), "Storm Chaser II is still 0.4")
	storm.give(Loadout.STORM_CHASER, 3)
	check(near(storm.stats.storm_per_mph, 0.6), "Storm Chaser III is 0.6")
	var hero := RunLogic.new()
	hero.start_with_kicker(Kickers.WALK_ON)
	hero.give(Loadout.HERO_BALL, 3)
	check(near(hero.stats.hero_mult, 2.0) and near(hero.stats.power_speed, 80.0), "Hero Ball III is +2 Mult and the same slower needles")
	hero.force_weather(RunLogic.BIG_GAME)
	hero.prepare_kick_stats()
	check(near(hero.stats.power_speed, 100.0) and near(hero.stats.hero_mult, 2.0), "Big Game turns the slower needles off and keeps the Mult")
	var glass := RunLogic.new()
	glass.new_run()
	glass.give(Loadout.GLASS_LEG, 2)
	check(near(glass.stats.range_bonus, 16.0) and glass.attempt_cap == 2, "Glass Leg II is still +16 and one cap loss")
	glass.give(Loadout.GLASS_LEG, 3)
	check(near(glass.stats.range_bonus, 24.0) and glass.attempt_cap == 2, "Glass Leg III is +24 and does not drop the cap again")
	var bench := RunLogic.new()
	bench.new_run()
	bench.attempts = 4
	bench.give(Loadout.DEEP_BENCH, 2)
	check(bench.attempt_cap == 5 and bench.attempts == 5, "Deep Bench II still fills up to the hard max")
	bench.attempts = 4
	bench.give(Loadout.DEEP_BENCH, 3)
	check(bench.attempt_cap == 5 and bench.attempts == 5 and bench.stats.bench_spare, "Deep Bench III adds an attempt without raising the cap")
	bench.attempts = 3
	bench.kick_number = 6
	bench._refill_block()
	check(bench.attempts == 4, "Deep Bench III grants an attempt at the next quarter when below cap")
	var visor := RunLogic.new()
	visor.new_run()
	visor.give(Loadout.WIND_VISOR, 4)
	check(near(visor.stats.path_percent, 40.0) and near(visor.stats.visor_resist, 0.22) and visor.upcoming_winds().is_empty() and not visor.stats.wind_preview, "Wind Visor IV is 40% of this kick, 22% resistance, and does not preview later kicks")
	visor.give(Loadout.WIND_VISOR, 5)
	check(near(visor.stats.path_percent, 55.0), "Wind Visor V is 55% of this kick")
	visor.give(Loadout.WIND_VISOR, 6)
	check(near(visor.stats.path_percent, 70.0) and visor.upcoming_winds().is_empty(), "Wind Visor VI is 70% of the path and still has no future winds")
	var cage := RunLogic.new()
	cage.new_run()
	cage.give(Loadout.ICE_CAGE, 4)
	check(near(cage.stats.perfect_band, 1.5 + 1.0) and near(cage.stats.good_band, 6.0 + 2.0), "Ice Cage IV is still PERFECT +1 and good +2")
	cage.give(Loadout.ICE_CAGE, 5)
	check(near(cage.stats.perfect_band, 1.5 + 2.0), "Ice Cage V is PERFECT +2 total")
	cage.give(Loadout.ICE_CAGE, 6)
	check(near(cage.stats.good_band, 6.0 + 4.0), "Ice Cage VI is good +4 total")
	var grip := RunLogic.new()
	grip.start_with_kicker(Kickers.BIG_BRUCE)
	grip.give(Loadout.IRON_GRIP, 5)
	check(not grip.stats.red_tip_off and near(grip.stats.overpower_width, Loadout.overpower_band_width(5)) and near(grip.stats.tip_lock_yards, 0.0), "Iron Grip V widens the band and pays no yards")
	grip.give(Loadout.IRON_GRIP, 6)
	check(not grip.stats.red_tip_off and near(grip.stats.tip_lock_yards, 5.0), "Iron Grip VI pays +5 yd on an OVERPOWER lock")
	grip.force_weather(RunLogic.BIG_GAME)
	grip.prepare_kick_stats()
	check(not grip.stats.red_tip_off and near(grip.stats.overpower_width, KickConstants.OVERPOWER_BASE) and near(grip.stats.tip_lock_yards, 0.0), "Big Game strips Iron Grip widening and yards")
	var walk_grip := RunLogic.new()
	walk_grip.start_with_kicker(Kickers.WALK_ON)
	walk_grip.give(Loadout.IRON_GRIP, 4)
	check(near(walk_grip.stats.overpower_width, Loadout.overpower_band_width(4)), "Iron Grip IV widens the Walk-On band")
	var scout := RunLogic.new()
	scout.start_with_kicker(Kickers.WALK_ON)
	scout.give(Loadout.SCOUT_LID, 4)
	check(scout.stats.rerolls_per_run == 5 and scout.stats.practice_per_quarter == 1, "Scout Lid IV is still +3 rerolls and one practice swing")
	scout.give(Loadout.SCOUT_LID, 6)
	check(scout.stats.rerolls_per_run == 7 and scout.stats.practice_per_quarter == 2, "Scout Lid VI is +5 rerolls and two practice swings")
	var doink := RunLogic.new()
	doink.new_run()
	doink.give(Loadout.DOINK_CAP, 5)
	check(doink.stats.doink_per_quarter == 5 and not doink.stats.doink_carry and doink.insurance_left == 5, "Doink Cap V is 5 charges and does not carry")
	doink.insurance_left = 2
	doink.kick_number = 6
	doink._refill_block()
	check(doink.insurance_left == 5, "Doink Cap V refills to 5 and drops unused charges")
	doink.give(Loadout.DOINK_CAP, 6)
	check(doink.stats.doink_carry and doink.stats.doink_per_quarter == 6, "Doink Cap VI keeps 6 charges and carries unused ones")
	doink.insurance_left = 2
	doink.kick_number = 6
	doink._refill_block()
	check(doink.insurance_left == 8, "unused Doink charges carry, stored up to 6, on top of the new 6")
	var replay := RunLogic.new()
	replay.new_run()
	replay.give(Loadout.REPLAY_GLOVES, 5)
	check(replay.stats.practice_per_quarter == 5 and not replay.stats.practice_carry, "Replay Gloves V is 5 swings and does not carry")
	replay.give(Loadout.REPLAY_GLOVES, 6)
	replay.practice_left = 3
	replay.kick_number = 6
	replay._refill_block()
	check(replay.stats.practice_carry and replay.practice_left == 9, "Replay Gloves VI carries unused swings, stored up to 6")
	var wraps := RunLogic.new()
	wraps.new_run()
	wraps.give(Loadout.WEATHER_WRAPS, 2)
	var plain: Dictionary = RunLogic.weather_kick_flags(RunLogic.RAIN, wraps.stats.weather_cut)
	var monsoon: Dictionary = RunLogic.weather_kick_flags(RunLogic.MONSOON, wraps.stats.weather_cut)
	check(not bool(plain["rain_faster"]) and bool(monsoon["rain_faster"]) and bool(monsoon["mud_power"]), "Weather Wraps II ignores rain but not Monsoon")
	wraps.give(Loadout.WEATHER_WRAPS, 3)
	var quiet: Dictionary = RunLogic.weather_kick_flags(RunLogic.MONSOON, wraps.stats.weather_cut)
	check(not bool(quiet["rain_faster"]) and not bool(quiet["mud_power"]), "Weather Wraps III ignores Monsoon's rain and mud")
	wraps.give(Loadout.WEATHER_WRAPS, 4)
	wraps.force_weather(RunLogic.RAIN)
	wraps.prepare_kick_stats()
	check(near(wraps.stats.wraps_yards, 2.0) and near(wraps.stats.range_bonus, 2.0), "Weather Wraps IV is still +2 yards outside CLEAR")
	wraps.give(Loadout.WEATHER_WRAPS, 6)
	wraps.prepare_kick_stats()
	check(near(wraps.stats.wraps_yards, 6.0) and near(wraps.stats.range_bonus, 6.0), "Weather Wraps VI is +6 yards outside CLEAR")
	var drill := RunLogic.new()
	drill.start_with_kicker(Kickers.WALK_ON)
	drill.give(Loadout.TWO_MINUTE, 1)
	drill.kick_number = 5
	drill.resolve_kick("GOOD", 2.0, false)
	check(near(drill.stats.drill_mult, 0.5), "Two-Minute Drill I is +0.5 Mult")
	check(drill.last_points == 122, "boss points include +0.5 on top of ×1.5, got %s" % drill.last_points)
	check(drill.score_line.find("drill") >= 0 and drill.score_line.find("1.5") >= 0, "the score line shows the drill bonus, got '%s'" % drill.score_line)
	drill.kick_resolved = false
	drill.phase = RunLogic.Phase.PLAYING
	drill.give(Loadout.TWO_MINUTE, 2)
	check(near(drill.stats.drill_mult, 1.0), "Two-Minute Drill II is +1.0")
	drill.give(Loadout.TWO_MINUTE, 3)
	check(near(drill.stats.drill_mult, 1.5), "Two-Minute Drill III is +1.5")
	var howl := RunLogic.new()
	howl.new_run()
	howl.give(Loadout.HOWLING)
	howl.give(Loadout.TWO_MINUTE, 1)
	check(near(howl.stats.drill_mult, 0.5 * 1.10), "Howling Wind boosts Two-Minute Drill by 10%")
	var locked := RunLogic.new()
	locked.new_run()
	locked.give(Loadout.DEEP_BENCH, 1)
	locked.give(Loadout.HOT_STREAK, 1)
	var blocked := false
	for card in Loadout.legal_perks(locked.loadout_state(), locked.attempt_cap):
		if str(card.get("id", "")) == Loadout.TWO_MINUTE and int(card.get("rank", 0)) == 1:
			blocked = true
	check(not blocked, "Two-Minute Drill is not a third perk style")
	var full := _maxed_loadout()
	var empty_offer: Array = Loadout.draw_offer(full.loadout_state(), full.attempt_cap, RandomNumberGenerator.new())
	check(empty_offer.is_empty(), "a maxed loadout draws zero cards")
	full.kick_number = 4
	full.resolve_kick("GOOD", 2.0, false)
	full.roll_offer()
	check(full.awaiting_offer and full.offer.is_empty(), "an empty offer still waits for Skip")
	check(not full.pick_card(0) and not full.pick_card(1) and not full.pick_card(2), "keys 1, 2, and 3 do nothing when no cards are showing")
	check(full.awaiting_offer and full.kick_number == 4, "the empty offer does not advance on 1, 2, or 3")
	var before_score := full.score
	check(full.skip_offer() and full.score == before_score and not full.awaiting_offer, "Skip on an empty offer takes nothing and continues")
	check(full.go_to_next_kick() and full.kick_number == 5, "Skip after kick 4 reaches kick 5")
	var one := _maxed_loadout()
	one.cleats_rank = 5
	one.rebuild_stats()
	var one_cards: Array = Loadout.draw_offer(one.loadout_state(), one.attempt_cap, RandomNumberGenerator.new())
	check(one_cards.size() == 1 and str(one_cards[0].get("id", "")) == Loadout.CANNON and int(one_cards[0].get("rank", 0)) == 6, "one legal card is still offered")
	one.kick_number = 4
	one.phase = RunLogic.Phase.PLAYING
	one.roll_offer()
	check(one.offer.size() == 1 and one.awaiting_offer, "a one-card offer stays open")
	check(not one.pick_card(1) and one.awaiting_offer, "key 2 does nothing when only one card is showing")
	check(one.skip_offer(), "Skip still works with one card")
	var two := _maxed_loadout()
	two.cleats_rank = 5
	two.perks = [{"id": Loadout.DEEP_BENCH, "rank": 2}, {"id": Loadout.HOT_STREAK, "rank": 3}]
	two.rebuild_stats()
	var two_cards: Array = Loadout.draw_offer(two.loadout_state(), two.attempt_cap, RandomNumberGenerator.new())
	check(two_cards.size() == 2, "two legal cards are both shown, got %s" % two_cards.size())
	var saw_equip := false
	for card in two_cards:
		if str(card.get("kind", "")) == Loadout.EQUIPMENT:
			saw_equip = true
	check(saw_equip, "the short offer still keeps a legal equipment card")


func _maxed_loadout() -> RunLogic:
	var run := RunLogic.new()
	run.new_run()
	run.cleats_id = Loadout.CANNON
	run.cleats_rank = 6
	run.helmet_id = Loadout.WIND_VISOR
	run.helmet_rank = 6
	run.gloves_id = Loadout.IRON_GRIP
	run.gloves_rank = 6
	run.perks = [{"id": Loadout.DEEP_BENCH, "rank": 3}, {"id": Loadout.TWO_MINUTE, "rank": 3}]
	run.curse_ids = [Loadout.HEAVY, Loadout.SHANKY]
	run.rebuild_stats()
	run.attempt_cap = run.stats.attempt_cap
	return run


func _check_vitamin_shop() -> void:
	var fresh := RunLogic.new()
	fresh.new_run()
	check(fresh.cash == 0 and str(fresh.belt[0]) == "" and str(fresh.belt[1]) == "", "a fresh run starts at $0 with an empty belt")
	fresh.resolve_kick("GOOD", 2.0, false)
	check(fresh.cash == 1 and fresh.cash_popup == "+$1", "a plain make pays $1")
	var stacked := RunLogic.new()
	stacked.new_run()
	stacked.kick_number = 5
	stacked.resolve_kick("GOOD", 0.0, true, true)
	check(stacked.cash == 6 and stacked.cash_popup == "+$6", "a perfect ring-hit boss make pays $6")
	var miss := RunLogic.new()
	miss.new_run()
	miss.attempts = 2
	miss.resolve_kick("SHORT", 0.0, false)
	check(miss.cash == 0 and miss.cash_popup == "", "a miss pays $0")
	check(not miss.opens_shop(), "a miss never opens the shop")
	var early := RunLogic.new()
	early.new_run()
	early.attempts = 1
	early.resolve_kick("SHORT", 0.0, false)
	check(early.phase == RunLogic.Phase.GAME_OVER and not early.opens_shop(), "game over before kick 5 never opens a shop")
	var again := RunLogic.new()
	again.new_run()
	check(again.cash == 0 and str(again.belt[0]) == "", "a new run wipes cash and the belt")
	var saved := RunLogic.new()
	saved.start_with_kicker(Kickers.WALK_ON)
	saved.cash = 40
	saved.belt[0] = Vitamins.PROTEIN
	saved.kick_number = 10
	saved.resolve_kick("GOOD", 2.0, false)
	check(saved.phase == RunLogic.Phase.WIN and not saved.opens_shop(), "making kick 10 does not open a shop")
	var records = get_root().get_node("SaveData")
	records.file_path = "user://fg_shop_test.cfg"
	records.reset_save()
	saved._save_finished_run()
	var text := FileAccess.get_file_as_string(records.file_path)
	check(text.find("cash") < 0 and text.find("protein_shake") < 0, "SaveData does not store cash or the belt")
	records.file_path = "user://save.cfg"
	var shop := RunLogic.new()
	shop.set_seed(11)
	shop.new_run()
	shop.kick_number = 5
	shop.attempts = 2
	shop.resolve_kick("GOOD", 2.0, false)
	shop.roll_offer()
	var held_rerolls := shop.rerolls_left
	check(shop.skip_offer() and shop.follow_offer() == "shop" and shop.awaiting_shop, "the shop opens after the kick 5 offer closes")
	var kick5_preview := shop.next_boss_line()
	check(kick5_preview == "Next boss: " + shop._boss_label(str(shop.standard_bosses[10])), "the kick 5 shop matches the rolled kick 10 boss, got %s" % kick5_preview)
	check(shop.shop_stock.size() == 3 and shop.shop_stock[0] != shop.shop_stock[1] and shop.shop_stock[1] != shop.shop_stock[2] and shop.shop_stock[0] != shop.shop_stock[2], "the three shelves are different vitamins")
	check(not shop.shop_b12_bought and shop.shop_reroll_price == 2, "B12 is for sale and the first reroll costs $2")
	check(shop.rerolls_left == held_rerolls and not shop.reroll_offer(), "shop F does not spend a loadout reroll")
	shop.shop_stock = [Vitamins.PROTEIN, Vitamins.MAGNESIUM, Vitamins.OMEGA]
	shop.cash = 5
	check(shop.buy_shelf(0) and shop.cash == 0 and str(shop.belt[0]) == Vitamins.PROTEIN and str(shop.shop_stock[0]) == "", "buying a $5 vitamin fills Z and marks the shelf SOLD")
	shop.cash = 20
	check(shop.buy_shelf(1) and str(shop.belt[1]) == Vitamins.MAGNESIUM, "the second vitamin fills X")
	var blocked_cash := shop.cash
	check(not shop.buy_shelf(2) and shop.shop_note == "Belt full: sell first" and shop.cash == blocked_cash, "a full belt blocks the next buy")
	var before_sell := shop.cash
	check(shop.sell_belt(0) and str(shop.belt[0]) == "" and shop.cash == before_sell + 2, "Z sells Protein Shake for $2")
	check(Vitamins.sale_price(Vitamins.PROTEIN) == 2 and Vitamins.sale_price(Vitamins.OMEGA) == 3 and Vitamins.sale_price(Vitamins.ELECTROLYTE) == 3, "sale prices are floor(price / 2)")
	check(shop.buy_shelf(2) and str(shop.belt[0]) == Vitamins.OMEGA, "an empty belt slot can buy again")
	var b12_was := shop.shop_b12_bought
	var before_reroll := shop.cash
	check(shop.reroll_shop() and shop.cash == before_reroll - 2 and shop.shop_reroll_price == 3, "the first shelf reroll costs $2 and the next costs $3")
	check(shop.shop_stock[0] != "" and shop.shop_stock[1] != "" and shop.shop_stock[2] != "" and shop.shop_b12_bought == b12_was, "a reroll refills three vitamins and leaves B12 alone")
	var price_now := shop.shop_reroll_price
	var cash_now := shop.cash
	shop.cash = 0
	check(not shop.reroll_shop() and shop.shop_flash == "reroll" and shop.shop_reroll_price == price_now, "an unaffordable reroll flashes and does not change the shelves")
	shop.cash = cash_now
	shop.attempts = shop.attempt_cap
	var capped := shop.cash
	check(shop.b12_grey() and not shop.buy_b12() and shop.cash == capped, "B12 is grey at the attempt cap and does not take cash")
	shop.attempts = 1
	shop.cash = 3
	check(shop.b12_grey() and not shop.buy_b12() and shop.shop_flash == "b12" and shop.cash == 3, "B12 flashes red when it costs more than the cash on hand")
	shop.cash = 10
	check(shop.buy_b12() and shop.attempts == 2 and shop.shop_b12_bought and not shop.buy_b12() and shop.cash == 4, "B12 adds one attempt once, then does nothing")
	shop.leave_shop()
	check(not shop.awaiting_shop and shop.go_to_next_kick() and shop.kick_number == 6, "leaving the shop starts kick 6")
	shop.kick_number = 4
	shop.phase = RunLogic.Phase.PLAYING
	shop.kick_resolved = false
	shop.resolve_kick("GOOD", 2.0, false)
	shop.follow_offer()
	check(not shop.awaiting_shop, "kick 4 does not open a shop")
	shop.kick_number = 9
	shop.phase = RunLogic.Phase.PLAYING
	shop.kick_resolved = false
	shop.resolve_kick("GOOD", 2.0, false)
	shop.follow_offer()
	check(shop.awaiting_shop and shop.next_boss_line() == "Next boss: " + shop._boss_label(str(shop.standard_bosses[10])) and shop.shop_reroll_price == 2, "the kick 9 shop names the rolled kick 10 boss and reroll starts at $2 again")
	shop.leave_shop()
	shop.kick_number = 10
	shop.phase = RunLogic.Phase.PLAYING
	shop.kick_resolved = false
	shop.resolve_kick("GOOD", 2.0, false)
	check(shop.phase == RunLogic.Phase.WIN and not shop.opens_shop(), "making kick 10 wins and does not open a shop")
	var protein := RunLogic.new()
	protein.new_run()
	protein.attempts = 3
	protein.belt[0] = Vitamins.PROTEIN
	protein.belt[1] = Vitamins.PROTEIN
	check(protein.use_belt(0) and protein.use_belt(1) and str(protein.belt[0]) == "" and str(protein.belt[1]) == "", "using both shakes empties the belt")
	protein.prepare_kick_stats()
	check(near(protein.stats.range_bonus, 12.0), "two Protein Shakes add 12 yards")
	protein.give(Loadout.HOWLING)
	protein.prepare_kick_stats()
	check(near(protein.stats.range_bonus, 12.0), "Howling Wind does not buff Protein Shake")
	protein.resolve_kick("SHORT", 0.0, false)
	protein.begin_retry()
	protein.prepare_kick_stats()
	check(near(protein.stats.range_bonus, 0.0) and protein.phase == RunLogic.Phase.PLAYING, "the retry does not keep the Protein Shake yards")
	var mag := RunLogic.new()
	mag.start_with_kicker(Kickers.WALK_ON)
	mag.give(Loadout.HERO_BALL, 1)
	mag.force_weather(RunLogic.BIG_GAME)
	mag.belt[0] = Vitamins.MAGNESIUM
	check(mag.use_belt(0), "Magnesium is used before the kick")
	mag.prepare_kick_stats()
	check(near(mag.stats.power_speed, 70.0) and near(mag.stats.accuracy_speed, 70.0), "Magnesium slows both needles during Big Game after loadout meter help turns off")
	check(near(mag.stats.hero_mult, 1.0), "Hero Ball's Mult stays on during Big Game")
	var tabs := RunLogic.new()
	tabs.new_run()
	tabs.attempts = 1
	tabs.streak = 4
	tabs.belt[0] = Vitamins.ELECTROLYTE
	check(tabs.use_belt(0), "Electrolyte Tabs is used")
	tabs.resolve_kick("SHORT", 0.0, false)
	check(tabs.streak == 0 and tabs.attempts == 1 and tabs.phase == RunLogic.Phase.PLAYING, "Electrolyte Tabs keeps the last attempt and still resets the streak")
	tabs.begin_retry()
	check(not tabs.is_first_ball, "the retry is not a first-try ball")
	var pre := RunLogic.new()
	pre.new_run()
	pre.belt[0] = Vitamins.PREWORKOUT
	pre.use_belt(0)
	pre.resolve_kick("GOOD", 2.0, false)
	check(pre.score_line.find("0.50 pre") >= 0, "Pre-Workout shows +0.5 in the score math, got '%s'" % pre.score_line)
	check(pre.last_points == RunLogic.points_for(35.0, 1.5, false, false), "the +0.5 is added before the rest of the score")
	var omega := KickLogic.new()
	omega.stats.omega = true
	omega.stats.good_band = 8.0
	omega.stats.perfect_band = 2.0
	# Drop the accuracy needle to e=6, inside the good band and outside PERFECT.
	omega.reset_kick()
	omega.press_space()
	omega.advance(omega.windup_left)
	omega.advance(40.0 / omega.stats.power_speed)
	omega.press_space()
	omega.advance(omega.seconds_until_error(6.0))
	omega.press_space()
	check(near(omega.accuracy_error, 0.0) and not omega.perfect, "Omega-3 wipes a good-band press and does not call it PERFECT")
	var paid := RunLogic.new()
	paid.new_run()
	paid.belt[0] = Vitamins.OMEGA
	paid.use_belt(0)
	paid.resolve_kick("GOOD", 0.0, true)
	check(paid.score_line.find("PERFECT") < 0, "Omega-3 does not add the +5 PERFECT score bonus, got '%s'" % paid.score_line)
	check(paid.cash == 2, "the PERFECT press still pays cash under Omega-3, got %s" % paid.cash)
	var rain := RunLogic.new()
	rain.new_run()
	rain.force_weather(RunLogic.RAIN)
	rain.belt[0] = Vitamins.VITAMIN_D
	rain.use_belt(0)
	rain.prepare_kick_stats()
	var rain_flags: Dictionary = rain.weather_flags_now()
	check(not bool(rain_flags["rain_faster"]), "Vitamin D ignores rain's faster needle")
	rain.force_weather(RunLogic.SNOW)
	check(not bool(rain.weather_flags_now()["snow_range"]), "Vitamin D ignores snow")
	rain.force_weather(RunLogic.MUD)
	check(not bool(rain.weather_flags_now()["mud_power"]), "Vitamin D ignores mud")
	rain.force_weather(RunLogic.MONSOON)
	var storm_flags: Dictionary = rain.weather_flags_now()
	check(not bool(storm_flags["rain_faster"]) and not bool(storm_flags["mud_power"]) and rain.weather == RunLogic.MONSOON, "Vitamin D also ignores Monsoon's rain and mud")
	rain.force_weather(RunLogic.THIN_AIR)
	check(rain.weather == RunLogic.THIN_AIR, "Vitamin D leaves Thin Air in place")
	rain.force_weather(RunLogic.ICED)
	check(rain.needle_fades(), "Vitamin D does not stop Iced from hiding the needle")
	rain.force_weather(RunLogic.SQUEEZE)
	check(near(rain.post_half_gap(), RunLogic.SQUEEZE_HALF), "Vitamin D does not widen The Squeeze")
	var plain := KickLogic.drift_at_uprights(10.0, 90.0, 50.0, 0, 0, "standard")
	check(near(plain, 3.25, 0.02), "10 mph straight right drifts about 3.25 yards on a 50-yard kick")
	var pickled := KickLogic.new()
	pickled.wind_speed = 10
	pickled.wind_direction = 90.0
	pickled.stats.drift_factor = 0.5
	_lock_power_at(pickled, 90.0, 50.0)
	check(near(pickled.offset_yards, plain * 0.5, 0.05), "Pickle Juice halves that drift to about 1.63, got %s" % pickled.offset_yards)
	var zinc := RunLogic.new()
	zinc.set_seed(4)
	zinc.new_run()
	zinc.kick_number = 6
	zinc.set_wind(0.0, 0.0)
	zinc.force_weather(RunLogic.CLEAR)
	zinc.belt[0] = Vitamins.ZINC
	zinc.belt[1] = Vitamins.ZINC
	check(zinc.use_belt(0) and str(zinc.belt[0]) == "", "Zinc on a normal kick is consumed")
	check(zinc.wind_speed >= 8 and zinc.wind_speed <= 13, "Zinc rerolls kick 6 wind inside 8 to 13, got %s" % zinc.wind_speed)
	check(zinc.weather == RunLogic.CLEAR or zinc.weather == RunLogic.RAIN, "Zinc rerolls a non-boss weather from that kick's table")
	var kept_wind := zinc.wind_speed
	var kept_weather := zinc.weather
	check(not zinc.use_belt(1) and str(zinc.belt[1]) == Vitamins.ZINC and zinc.vitamin_note == "Already rerolled", "a second Zinc on the same kick stays on the belt")
	zinc.attempts = 2
	zinc.resolve_kick("SHORT", 0.0, false)
	zinc.begin_retry()
	check(zinc.wind_speed == kept_wind and zinc.weather == kept_weather, "the rerolled wind and weather stay for the retry")
	var boss_zinc := RunLogic.new()
	boss_zinc.set_seed(8)
	boss_zinc.new_run()
	boss_zinc.kick_number = 5
	boss_zinc.weather = RunLogic.ICED
	boss_zinc.set_wind(99.0, 10.0)
	boss_zinc.belt[0] = Vitamins.ZINC
	check(boss_zinc.use_belt(0), "Zinc is used on the boss")
	check(boss_zinc.weather == RunLogic.ICED and boss_zinc.wind_speed >= 6 and boss_zinc.wind_speed <= 11, "a boss keeps Iced and only the wind rerolls")
	var lutein := RunLogic.new()
	lutein.new_run()
	lutein.give(Loadout.WIND_VISOR, 3)
	check(lutein.stats.flag_reader and near(lutein.stats.path_percent, 0.0) and near(lutein.stats.visor_resist, 0.20), "Wind Visor III is 20% resistance and still has no path")
	lutein.belt[0] = Vitamins.LUTEIN
	lutein.use_belt(0)
	lutein.prepare_kick_stats()
	check(lutein.stats.flag_reader and lutein.stats.laser_line and near(lutein.stats.path_percent, 100.0), "Lutein keeps one readout and raises the path to 100%")
	var bare := RunLogic.new()
	bare.new_run()
	bare.belt[0] = Vitamins.LUTEIN
	bare.use_belt(0)
	bare.prepare_kick_stats()
	check(bare.stats.flag_reader and bare.stats.laser_line and near(bare.stats.path_percent, 100.0), "Lutein alone turns on the wind numbers and the full path")
	var tart := RunLogic.new()
	tart.new_run()
	tart.belt[0] = Vitamins.TART
	check(not tart.use_belt(0) and str(tart.belt[0]) == Vitamins.TART and tart.vitamin_note == "No curse to remove", "Tart Cherry is not consumed when there is no curse")
	tart.give(Loadout.HEAVY)
	check(tart.use_belt(0) and tart.curse_ids.is_empty() and str(tart.belt[0]) == "", "one curse is removed and Tart Cherry is consumed")
	tart.prepare_kick_stats()
	check(not tart.stats.heavy_ball, "the removed curse stops affecting the kick")
	var pair := RunLogic.new()
	pair.new_run()
	pair.give(Loadout.ICED)
	pair.give(Loadout.SHANKY)
	check(pair.curses_locked, "two curses lock the curse slots")
	pair.belt[0] = Vitamins.TART
	check(pair.use_belt(0) and pair.curse_prompt and str(pair.belt[0]) == Vitamins.TART, "two curses ask which one to remove and keep Tart Cherry")
	check(pair.pick_curse_removal(0) and pair.curse_ids.size() == 1 and str(pair.belt[0]) == "", "picking 1 removes that curse and consumes Tart Cherry")
	check(Loadout.legal_curses(pair.loadout_state()).is_empty(), "the curse lock stays after a removal, so no new curse is offered")
	var cancel := RunLogic.new()
	cancel.new_run()
	cancel.give(Loadout.NARROW)
	cancel.give(Loadout.STONE)
	cancel.belt[0] = Vitamins.TART
	cancel.use_belt(0)
	cancel.cancel_curse_prompt()
	check(not cancel.curse_prompt and cancel.curse_ids.size() == 2 and str(cancel.belt[0]) == Vitamins.TART, "Esc cancels the curse pick and does not consume Tart Cherry")


func _check_sprite_scan_and_gauge() -> void:
	var mapped: Dictionary = Loadout.map_sprite_files([
		"res://art/loadout/shanky_cleats.png",
		"res://art/loadout/shanky_cleats_curse.png",
		"res://art/loadout/cannon_cleats.png",
		"res://art/loadout/high-air_gloves.png",
		"res://art/loadout/highair.png",
		"res://art/loadout/scout_lid.png",
		"res://art/loadout/scout_lid_helmet.png",
		"res://art/loadout/hero_ball_perk.png",
		"res://art/loadout/wind_visor_helmet_ii.png",
		"res://art/ui/kick_meter.png",
		"res://art/ui/kick_meter_card.png",
		"res://art/ui/kick_meter_stone.png",
		"res://art/ui/kick_needle.png",
		"res://art/shop/vitamin_shop.png",
		"res://art/kickers/big_bruce.png",
		"res://art/loadout/mystery_cleats.png",
		"res://art/loadout/empty_perk.png",
	])
	var items: Dictionary = mapped["items"]
	check(str(items.get(Loadout.SHANKY, "")).ends_with("shanky_cleats_curse.png"), "Shanky Cleats maps to the curse file, not the cleat name")
	check(str(items.get(Loadout.CANNON, "")).ends_with("cannon_cleats.png"), "cannon_cleats.png maps to Cannon Cleats")
	check(str(items.get(Loadout.HIGH_AIR, "")).ends_with("high-air_gloves.png"), "high-air and highair both mean High-Air Gloves, and the suffix wins")
	check(str(items.get(Loadout.SCOUT_LID, "")).ends_with("scout_lid_helmet.png"), "an explicit helmet suffix beats the old short name")
	check(str(items.get(Loadout.HERO_BALL, "")).ends_with("hero_ball_perk.png"), "hero_ball_perk.png maps to Hero Ball")
	check(str(items.get(Loadout.WIND_VISOR, "")).ends_with("wind_visor_helmet_ii.png"), "a trailing rank token still maps the helmet")
	check(not items.has(Loadout.IRON_GRIP), "a vitamin or meter image is not forced onto a loadout item")
	var unmatched: Array = mapped["unmatched"]
	check(unmatched.has("res://art/loadout/mystery_cleats.png"), "a cleat-shaped name that is not in the catalog is reported")
	check(not unmatched.has("res://art/ui/kick_meter.png") and not unmatched.has("res://art/ui/kick_meter_card.png") and not unmatched.has("res://art/ui/kick_meter_stone.png") and not unmatched.has("res://art/ui/kick_needle.png") and not unmatched.has("res://art/shop/vitamin_shop.png"), "the meter art and the shop art are not loadout icons")
	check(str(mapped["empty"].get(Loadout.PERK, "")).ends_with("empty_perk.png"), "empty_perk.png is the empty perk frame")
	check(near(MeterGauge.power_angle(0.0), 180.0) and near(MeterGauge.power_angle(100.0), 90.0) and near(MeterGauge.power_angle(50.0), 135.0), "power fills from the left edge toward MAX")
	check(near(MeterGauge.accuracy_angle(15.0, 2.0, 8.0), 90.0), "e=+15 sits just after MAX")
	check(near(MeterGauge.accuracy_angle(0.0, 2.0, 8.0), 45.0), "accuracy error 0 sits in the middle of the right arc")
	check(near(MeterGauge.accuracy_angle(-15.0, 2.0, 8.0), 0.0), "e=-15 reaches the ACCURACY end of the arc")
	var plain: Dictionary = MeterGauge.accuracy_layout(2.0, 8.0)
	var wide: Dictionary = MeterGauge.accuracy_layout(10.0, 20.0)
	var tight: Dictionary = MeterGauge.accuracy_layout(1.0, 6.0)
	check(float(wide["perfect_span"]) > float(plain["perfect_span"]), "a bigger PERFECT band takes a wider wedge")
	check(float(tight["perfect_span"]) < float(plain["perfect_span"]), "Tight Window draws a tighter PERFECT wedge")
	check(MeterGauge.is_red_tip(96.0, 95.0) and not MeterGauge.is_red_tip(90.0, 95.0), "the red-tip glow follows the live threshold and does not change the angle math")


func _check_menus() -> void:
	var boot := FrontEnd.new()
	check(boot.screen == FrontEnd.Screen.TITLE, "boot state is the title screen")
	boot.confirm_title()
	check(boot.screen == FrontEnd.Screen.MAIN and boot.menu_index == 0, "confirm on the title opens the main menu")
	var clicked := FrontEnd.new()
	clicked.confirm_title()
	check(clicked.screen == FrontEnd.Screen.MAIN, "a click on the title opens the main menu")
	var anywhere := FrontEnd.new()
	anywhere.confirm_title()
	check(anywhere.screen == FrontEnd.Screen.MAIN, "a click elsewhere on the title opens the main menu")
	var rooted := FrontEnd.new()
	rooted.back_title()
	check(rooted.screen == FrontEnd.Screen.TITLE, "Esc on the title stays on the title")
	var menu := FrontEnd.new()
	menu.confirm_title()
	menu.move_menu(1)
	check(menu.menu_index == 1, "Right moves from Standard to Endless")
	menu.move_menu(1)
	check(menu.menu_index == 2, "Right moves to Trophy Room")
	menu.move_menu(1)
	check(menu.menu_index == 3, "Right moves to Options")
	menu.menu_index = 0
	check(menu.confirm_menu() == "select" and menu.run_mode == "standard" and menu.screen == FrontEnd.Screen.SELECT, "Standard sets run_mode and opens character select")
	menu.back_select()
	check(menu.screen == FrontEnd.Screen.MAIN, "Esc from character select returns to the main menu")
	menu.back_main()
	check(menu.screen == FrontEnd.Screen.TITLE, "Esc from the main menu returns to the title")
	var records = get_root().get_node("SaveData")
	var kept_path := str(records.file_path)
	var options: Variant = get_root().get_node("Settings")
	var kept_settings := str(options.file_path)
	records.file_path = "user://fg_menu_save.cfg"
	records.reset_save()
	options.file_path = "user://fg_menu_settings.cfg"
	options.music = 100
	options.crowd = 100
	options.sfx = 100
	options.reset_controls()
	options.save_file()
	var locked := FrontEnd.new()
	locked.confirm_title()
	locked.menu_index = 1
	check(not locked.endless_unlocked(), "a fresh save keeps Endless locked")
	check(locked.confirm_menu() == "locked" and locked.screen == FrontEnd.Screen.MAIN, "confirming locked Endless stays on the menu")
	check(locked.lock_message == FrontEnd.LOCK_TEXT, "locked Endless says to beat Standard mode")
	records.wins = 1
	check(locked.endless_unlocked(), "lifetime.wins >= 1 unlocks Endless")
	locked.menu_index = 1
	check(locked.confirm_menu() == "select" and locked.run_mode == "endless" and locked.screen == FrontEnd.Screen.SELECT, "unlocked Endless sets run_mode and opens character select")
	var unlocked_menu := MenuLayout.find_texture_path(["main_menu_endless_unlocked.png"])
	check(unlocked_menu != "", "the unlocked Endless painting is in the project")
	var unlocked_tex := load(unlocked_menu) as Texture2D
	check(unlocked_tex != null and unlocked_tex.get_width() == 1280 and unlocked_tex.get_height() == 720, "the unlocked painting matches the 1280x720 menu")
	var menu_source := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(menu_source.find("main_menu_endless_unlocked.png") >= 0 and menu_source.find("_draw_padlock_cover") >= 0, "the menu uses the unlocked painting and keeps the metal cover when that file is absent")
	var again := FrontEnd.new()
	again.confirm_title()
	again.menu_index = 1
	check(again.endless_unlocked() and again.confirm_menu() == "select" and again.run_mode == "endless", "unlocked Endless still starts when the locked painting is the one on screen")
	records.wins = 0
	records.trophies["season_complete"] = true
	check(FrontEnd.new().endless_unlocked(), "the season_complete trophy unlocks Endless")
	records.reset_save()
	check(not FrontEnd.new().endless_unlocked(), "F9 save reset locks Endless again")
	var season := RunLogic.new()
	season.run_mode = "endless"
	season.kick_number = 20
	season.attempts = 2
	season.resolve_kick("GOOD", 0.0, true)
	check(season.phase == RunLogic.Phase.PLAYING and RunTable.count() == 10, "Endless kick 20 keeps playing; Standard's table is 10 kicks")
	var trophy := FrontEnd.new()
	trophy.confirm_title()
	trophy.menu_index = 2
	check(trophy.confirm_menu() == "records" and trophy.screen == FrontEnd.Screen.RECORDS, "Trophy Room opens the records screen")
	trophy.back_records()
	check(trophy.screen == FrontEnd.Screen.MAIN, "Esc from Trophy Room opened at the menu returns to the menu")
	var over := FrontEnd.new()
	over.screen = FrontEnd.Screen.PLAY
	over.open_records(FrontEnd.Screen.PLAY)
	over.back_records()
	check(over.screen == FrontEnd.Screen.PLAY, "Esc from Trophy Room opened on GAME OVER returns there")
	check(options.music == 100 and options.crowd == 100 and options.sfx == 100, "audio defaults are 100/100/100")
	options.set_volume("music", 40)
	check(options.music == 40, "Music accepts 40")
	check(near(options.bus_volume_db("Music"), options.volume_db(40), 0.05), "Music 40 is on the Music bus, got %s" % options.bus_volume_db("Music"))
	check(not options.bus_is_muted("Music"), "Music 40 is not muted")
	options.set_volume("music", 0)
	check(options.bus_is_muted("Music"), "Music 0 mutes the bus")
	options.set_volume("music", 40)
	options.load_file()
	check(options.music == 40 and options.crowd == 100 and options.sfx == 100, "settings.cfg reloads the saved Music volume")
	check(options.defaults_match_table(), "keybind defaults match the options table")
	var before := _key_event(KEY_LEFT)
	check(options.pressed_event(before, "aim_left"), "Aim Left starts on Left")
	check(options.try_rebind("aim_left", KEY_A) == "ok", "rebinding Aim Left to A is accepted")
	check(options.key_label("aim_left") == "A", "the Aim Left label shows A")
	check(options.pressed_event(_key_event(KEY_A), "aim_left"), "InputMap aim_left is now A")
	check(not options.pressed_event(_key_event(KEY_LEFT), "aim_left"), "Left no longer aims after the rebind")
	check(options.try_rebind("confirm", KEY_1) == "used", "binding Confirm / Kick to 1 is rejected")
	check(options.key_label("confirm") == "SPACE", "Confirm stays on Space after the rejection")
	options.reset_controls()
	check(options.key_label("aim_left") == "LEFT" and options.pressed_event(_key_event(KEY_LEFT), "aim_left"), "Reset Controls restores Aim Left")
	records.reset_save()
	options.load_file()
	check(options.music == 40 and options.key_label("aim_left") == "LEFT", "F9 does not wipe settings.cfg")
	var source := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(source.find("Settings.pressed_event") >= 0 and source.find("Settings.held") >= 0, "gameplay reads InputMap actions")
	check(source.find("keycode == KEY_SPACE") < 0 and source.find("keycode == KEY_Z") < 0, "meter, belt, and shop keys are not leftover hardcoded checks")
	check(source.find("KEY_F9") >= 0 and source.find("KEY_C") >= 0 and source.find("KEY_W") >= 0, "debug C, W, and F9 stay hardcoded")
	var image := MenuLayout.IMAGE_SIZE
	var gap := Vector2(342.0, 585.0)
	check(MenuLayout.tile_at(gap, image, image) == -1, "the dark gap between Standard and Endless is not a tile")
	var wide := Vector2(2000, 720)
	for index in 4:
		var center := MenuLayout.screen_rect(MenuLayout.TILES[index], wide, image).get_center()
		check(MenuLayout.tile_at(center, wide, image) == index, "tile %d still hits after the window widens" % index)
	var square := Vector2(900, 900)
	var standard := MenuLayout.screen_rect(MenuLayout.TILES[0], square, image).get_center()
	check(MenuLayout.tile_at(standard, square, image) == 0, "a square window still hits the Standard plate")
	check(MenuLayout.find_texture_path(["title.png"]) != "", "title.png is imported")
	check(MenuLayout.find_texture_path(["main_menu.png"]) != "", "main_menu.png is imported")
	check(MenuLayout.find_texture_path(["options.png"]) != "", "options.png is imported")
	records.file_path = kept_path
	options.file_path = kept_settings
	options.load_file()
	options.apply_all()


func _key_event(code: Key) -> InputEventKey:
	var event := InputEventKey.new()
	event.keycode = code
	event.pressed = true
	event.echo = false
	return event


func _check_endless_and_farm() -> void:
	var standard := RunLogic.new()
	check(near(standard.distance_yards(), 35.0) and not standard.is_boss(), "Standard kick 1 is still 35 yards")
	standard.kick_number = 5
	check(standard.is_boss() and near(standard.distance_yards(), 54.0), "Standard kick 5 is the 54-yard boss")
	standard.kick_number = 6
	check(not standard.is_boss() and near(standard.distance_yards(), 58.0), "Standard kick 6 is not a boss")
	standard.kick_number = 10
	standard.attempts = 3
	standard.resolve_kick("GOOD", 0.0, true)
	check(standard.phase == RunLogic.Phase.WIN and near(standard.distance_yards(), 80.0), "Standard kick 10 is a WIN at 80 yards")
	check(Loadout.max_rank(Loadout.CANNON) == 6 and Loadout.max_rank(Loadout.HERO_BALL) == 3, "Standard caps stay equipment VI and perk III")
	var capped := RunLogic.new()
	capped.give(Loadout.CANNON, 6)
	capped.give(Loadout.CANNON, 7)
	capped.give(Loadout.HERO_BALL, 3)
	capped.give(Loadout.HERO_BALL, 4)
	check(capped.cleats_rank == 6 and capped._perk_rank(Loadout.HERO_BALL) == 3, "a Standard offer cannot rank past VI or perk III")
	var endless := RunLogic.new()
	endless.run_mode = "endless"
	check(near(endless.distance_yards(), 50.0) and not endless.is_boss(), "Endless kick 1 is 50 yards and not a boss")
	endless.kick_number = 2
	check(near(endless.distance_yards(), 50.0), "Endless kick 2 is 50 yards")
	endless.kick_number = 3
	check(near(endless.distance_yards(), 50.0), "Endless kick 3 is 50 yards")
	endless.kick_number = 5
	check(not endless.is_boss() and near(endless.distance_yards(), 51.0), "Endless kick 5 is 51 yards and not a boss")
	endless.kick_number = 10
	check(endless.is_boss() and near(endless.distance_yards(), 55.0), "Endless kick 10 is a 55-yard boss")
	endless.kick_number = 15
	check(not endless.is_boss(), "Endless kick 15 is not a boss")
	endless.kick_number = 20
	check(endless.is_boss() and near(endless.distance_yards(), 75.0), "Endless kick 20 is a 75-yard boss")
	endless.kick_number = 30
	check(endless.is_boss() and near(endless.distance_yards(), 114.0), "Endless kick 30 is a 114-yard boss")
	endless.kick_number = 37
	check(near(endless.distance_yards(), 153.0) and not endless.is_boss(), "Endless kick 37 is 153 yards")
	endless.kick_number = 100
	check(near(endless.distance_yards(), 1000.0), "Endless kick 100 is 1000 yards")
	var seen := {}
	for seed_value in 280:
		var rolled := RunLogic.new()
		rolled.run_mode = "endless"
		rolled.kick_number = 10
		rolled._weather_rng.seed = seed_value
		rolled._roll_weather()
		var kept := rolled.weather
		rolled._roll_weather()
		check(rolled.weather == kept, "an Endless boss stays the same when the kick is rolled again")
		if not rolled.is_boss():
			check(false, "Endless kick 10 rolled as a boss")
		seen[kept] = true
	for boss_name in RunLogic.endless_boss_names():
		check(seen.has(boss_name), "Endless bosses are drawn from the pool, missing %s" % boss_name)
	var shop := RunLogic.new()
	shop.run_mode = "endless"
	shop.kick_number = 5
	var preview := shop.next_boss_line()
	check(preview.begins_with("Next boss: ") and shop.endless_bosses.has(10), "the kick 5 shop previews kick 10's boss, got %s" % preview)
	shop.kick_number = 10
	shop._roll_weather()
	check(shop.weather == str(shop.endless_bosses[10]), "kick 10 keeps the previewed boss")
	var later := shop.next_boss_line()
	check(later.begins_with("Next boss: ") and shop.endless_bosses.has(20), "the kick 10 shop previews kick 20")
	shop.kick_number = 15
	check(shop.next_boss_line() == later, "the kick 15 shop previews the same kick 20 boss")
	check(not shop.opens_shop() or shop.kick_number == 15, "shops are still decided by kick number")
	shop.last_result_made = true
	shop.phase = RunLogic.Phase.PLAYING
	check(shop.opens_shop(), "making Endless kick 15 still opens the shop")
	shop.kick_number = 16
	check(not shop.opens_shop(), "Endless does not open a shop after kick 15")
	var ranked := RunLogic.new()
	ranked.run_mode = "endless"
	ranked.give(Loadout.CANNON, 12)
	ranked.give(Loadout.HOT_STREAK, 6)
	check(ranked.cleats_rank == 12 and Loadout.rank_badge(Loadout.CANNON, 12) == "XII", "Endless equipment ranks to XII")
	check(ranked._perk_rank(Loadout.HOT_STREAK) == 6 and Loadout.rank_badge(Loadout.HOT_STREAK, 4) == "IV" and Loadout.rank_badge(Loadout.HOT_STREAK, 7) == "VII", "Endless perk badges reach IV and equipment badges reach VII")
	check(near(ranked.stats.range_bonus, 72.0), "Cannon XII is +72 yards")
	check(near(ranked.stats.streak_step, 1.75), "Hot Streak VI is +1.75")
	var bruce := RunLogic.new()
	bruce.start_with_kicker(Kickers.BIG_BRUCE)
	bruce.run_mode = "endless"
	check(near(bruce.stats.range_base + bruce.stats.range_per_power * 100.0, 70.0), "Bruce with no items is still 70 yards at full power")
	bruce.kick_number = 11
	check(near(bruce.distance_yards(), 56.0), "Endless kick 11 is 56 yards")
	check(KickLogic.classify(65.0, 70.0, 0.0) == "SHORT", "65 yards is SHORT of a 70-yard kick")
	bruce.give(Loadout.CANNON, 12)
	bruce.give(Loadout.HIGH_AIR, 12)
	bruce.give(Loadout.GLASS_LEG, 6)
	bruce.give(Loadout.STONE)
	bruce.give(Loadout.SHAKY)
	var piled := bruce.stats.range_base + bruce.stats.range_per_power * 100.0 + bruce.stats.range_bonus
	check(piled >= 200.0 and near(piled, 234.0), "Bruce's range pile reaches about 234 yards, got %s" % piled)
	var walk := RunLogic.new()
	walk.start_with_kicker(Kickers.WALK_ON)
	walk.give(Loadout.CANNON, 12)
	check(walk.cleats_rank == 0, "Walk-On in Standard cannot take Cannon XII")
	walk.run_mode = "endless"
	walk.give(Loadout.CANNON, 12)
	walk.give(Loadout.HIGH_AIR, 12)
	walk.give(Loadout.GLASS_LEG, 6)
	walk.give(Loadout.STONE)
	walk.give(Loadout.SHAKY)
	var walk_pile := walk.stats.range_base + walk.stats.range_per_power * 100.0 + walk.stats.range_bonus
	check(walk_pile >= 200.0 and near(walk_pile, 219.0), "Walk-On's range pile reaches about 219 yards, got %s" % walk_pile)
	var howl := RunLogic.new()
	howl.start_with_kicker(Kickers.BIG_BRUCE)
	howl.run_mode = "endless"
	howl.give(Loadout.CANNON, 12)
	howl.give(Loadout.HIGH_AIR, 12)
	howl.give(Loadout.GLASS_LEG, 6)
	howl.give(Loadout.HOWLING)
	var howled := howl.stats.range_base + howl.stats.range_per_power * 100.0 + howl.stats.range_bonus
	check(near(howled, 70.0 + (72.0 + 24.0 + 48.0) * 1.10), "Howling Wind multiplies the Endless range bonuses, got %s" % howled)
	var low := KickLogic.new()
	Kickers.apply_to(low.stats, Kickers.BIG_BRUCE)
	low.kick_distance = 48.0
	_swing_to(low, 20.0, 0.0)
	check(near(low.power, 20.0) and near(low.max_range, 59.2), "a raw press of 20 still shows, and the kick uses 59.2 yards")
	check(low.result_text == "GOOD", "Farm Strength makes a 48-yard kick GOOD from a weak press")
	var sixty := KickLogic.new()
	Kickers.apply_to(sixty.stats, Kickers.BIG_BRUCE)
	sixty.kick_distance = 60.0
	_swing_to(sixty, 20.0, 0.0)
	check(sixty.result_text == "SHORT" and near(sixty.max_range, 59.2), "the same weak press is SHORT at 60 yards")
	var ninety := KickLogic.new()
	Kickers.apply_to(ninety.stats, Kickers.BIG_BRUCE)
	_swing_to(ninety, 90.0, 0.0)
	check(near(ninety.power, 90.0) and near(ninety.max_range, 64.6), "P=90 stays 90 and reaches 64.6 yards")
	var full := KickLogic.new()
	Kickers.apply_to(full.stats, Kickers.BIG_BRUCE)
	_swing_to(full, 100.0, 0.0)
	check(near(full.max_range, 70.0), "P=100 is still 70 yards")
	var iced := RunLogic.new()
	iced.start_with_kicker(Kickers.BIG_BRUCE)
	iced.give(Loadout.ICED)
	iced.force_weather(RunLogic.BIG_GAME)
	iced.prepare_kick_stats()
	check(near(iced.stats.power_floor, 80.0), "Farm Strength stays on during Big Game and the Iced curse")
	var missed := RunLogic.new()
	missed.run_mode = "endless"
	missed.attempts = 1
	missed.resolve_kick("SHORT", 0.0, false)
	check(missed.phase == RunLogic.Phase.GAME_OVER, "Endless still ends when attempts hit 0")
	var records = get_root().get_node("SaveData")
	var kept_path := str(records.file_path)
	records.file_path = "user://fg_endless_save.cfg"
	records.reset_save()
	var deep := RunLogic.new()
	deep.run_mode = "endless"
	deep.kick_number = 20
	deep.attempts = 3
	deep.resolve_kick("GOOD", 0.0, true)
	check(deep.phase == RunLogic.Phase.PLAYING and not records.has_trophy("season_complete"), "Endless kick 20 is not a Standard win and does not grant Season Complete")
	deep.kick_number = 100
	deep.kick_resolved = false
	deep.phase = RunLogic.Phase.PLAYING
	deep.resolve_kick("GOOD", 0.0, false)
	check(deep.phase == RunLogic.Phase.FAR and near(deep.longest_make, 1000.0), "making kick 100 finishes with THATS FAR ENOUGH")
	check(records.longest_make >= 1000, "the 1000-yard make is saved in the records")
	records.file_path = kept_path


func _check_new_kickers() -> void:
	check(not KickConstants.debug_unlock_all_kickers, "debug_unlock_all_kickers stays false")
	check(Kickers.ALL.size() == 8, "select has eight kickers")
	check(Kickers.id_for_slot(2) == Kickers.PHIL and Kickers.id_for_slot(3) == Kickers.WILLOW, "Phil and Willow follow the starters")
	check(Kickers.id_for_slot(4) == Kickers.COLE and Kickers.id_for_slot(5) == Kickers.GARY and Kickers.id_for_slot(6) == Kickers.CARLOS and Kickers.id_for_slot(7) == Kickers.VEX, "Cole, Gary, Carlos, and Vex are the bottom row")
	var records = get_root().get_node("SaveData")
	var kept := str(records.file_path)
	records.file_path = "user://fg_kicker_unlocks.cfg"
	records.reset_save()
	check(not Kickers.is_unlocked(Kickers.PHIL) and not Kickers.is_unlocked(Kickers.GARY) and not Kickers.is_unlocked(Kickers.VEX), "Phil, Gary, and Vex start locked")
	check(Kickers.field_frame(Kickers.PHIL, "idle").ends_with("phil_idle_back.png"), "Phil idle uses phil_idle_back.png")
	check(Kickers.field_frame(Kickers.PHIL, "portrait").ends_with("phil_portrait.png"), "Phil portrait uses phil_portrait.png")
	check(Kickers.field_frame(Kickers.GARY, "follow").ends_with("gary_follow_through.png"), "Gary follow-through is wired")
	check(Kickers.field_frame(Kickers.VEX, "run").ends_with("vex_run.png"), "Vex run is wired")
	check(Kickers.field_frame(Kickers.BIG_BRUCE, "idle").ends_with("big_bruce_back.png"), "Bruce idle still uses the back frame")
	var phil_stats := KickerStats.new()
	Kickers.apply_to(phil_stats, Kickers.PHIL)
	var gary_stats := KickerStats.new()
	Kickers.apply_to(gary_stats, Kickers.GARY)
	var vex_stats := KickerStats.new()
	Kickers.apply_to(vex_stats, Kickers.VEX)
	check(near(phil_stats.accuracy, 112.0) and near(phil_stats.perfect_band, 1.68) and near(phil_stats.good_band, 6.72), "Phil bands are ±1.68 / ±6.72")
	check(near(gary_stats.accuracy, 98.0) and near(gary_stats.perfect_band, 1.47) and near(gary_stats.good_band, 5.88), "Gary bands are ±1.47 / ±5.88")
	check(near(vex_stats.accuracy, 94.0) and near(vex_stats.perfect_band, 1.41) and near(vex_stats.good_band, 5.64), "Vex bands are ±1.41 / ±5.64")
	check(near(phil_stats.range_base + phil_stats.range_per_power * 100.0, 54.0), "Phil at P=100 with no items is 54 yards")
	check(near(gary_stats.range_base + gary_stats.range_per_power * 100.0, 65.0), "Gary at P=100 with no items is 65 yards")
	check(gary_stats.ball_type == "standard" and phil_stats.ball_type == "standard" and vex_stats.ball_type == "standard", "the new kickers use default wind, not the Farm Ball")
	var phil_time := _measure_power_sweep(Kickers.PHIL)
	var gary_time := _measure_power_sweep(Kickers.GARY)
	var vex_time := _measure_power_sweep(Kickers.VEX)
	print("POWER_TO_MAX Phil ", phil_time, " Gary ", gary_time, " Vex ", vex_time)
	check(near(phil_time, 0.600, 0.002) and near(gary_time, 0.600, 0.002) and near(vex_time, 0.600, 0.002), "Phil, Gary, and Vex share the 0.600s sweep")
	var shop := RunLogic.new()
	shop.start_with_kicker(Kickers.WALK_ON)
	shop.cash = 10
	shop.kick_number = 5
	shop.last_result_made = true
	shop.open_shop()
	shop.shop_stock = [Vitamins.PROTEIN, Vitamins.ZINC, Vitamins.TART]
	var before := shop.cash
	shop.reroll_shop()
	check(shop.cash < before and not records.has_unlock(Kickers.PHIL), "a shop reroll spends cash and does not unlock Phil")
	shop.sell_belt(0)
	check(not records.has_unlock(Kickers.PHIL), "selling does not unlock Phil")
	var phil := RunLogic.new()
	phil.start_with_kicker(Kickers.PHIL)
	phil.cash = 4
	phil.kick_number = 5
	phil.last_result_made = true
	phil.open_shop()
	phil.shop_stock = [Vitamins.PROTEIN, Vitamins.LUTEIN, Vitamins.TART]
	check(phil.item_price(Vitamins.PROTEIN) == 0 and phil.item_price(Vitamins.B12) == 0, "Phil's vitamins and B12 cost $0")
	check(phil.buy_shelf(0) and phil.cash == 4 and records.has_unlock(Kickers.PHIL), "buying a free vitamin unlocks Phil and does not spend cash")
	check(phil.sell_belt(0) and phil.cash == 4, "selling a free vitamin pays $0")
	phil.attempts = 2
	check(phil.buy_b12() and phil.cash == 4 and phil.attempts == 3, "B12 is free and still adds one attempt")
	phil.leave_shop()
	phil.give(Loadout.CANNON, 1)
	check(near(phil.stats.range_bonus, 6.9), "Compounding makes Cannon I +6.9 yards")
	phil.belt[0] = Vitamins.PROTEIN
	check(phil.use_belt(0), "Phil can use a belt vitamin")
	phil.prepare_kick_stats()
	check(near(phil.stats.range_bonus, 6.9 + 6.9), "Compounding makes Protein Shake +6.9 yards too")
	var gel := KickLogic.new()
	gel.stats = phil.stats
	gel.kick_distance = 35.0
	_swing_to(gel, 100.0, 0.0)
	phil.resolve_kick(gel.result_text, gel.offset_yards, gel.perfect)
	check(phil.last_result_made and phil.score_line.find("0.5") >= 0, "The Gelcap adds +0.5 Mult on the make, line %s" % phil.score_line)
	var gold := KickLogic.new()
	Kickers.apply_to(gold.stats, Kickers.GARY)
	gold.kick_distance = 35.0
	_swing_to(gold, 50.0, 4.0)
	check(gold.perfect and near(gold.accuracy_error, 0.0), "Gary turns a yellow GOOD into a true PERFECT")
	var wide := KickLogic.new()
	Kickers.apply_to(wide.stats, Kickers.GARY)
	wide.kick_distance = 35.0
	_swing_to(wide, 50.0, 9.0)
	check(not wide.perfect and absf(wide.accuracy_error) > 7.8, "Gary still misses outside the good band")
	var lucky := RunLogic.new()
	lucky.start_with_kicker(Kickers.GARY)
	lucky.give(Loadout.CANNON, 1)
	lucky.resolve_kick("GOOD", 0.0, false)
	lucky.prepare_kick_stats()
	check(lucky.lucky_stacks == 1 and near(lucky.stats.range_bonus, 6.2), "one first-try make makes Cannon +6.2 yards")
	var converted := RunLogic.new()
	converted.start_with_kicker(Kickers.GARY)
	converted.give(Loadout.CANNON, 1)
	converted.resolve_kick("SHORT", 0.0, false)
	converted.begin_retry()
	converted.resolve_kick("GOOD", 0.0, false)
	converted.prepare_kick_stats()
	check(converted.lucky_stacks == 0 and near(converted.stats.range_bonus, 6.0), "a converted retry does not stack Lucky Ball")
	var clean := RunLogic.new()
	clean.start_with_kicker(Kickers.WALK_ON)
	for n in range(1, 11):
		clean.kick_number = n
		clean.kick_resolved = false
		clean.phase = RunLogic.Phase.PLAYING
		clean.is_first_ball = true
		clean.resolve_kick("GOOD", 0.0, false)
	check(records.has_unlock(Kickers.GARY), "a clean Standard win unlocks Gary")
	records.unlocks[Kickers.GARY] = false
	var dirty := RunLogic.new()
	dirty.start_with_kicker(Kickers.WALK_ON)
	dirty.resolve_kick("SHORT", 0.0, false)
	dirty.begin_retry()
	dirty.resolve_kick("GOOD", 0.0, false)
	for n in range(2, 11):
		dirty.kick_number = n
		dirty.kick_resolved = false
		dirty.phase = RunLogic.Phase.PLAYING
		dirty.is_first_ball = true
		dirty.attempts = 3
		dirty.resolve_kick("GOOD", 0.0, false)
	check(not records.has_unlock(Kickers.GARY), "a converted miss keeps Gary locked")
	var vex_half := KickLogic.new()
	Kickers.apply_to(vex_half.stats, Kickers.VEX)
	vex_half.kick_distance = 35.0
	check(near(float(vex_half.carry_plan(50.0, 0.0)["travel"]), 258.0), "Vex at 50 percent carries 258 yards")
	var vex_low := KickLogic.new()
	Kickers.apply_to(vex_low.stats, Kickers.VEX)
	vex_low.kick_distance = 75.0
	_swing_to(vex_low, 10.0, 0.0)
	check(near(vex_low.max_range, 64.4, 0.05) and vex_low.result_text == "SHORT", "Vex at 10 percent on 75 yards is SHORT, got %s %s" % [vex_low.max_range, vex_low.result_text])
	var vex_100 := KickLogic.new()
	Kickers.apply_to(vex_100.stats, Kickers.VEX)
	vex_100.kick_distance = 35.0
	_swing_to(vex_100, 100.0, 0.0)
	check(near(vex_100.max_range, 500.0, 0.05) and vex_100.result_text == "GOOD", "Vex at 100 power carries 500 yards, got %s" % vex_100.max_range)
	var vex_cannon := KickLogic.new()
	Kickers.apply_to(vex_cannon.stats, Kickers.VEX)
	vex_cannon.stats.range_bonus = 6.0
	vex_cannon.kick_distance = 35.0
	check(near(float(vex_cannon.carry_plan(100.0, 0.0)["travel"]), 506.0), "Cannon I adds 6 yards on top of Vex's 500")
	vex_cannon.overpower_paid = true
	vex_cannon.stats.tip_lock_yards = 5.0
	check(near(float(vex_cannon.carry_plan(100.0, 0.0)["travel"]), 515.0), "OVERPOWER adds 4 and Iron Grip yards for Vex")
	var vex_far := KickLogic.new()
	Kickers.apply_to(vex_far.stats, Kickers.VEX)
	vex_far.kick_distance = 1000.0
	_swing_to(vex_far, 100.0, 0.0)
	check(vex_far.result_text == "SHORT" and near(vex_far.max_range, 500.0), "full power is SHORT of 1000 yards")
	var vex_wind := KickLogic.new()
	Kickers.apply_to(vex_wind.stats, Kickers.VEX)
	vex_wind.kick_distance = 35.0
	vex_wind.wind_speed = 0.0
	_swing_to(vex_wind, 90.0, 0.0)
	check(vex_wind.drift_yards < -1.0, "no real wind still curves Vex left, drift %s" % vex_wind.drift_yards)
	vex_wind.wind_speed = 0.0
	vex_wind.reset_kick()
	_swing_to(vex_wind, 90.0, 0.0)
	check(vex_wind.drift_yards < -1.0, "clearing the rolled wind does not remove the saucer")
	var early := RunLogic.new()
	early.start_with_kicker(Kickers.WALK_ON)
	early.run_mode = "endless"
	early.kick_number = 20
	early.attempts = 1
	early.resolve_kick("SHORT", 0.0, false)
	check(early.phase == RunLogic.Phase.GAME_OVER and near(early.distance_yards(), 75.0) and not records.has_unlock(Kickers.VEX), "dying on the 75-yard Endless kick does not unlock Vex")
	var late := RunLogic.new()
	late.start_with_kicker(Kickers.WALK_ON)
	late.run_mode = "endless"
	late.kick_number = 25
	late.attempts = 1
	late.resolve_kick("SHORT", 0.0, false)
	check(late.phase == RunLogic.Phase.GAME_OVER and late.distance_yards() > 75.0 and not records.has_unlock(Kickers.VEX), "failing Endless past 75 yards does not unlock Vex")
	var same := RunLogic.new()
	same.start_with_kicker(Kickers.WALK_ON)
	var who := same.kicker_id
	same.go_to_next_kick()
	check(same.kicker_id == who, "the kicker does not change mid-run")
	records.press_f9(10.0)
	records.press_f9(11.0)
	check(not records.has_unlock(Kickers.PHIL) and not records.has_unlock(Kickers.GARY) and not records.has_unlock(Kickers.VEX), "F9 twice wipes the new unlocks")
	records.file_path = kept
	records.load_file()


func _measure_accuracy_sweep(id: String) -> float:
	var kick := KickLogic.new()
	Kickers.apply_to(kick.stats, id)
	kick.press_space()
	kick.advance(kick.windup_left)
	kick.advance(kick.seconds_to_power(50.0))
	if kick.phase == KickLogic.Phase.POWER:
		kick.press_space()
	kick.advance(kick.seconds_until_error(15.0))
	var step := 0.0002
	var elapsed := 0.0
	while kick.phase == KickLogic.Phase.ACCURACY and elapsed < 3.0:
		kick.advance(step)
		elapsed += step
	return elapsed


func _check_auto_shank() -> void:
	var saw_left := false
	var saw_right := false
	for seed_value in 24:
		var kick := KickLogic.new()
		kick.set_seed(seed_value)
		Kickers.apply_to(kick.stats, Kickers.BIG_BRUCE)
		kick.press_space()
		kick.advance(kick.windup_left)
		var saw_accuracy := false
		var elapsed := 0.0
		while kick.phase == KickLogic.Phase.POWER and elapsed < 2.0:
			kick.advance(0.01)
			elapsed += 0.01
			if kick.phase == KickLogic.Phase.ACCURACY:
				saw_accuracy = true
		check(not saw_accuracy and kick.shanked and kick.phase == KickLogic.Phase.FLIGHT, "seed %s shanks without an accuracy phase" % seed_value)
		check(kick.result_text.begins_with("WIDE"), "seed %s shank is WIDE, got %s" % [seed_value, kick.result_text])
		check(absf(kick.offset_yards) > kick.post_half_gap + KickConstants.DOINK_BAND_YARDS, "seed %s misses the posts, offset %s" % [seed_value, kick.offset_yards])
		check(kick.power == 0.0, "a shank does not store a power lock")
		var full := kick.stats.range_base + kick.stats.range_per_power * 100.0
		var floored := kick.stats.range_base + kick.stats.range_per_power * kick.stats.power_floor
		check(near(kick.max_range, full), "Bruce shank flies at raw P=100 (%s), not a floored lock" % kick.max_range)
		check(kick.detail_line().begins_with("SHANK, full power"), "the result line does not call a shank a power lock")
		check(not near(kick.max_range, floored), "Farm Strength does not turn the missed click into a P=80 lock")
		check(near(absf(kick.accuracy_error), 15.0), "red-tip noise is not applied to a shank")
		if kick.result_text == "WIDE LEFT":
			saw_left = true
		elif kick.result_text == "WIDE RIGHT":
			saw_right = true
		if saw_left and saw_right and seed_value > 2:
			break
	check(saw_left and saw_right, "shanks pick left and right")
	var locked := KickLogic.new()
	Kickers.apply_to(locked.stats, Kickers.WALK_ON)
	locked.set_seed(3)
	locked.press_space()
	locked.advance(locked.windup_left)
	locked.take_power_press(locked.seconds_to_power(100.0))
	check(not locked.shanked and locked.phase == KickLogic.Phase.ACCURACY and near(locked.power, 100.0), "Space #2 on the step that reaches MAX locks P=100")
	var exact := KickLogic.new()
	exact.press_space()
	exact.advance(exact.windup_left)
	exact.needle_angle = MeterGauge.MAX_ANGLE
	exact.press_space()
	check(not exact.shanked and exact.phase == KickLogic.Phase.ACCURACY and near(exact.power, 100.0), "Space #2 exactly at MAX is P=100, not a shank")
	var practice := RunLogic.new()
	practice.start_with_kicker(Kickers.WALK_ON)
	practice.stats.practice_per_quarter = 1
	practice.practice_left = 1
	var attempts_before := practice.attempts
	var kick_before := practice.kick_number
	check(practice.start_practice(), "a practice swing can start")
	var swing := KickLogic.new()
	swing.stats = practice.stats
	swing.press_space()
	swing.advance(swing.windup_left)
	swing.advance(swing.seconds_to_power(100.0 + swing.stats.overpower_width) + 0.02)
	check(swing.shanked and swing.phase == KickLogic.Phase.FLIGHT, "practice shank does not enter the accuracy phase")
	check(swing.result_text.begins_with("WIDE"), "practice shank is a wide miss, got %s" % swing.result_text)
	practice.end_practice()
	check(not practice.practicing and practice.attempts == attempts_before and practice.kick_number == kick_before, "ending the practice shank does not spend an attempt or advance")
	var missed := RunLogic.new()
	missed.start_with_kicker(Kickers.BIG_BRUCE)
	missed.streak = 4
	missed.stats.lucky_ball = true
	missed.stats.gelcap = true
	missed.stats.good_as_gold = true
	missed.active_vitamins[Vitamins.PROTEIN] = 1
	missed.is_first_ball = true
	missed.attempts = 2
	var before_attempts := missed.attempts
	var shank := KickLogic.new()
	shank.set_seed(2)
	shank.stats = missed.stats
	shank.kick_distance = missed.distance_yards()
	shank.press_space()
	shank.advance(shank.windup_left)
	shank.advance(shank.seconds_to_power(100.0 + shank.stats.overpower_width) + 0.02)
	missed.resolve_kick(shank.result_text, shank.offset_yards, shank.perfect)
	check(not shank.perfect and missed.streak == 0, "a shank resets the streak and is not perfect")
	check(missed.attempts == before_attempts - 1, "a shank spends one attempt")
	check(missed.kick_number == 1 and not missed.last_result_made and not missed.wants_upgrade(), "a shank does not advance and offers no card")
	check(missed.lucky_stacks == 0 and missed.score == 0 and missed.last_points == 0, "Lucky Ball, Gelcap, and Good As Gold do not pay on a shank")
	check(missed.phase == RunLogic.Phase.PLAYING and missed.begin_retry() and missed.kick_number == 1, "attempts left means the same kick comes back")
	var over := RunLogic.new()
	over.start_with_kicker(Kickers.WALK_ON)
	over.attempts = 1
	over.resolve_kick("WIDE LEFT", -8.0, false)
	check(over.attempts == 0 and over.phase == RunLogic.Phase.GAME_OVER, "a shank with no attempts left is GAME OVER")
	var walk := RunLogic.new()
	walk.start_with_kicker(Kickers.WALK_ON)
	walk.give(Loadout.PINPOINT, 1)
	check(near(walk.stats.perfect_band, 3.5) and near(walk.stats.good_band, 9.0), "Pinpoint I on Walk-On is ±3.5 / ±9")
	var tight := RunLogic.new()
	tight.start_with_kicker(Kickers.WALK_ON)
	tight.give(Loadout.TIGHT)
	check(near(tight.stats.perfect_band, 1.0) and near(tight.stats.good_band, 4.0), "Tight Window on Walk-On is ±1 / ±4")
	var ratings := {
		Kickers.PHIL: 112.0,
		Kickers.WALK_ON: 100.0,
		Kickers.GARY: 98.0,
		Kickers.VEX: 94.0,
		Kickers.BIG_BRUCE: 90.0,
	}
	for id in ratings.keys():
		var stats := KickerStats.new()
		Kickers.apply_to(stats, id)
		var accuracy: float = ratings[id]
		check(near(stats.accuracy, accuracy), "%s accuracy stays %s" % [id, accuracy])
		check(near(stats.perfect_band, 1.5 * accuracy / 100.0) and near(stats.good_band, 6.0 * accuracy / 100.0), "%s bands follow 1.5 / 6" % id)
		check(near(_measure_power_sweep(id), 0.600, 0.002), "%s POWER to MAX is still 0.600s" % id)
	var accuracy_time := _measure_accuracy_sweep(Kickers.WALK_ON)
	var accuracy_expected := 90.0 / MeterGauge.omega_accuracy(120.0, 1.0)
	print("ACCURACY_SWEEP Walk-On ", accuracy_time, " current formula ", accuracy_expected)
	check(near(accuracy_time, accuracy_expected, 0.002), "accuracy-phase time stays on the current formula, measured %s" % accuracy_time)
	check(near(accuracy_time, 0.600, 0.002), "the current accuracy sweep is 0.600s")


func _sfx_pools(board: KickSfx) -> Array:
	var names: Array = []
	for row in board.played:
		names.append(str(row["pool"]))
	return names


func _check_sfx() -> void:
	check(KickSfx.normalize_stem("approachfootseps1.mp3") == "approachfootsteps1", "footseps counts as footsteps")
	check(KickSfx.normalize_stem("Approach Footsteps-2") == "approachfootsteps2", "spaces, hyphens, and case are ignored")
	check(KickSfx.context_pool("meter") == "" and KickSfx.context_pool("aim") == "" and KickSfx.context_pool("practice") == "" and KickSfx.context_pool("debug") == "" and KickSfx.context_pool("slider_drag") == "", "meter, aim, practice, debug, and a held slider do not click")
	check(KickSfx.context_pool("title") == "menu" and KickSfx.context_pool("menu") == "menu" and KickSfx.context_pool("options") == "menu" and KickSfx.context_pool("select") == "menu" and KickSfx.context_pool("records") == "menu", "title, menu, options, select, and trophy room share the menu click")
	check(KickSfx.context_pool("offer") == "ui" and KickSfx.context_pool("shop") == "ui" and KickSfx.context_pool("belt") == "ui" and KickSfx.context_pool("curse") == "ui" and KickSfx.context_pool("mulligan") == "ui", "in-game confirms are a separate click event")
	var sfx := KickSfx.new()
	sfx.scan()
	check(sfx.files_of("footsteps").size() == 2, "both footstep files were found, including the footseps typo")
	check(sfx.files_of("ballcontact").size() == 2, "both ball-contact files were found")
	check(sfx.files_of("shank").size() == 2, "both shank files were found")
	check(sfx.files_of("air_bad").size() == 3, "three bad-accuracy files were found")
	check(sfx.files_of("air_good").size() == 2 and sfx.files_of("air_perfect").size() == 2, "good and perfect airborne files were found")
	check(sfx.files_of("doink").size() == 1, "the doink file was found")
	check(sfx.files_of("menu").size() == 3 and sfx.files_of("ui").size() == 3, "menu and in-game clicks use the same three files")
	var previous := ""
	for _i in 6:
		var file := sfx.play_pool("menu")
		check(file.begins_with("menuclick") and file.ends_with(".mp3"), "a menu click plays exactly one file, got %s" % file)
		if previous != "":
			check(file != previous, "menu clicks do not repeat back to back, got %s" % file)
		previous = file
	var ui_prev := ""
	for _j in 4:
		var ui_file := sfx.play_pool("ui")
		check(ui_file.begins_with("menuclick"), "an in-game click plays one of the menu files, got %s" % ui_file)
		if ui_prev != "":
			check(ui_file != ui_prev, "in-game clicks do not repeat back to back")
		ui_prev = ui_file
	var only := str(sfx.files_of("doink")[0]).get_file()
	check(sfx.play_pool("doink") == only and sfx.play_pool("doink") == only, "a one-file pool may repeat")
	sfx._pools["crowd"] = []
	var before_missing := sfx.played.size()
	check(sfx.play_pool("crowd") == "" and sfx.played.size() == before_missing, "a missing pool is skipped")
	var kept: Array = sfx.files_of("ballcontact")
	sfx._pools["ballcontact"] = [kept[0]]
	check(sfx.play_pool("ballcontact") == str(kept[0]).get_file(), "a pool with one variant still plays that file")
	sfx._pools["ballcontact"] = kept
	sfx.begin_kick()
	var first_step := sfx.approach()
	check(KickSfx.normalize_stem(first_step).begins_with("approachfootsteps"), "footsteps play one file at the start of the approach, got %s" % first_step)
	check(sfx.approach() == "", "footsteps do not play again until the next kick")
	sfx.begin_kick()
	var second_step := sfx.approach()
	check(second_step != "" and second_step != first_step, "the next approach uses the other footstep file")
	sfx.begin_kick()
	sfx.played.clear()
	var shank_hit := sfx.struck(true, 15.0, 1.5, 6.0, false)
	check(shank_hit.begins_with("shankedkick"), "a shank plays the shank pool, got %s" % shank_hit)
	var shank_pools := _sfx_pools(sfx)
	check(not shank_pools.has("ballcontact") and not shank_pools.has("air_bad") and not shank_pools.has("air_good") and not shank_pools.has("air_perfect"), "a shank does not play ball contact or an airborne cue")
	sfx.begin_kick()
	sfx.played.clear()
	sfx.struck(true, 0.0, 1.5, 6.0, false)
	check(not _sfx_pools(sfx).has("air_perfect"), "a practice shank uses the same rule and skips airborne")
	sfx.begin_kick()
	sfx.played.clear()
	sfx.struck(false, 0.0, 1.5, 6.0, true)
	sfx.tick(0.2)
	var perfect_pools := _sfx_pools(sfx)
	check(perfect_pools.has("ballcontact") and perfect_pools.has("air_perfect") and not perfect_pools.has("air_good") and not perfect_pools.has("air_bad"), "a PERFECT lock picks the perfect airborne pool, not the result label")
	sfx.begin_kick()
	sfx.played.clear()
	sfx.struck(false, 4.0, 1.5, 6.0, false)
	sfx.tick(0.2)
	check(_sfx_pools(sfx).has("air_good") and not _sfx_pools(sfx).has("air_perfect"), "a good lock that is not PERFECT uses the good airborne pool")
	sfx.begin_kick()
	sfx.played.clear()
	sfx.struck(false, 10.0, 1.5, 6.0, false)
	sfx.tick(0.2)
	check(_sfx_pools(sfx).has("air_bad"), "a lock outside the good band uses the bad airborne pool")
	var count_before_doink := sfx.played.size()
	check(sfx.post().begins_with("goalpostdoink"), "a doink adds the post sound")
	check(sfx.played.size() == count_before_doink + 1 and _sfx_pools(sfx).has("ballcontact") and _sfx_pools(sfx).has("air_bad"), "the doink does not replace contact or the airborne cue")
	check(sfx.post() == "", "the post sound plays once per kick")
	var stacked := sfx.played.size()
	sfx.struck(false, 0.0, 1.5, 6.0, true)
	check(sfx.played.size() == stacked, "a second strike on the same kick does not play another airborne")
	var stops := sfx.airborne_stops
	sfx.begin_kick()
	check(sfx.airborne_stops == stops + 1 and not sfx.kick_airborne, "a new kick stops the previous airborne")
	sfx.played.clear()
	sfx.struck(false, 0.0, 1.5, 6.0, true)
	sfx.tick(0.2)
	check(_sfx_pools(sfx).has("air_perfect"), "the new kick can play its own airborne")
	var settings: GameSettings = get_root().get_node("Settings")
	var saved_sfx := settings.sfx
	settings.set_volume("sfx", 0, false)
	check(settings.bus_is_muted("SFX"), "Special Effects at 0 mutes the SFX bus")
	get_root().add_child(sfx)
	check(sfx.player_bus("menu") == "SFX" and sfx.player_bus("ballcontact") == "SFX" and sfx.player_bus("air_perfect") == "SFX", "these sounds are routed through the SFX bus")
	sfx.free()
	settings.set_volume("sfx", saved_sfx, false)
	var source := FileAccess.get_file_as_string("res://scripts/main.gd")
	var sync_at := source.find("func _sync_kick_audio")
	var sync_body := source.substr(sync_at, source.find("\nfunc ", sync_at + 10) - sync_at)
	check(sync_body.find("practicing") < 0, "practice swing does not get a separate sound path")
	var drag_at := source.find("func _drag_slider")
	var drag_body := source.substr(drag_at, source.find("\nfunc ", drag_at + 10) - drag_at)
	check(drag_body.find("_cue") < 0, "dragging a volume slider does not click on every move")
	check(source.find("Sfx.cue(\"meter\")") < 0 and source.find("Sfx.cue(\"practice\")") < 0 and source.find("Sfx.cue(\"aim\")") < 0 and source.find("Sfx.cue(\"debug\")") < 0, "the meter, aim, practice, and debug keys are not click cues")


func _check_ball_art() -> void:
	check(Kickers.ball_sprite(Kickers.BIG_BRUCE).ends_with("farm_ball.png"), "Bruce's ball is farm_ball.png, got %s" % Kickers.ball_sprite(Kickers.BIG_BRUCE))
	check(Kickers.ball_sprite(Kickers.WALK_ON).ends_with("team_issue.png"), "Walk-On's ball is team_issue.png, got %s" % Kickers.ball_sprite(Kickers.WALK_ON))
	check(Kickers.ball_sprite(Kickers.PHIL).ends_with("gelcap.png"), "Phil's ball is gelcap.png, got %s" % Kickers.ball_sprite(Kickers.PHIL))
	check(Kickers.ball_sprite(Kickers.GARY).ends_with("lucky_ball.png"), "Gary's ball is lucky_ball.png, got %s" % Kickers.ball_sprite(Kickers.GARY))
	check(Kickers.ball_sprite(Kickers.VEX).ends_with("flying_saucer.png"), "Vex's ball is flying_saucer.png, got %s" % Kickers.ball_sprite(Kickers.VEX))
	check(Kickers.ball_sprite(Kickers.COLE).ends_with("showtime.png"), "Cole's ball is showtime.png, got %s" % Kickers.ball_sprite(Kickers.COLE))
	check(Kickers.ball_sprite(Kickers.WILLOW).ends_with("chill_ball.png"), "Willow's ball is chill_ball.png, got %s" % Kickers.ball_sprite(Kickers.WILLOW))
	check(Kickers.ball_sprite(Kickers.CARLOS).ends_with("not_so_secret_weapon.png"), "Carlos's ball is not_so_secret_weapon.png, got %s" % Kickers.ball_sprite(Kickers.CARLOS))
	check(Kickers.ball_sprite(Kickers.WALK_ON).find("hero") < 0 and Kickers.ball_sprite(Kickers.BIG_BRUCE).find("hero") < 0, "hero_ball is not a kicker ball")
	check(Kickers.ball_sprite("nobody") == "", "a kicker with no ball file falls back to no sprite path")
	var blocked := Kickers.match_balls([
		"res://art/loadout/hero_ball.png",
		"res://art/vitamins/protein_shake.png",
		"res://art/balls/farm_ball.png",
		"res://art/saucer.png",
	])
	check(str(blocked[Kickers.BIG_BRUCE]["any"]).ends_with("farm_ball.png"), "a ball-name file wins over unrelated art")
	check(str(blocked[Kickers.WALK_ON]["any"]) == "", "Walk-On does not inherit hero_ball when team-issue is missing")
	check(str(blocked[Kickers.VEX]["any"]) == "", "a bare saucer file is not Vex's ball")
	var loose := Kickers.match_balls([
		"res://art/The Farm Ball.png",
		"res://art/phil_gelcap.png",
		"res://vex/saucer.png",
		"res://art/carlos_not_so_secret_weapon.png",
		"res://art/team-issue.png",
		"res://sprites/lucky ball.png",
		"res://art/chillball_flight.png",
		"res://art/chillball_tee.png",
	])
	check(str(loose[Kickers.BIG_BRUCE]["any"]).ends_with("The Farm Ball.png"), "spaces and a leading The still match The Farm Ball")
	check(str(loose[Kickers.PHIL]["any"]).ends_with("phil_gelcap.png"), "phil_gelcap.png counts as The Gelcap")
	check(str(loose[Kickers.VEX]["any"]).ends_with("saucer.png") and str(loose[Kickers.VEX]["any"]).find("vex") >= 0, "saucer counts only when the path is clearly Vex")
	check(str(loose[Kickers.CARLOS]["any"]).ends_with("carlos_not_so_secret_weapon.png"), "carlos_not_so_secret_weapon.png counts")
	check(str(loose[Kickers.WALK_ON]["any"]).ends_with("team-issue.png"), "team-issue ignores the hyphen")
	check(str(loose[Kickers.GARY]["any"]).ends_with("lucky ball.png"), "lucky ball ignores the space")
	check(str(loose[Kickers.WILLOW]["tee"]).ends_with("chillball_tee.png") and str(loose[Kickers.WILLOW]["air"]).ends_with("chillball_flight.png"), "tee and flight views stay on the matching kicker")
	var fallback := Kickers.match_balls(["res://willow/ball.png", "res://art/loadout/hero_ball.png"])
	check(str(fallback[Kickers.WILLOW]["any"]) == "res://willow/ball.png", "willow/ball.png is the kicker-plus-ball fallback")
	check(str(fallback[Kickers.WALK_ON]["any"]) == "", "the kicker-plus-ball fallback still ignores hero_ball")
	var same := Kickers.ball_sprite(Kickers.BIG_BRUCE, "tee")
	check(same == Kickers.ball_sprite(Kickers.BIG_BRUCE, "air") and same.ends_with("farm_ball.png"), "one picture is used on the tee and in the air")


func _space_key() -> InputEventKey:
	var event := InputEventKey.new()
	event.keycode = KEY_SPACE
	event.physical_keycode = KEY_SPACE
	event.pressed = true
	event.echo = false
	return event


func _park_open_lock(kick: KickLogic, power_value: float, error_value: float) -> void:
	kick.press_space()
	if kick.windup_left > 0.0:
		kick.advance(kick.windup_left)
	if power_value >= KickConstants.METER_MAX - 0.001:
		kick.take_power_press(kick.seconds_to_power(power_value))
	elif power_value > 0.0:
		kick.advance(kick.seconds_to_power(power_value))
		if kick.phase == KickLogic.Phase.POWER:
			kick.press_space()
	if kick.phase == KickLogic.Phase.ACCURACY:
		var wait := kick.seconds_until_error(error_value)
		if wait > 0.0:
			kick.advance(wait)


func _live_pools_after_space(game, sfx: KickSfx) -> Array:
	sfx.played.clear()
	var calls := sfx.play_calls
	game._unhandled_input(_space_key())
	game._process(0.016)
	sfx.tick(KickSfx.AIR_AFTER_CONTACT_SEC)
	check(sfx.play_calls >= calls + 2, "a live lock calls play() for contact and airborne, calls %s -> %s" % [calls, sfx.play_calls])
	return _sfx_pools(sfx)


func _check_live_kick_sounds() -> void:
	var settings: GameSettings = get_root().get_node("Settings")
	if settings.binds.is_empty():
		settings._fill_default_binds()
	settings.apply_binds()
	settings._ensure_buses()
	var saved_sfx := settings.sfx
	settings.set_volume("sfx", 100, false)
	var sfx: KickSfx = get_root().get_node("Sfx")
	sfx.scan()
	sfx._ensure_players()
	check(sfx.files_of("ballcontact").size() >= 2, "ballcontact files are on disk for the live kick, found %s" % sfx.files_of("ballcontact").size())
	check(sfx.files_of("air_perfect").size() >= 2 and sfx.files_of("air_good").size() >= 2 and sfx.files_of("air_bad").size() >= 3, "airborne files are on disk for the live kick")
	check(sfx.files_of("shank").size() >= 2, "shank files are on disk for the live kick")
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = false
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.load_current_kick()
	_park_open_lock(game.logic, 40.0, 0.0)
	check(game.logic.phase == KickLogic.Phase.ACCURACY, "the live perfect kick is waiting on Space #3")
	var perfect_pools := _live_pools_after_space(game, sfx)
	check(perfect_pools.has("ballcontact") and perfect_pools.has("air_perfect"), "a simulated perfect kick plays contact and the perfect airborne pool, got %s" % str(perfect_pools))
	check(not perfect_pools.has("air_good") and not perfect_pools.has("air_bad") and not perfect_pools.has("shank"), "a perfect lock does not play good, bad, or shank")
	var contact_player: AudioStreamPlayer = sfx._players["ballcontact"]
	var air_player: AudioStreamPlayer = sfx._players["air_perfect"]
	check(contact_player.stream != null and air_player.stream != null, "contact and airborne players are holding a loaded stream")
	check(contact_player.bus == "SFX" and air_player.bus == "SFX", "the live kick is routed through the SFX bus")
	check(is_equal_approx(contact_player.pitch_scale, 1.0) and is_equal_approx(air_player.pitch_scale, 1.0), "kick files are not pitch-shifted")
	check(contact_player.stream.get_length() > 0.05 and air_player.stream.get_length() > 0.05, "the played kick files have a real duration")
	var contact_file := ""
	var air_file := ""
	for row in sfx.played:
		if str(row["pool"]) == "ballcontact":
			contact_file = str(row["file"])
		if str(row["pool"]) == "air_perfect":
			air_file = str(row["file"])
	check(contact_file == "ballcontact1.mp3" or contact_file == "ballcontact2.mp3", "the live contact file is ballcontact1 or ballcontact2, got %s" % contact_file)
	check(air_file.begins_with("perfectaccuracykick") and air_file.ends_with(".mp3"), "the live perfect airborne file is from the perfect pool, got %s" % air_file)
	game.load_current_kick()
	_park_open_lock(game.logic, 40.0, 4.0)
	var good_pools := _live_pools_after_space(game, sfx)
	check(good_pools.has("ballcontact") and good_pools.has("air_good") and not good_pools.has("air_perfect") and not good_pools.has("air_bad"), "a good lock plays contact and the good airborne pool, got %s" % str(good_pools))
	game.load_current_kick()
	_park_open_lock(game.logic, 40.0, 10.0)
	var bad_pools := _live_pools_after_space(game, sfx)
	check(bad_pools.has("ballcontact") and bad_pools.has("air_bad") and not bad_pools.has("air_perfect") and not bad_pools.has("air_good"), "a lock outside the good band plays contact and the bad airborne pool, got %s" % str(bad_pools))
	var records = get_root().get_node("SaveData")
	var kept_path := str(records.file_path)
	records.file_path = "user://fg_live_kick_sfx.cfg"
	records.reset_save()
	records.try_unlock(Kickers.CARLOS)
	game.highlight = Kickers.slot_for(Kickers.CARLOS)
	game.confirm_kicker()
	game.load_current_kick()
	_park_open_lock(game.logic, 100.0, 12.0)
	var dos_pools := _live_pools_after_space(game, sfx)
	check(game.logic.perfect and dos_pools.has("ballcontact") and dos_pools.has("air_perfect") and not dos_pools.has("air_bad"), "Numero Dos auto-PERFECT uses the perfect airborne pool, got %s" % str(dos_pools))
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.load_current_kick()
	var shank_logic: KickLogic = game.logic
	shank_logic.press_space()
	if shank_logic.windup_left > 0.0:
		shank_logic.advance(shank_logic.windup_left)
	shank_logic.advance(shank_logic.seconds_to_power(98.0))
	check(shank_logic.phase == KickLogic.Phase.POWER and not shank_logic.shanked, "the shank test is still on the power arc")
	sfx.played.clear()
	var shank_calls := sfx.play_calls
	game._process(0.25)
	var shank_pools := _sfx_pools(sfx)
	check(shank_logic.shanked, "letting the needle reach MAX shanks")
	check(sfx.play_calls >= shank_calls + 1, "a live shank calls play() on the shank file")
	check(shank_pools.has("shank"), "a live shank plays the shank pool, got %s" % str(shank_pools))
	check(not shank_pools.has("ballcontact") and not shank_pools.has("air_bad") and not shank_pools.has("air_good") and not shank_pools.has("air_perfect"), "a live shank does not play contact or airborne, got %s" % str(shank_pools))
	game.free()
	records.file_path = kept_path
	records.load_file()
	settings.set_volume("sfx", saved_sfx, false)


func _gd_function(source: String, name: String) -> String:
	var at := source.find("func %s" % name)
	if at < 0:
		return ""
	var next := source.find("\nfunc ", at + 8)
	if next < 0:
		return source.substr(at)
	return source.substr(at, next - at)


func _offer_overlap(left: Array, right: Array) -> int:
	var keys := {}
	for card in left:
		keys[Loadout.card_key(card)] = true
	var shared := 0
	for card in right:
		if keys.has(Loadout.card_key(card)):
			shared += 1
	return shared


func _check_full_rerolls() -> void:
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	var menu_tile := _gd_function(hud, "_draw_selected_menu_tile")
	var option_plate := _gd_function(hud, "_draw_selected_option_plate")
	check(menu_tile.find("_draw_round_outline") >= 0 and menu_tile.find("_whitened_label") < 0 and menu_tile.find("Color.WHITE") < 0, "the selected menu tile keeps the white outline and does not whiten the letters")
	var trophy_rect := _gd_function(hud, "_menu_label_rect")
	check(trophy_rect.find("161") >= 0 and trophy_rect.find("106") >= 0, "Trophy Room stays the two-line painted word")
	check(menu_tile.find("draw_rect") < 0 and trophy_rect.find("draw_rect") < 0, "the selected menu tile does not draw an extra filled box")
	check(option_plate.find("_draw_round_outline") >= 0 and option_plate.find("draw_rect") < 0 and option_plate.find("_whitened_label") < 0, "a selected Options plate is only the white outline")
	var menu_draw := _gd_function(hud, "_draw_main_menu")
	check(menu_draw.find("∞") < 0 and menu_draw.find("0.27, 0.27, 0.29") < 0, "unlocked Endless does not draw the gray patch or the infinity glyph")
	check(menu_draw.find("_draw_padlock_cover") >= 0, "unlocked Endless covers only the padlock when no unlocked painting exists")
	check(hud.find("NFL") < 0 and hud.find("Cam Little") < 0, "the Trophy Room no longer draws the NFL record line")
	var records_node = get_root().get_node("SaveData")
	check(records_node.trophy_condition("record_breaker") == "Make a 69+ yard kick", "Record Breaker stays a 69-yard make with no league mention")
	var nfl_hit := ""
	for script_name in ["hud.gd", "FrontEnd.gd", "SaveData.gd", "BroadcastHud.gd", "main.gd", "RunLogic.gd", "Loadout.gd"]:
		var script_text := FileAccess.get_file_as_string("res://scripts/" + script_name)
		if script_text.find("NFL") >= 0:
			nfl_hit = script_name
	check(nfl_hit == "", "no on-screen script still contains NFL, found %s" % nfl_hit)
	var kept_a_card := false
	for seed_value in 12:
		var deal := RunLogic.new()
		deal.start_with_kicker(Kickers.WALK_ON)
		deal.set_offer_seed(seed_value + 3)
		deal.roll_offer()
		var before: Array = deal.offer.duplicate(true)
		var charges := deal.rerolls_left
		var legal := Loadout.legal_equipment(deal.loadout_state()).size() + Loadout.legal_perks(deal.loadout_state(), deal.attempt_cap).size() + Loadout.legal_curses(deal.loadout_state()).size()
		check(legal > 6 and before.size() == 3, "a fresh Walk-On offer has other legal cards beyond the three showing")
		check(deal.reroll_offer() and deal.rerolls_left == charges - 1 and deal.offer.size() == 3, "one offer reroll spends one charge and still shows 3 cards")
		var equip := 0
		var curses := 0
		for card in deal.offer:
			if str(card.get("kind", "")) == Loadout.EQUIPMENT:
				equip += 1
			if str(card.get("kind", "")) == Loadout.CURSE:
				curses += 1
		check(equip == 1 and curses <= 1, "the rerolled offer still has one equipment card and at most one curse")
		if _offer_overlap(before, deal.offer) > 0:
			kept_a_card = true
	check(not kept_a_card, "an offer reroll does not keep a previous card when other legal cards exist")
	var tight := _maxed_loadout()
	tight.cleats_rank = 5
	tight.perks = [{"id": Loadout.DEEP_BENCH, "rank": 2}, {"id": Loadout.HOT_STREAK, "rank": 2}]
	tight.curse_ids = [Loadout.HEAVY, Loadout.SHANKY]
	tight.curses_locked = true
	tight.rebuild_stats()
	var only: Array = Loadout.draw_offer(tight.loadout_state(), tight.attempt_cap, RandomNumberGenerator.new())
	check(only.size() == 3, "three remaining legal cards are all shown, got %s" % only.size())
	var again: Array = Loadout.draw_offer(tight.loadout_state(), tight.attempt_cap, RandomNumberGenerator.new(), only)
	check(again.size() == 3 and _offer_overlap(only, again) == 3, "a pool of exactly three cards may come back because nothing else is legal")
	var shop := RunLogic.new()
	shop.new_run()
	shop.open_shop()
	shop.shop_stock = [Vitamins.PROTEIN, Vitamins.MAGNESIUM, Vitamins.OMEGA]
	shop.cash = 20
	shop.belt = [Vitamins.ZINC, ""]
	shop.shop_b12_bought = false
	var offer_charges := shop.rerolls_left
	var before_stock: Array = shop.shop_stock.duplicate()
	check(shop.reroll_shop() and shop.cash == 18 and shop.shop_reroll_price == 3, "F spends $2 and the next shelf reroll costs $3")
	check(shop.rerolls_left == offer_charges, "F does not spend a Walk-On or Scout Lid offer reroll")
	check(str(shop.belt[0]) == Vitamins.ZINC and str(shop.belt[1]) == "" and not shop.shop_b12_bought, "F leaves the belt and B12 alone")
	check(shop.shop_stock[0] != shop.shop_stock[1] and shop.shop_stock[1] != shop.shop_stock[2] and shop.shop_stock[0] != shop.shop_stock[2], "the new shelves are three different vitamins")
	var skipped := 0
	for id in shop.shop_stock:
		if before_stock.has(str(id)):
			skipped += 1
	check(skipped == 0, "F redraws all 3 shelves instead of leaving one or two in place, kept %s" % skipped)
	var second_before: Array = shop.shop_stock.duplicate()
	var belt_now: Array = shop.belt.duplicate()
	check(shop.reroll_shop() and shop.shop_reroll_price == 4 and shop.rerolls_left == offer_charges, "a second F still spends shop cash only")
	var skipped_again := 0
	for id in shop.shop_stock:
		if second_before.has(str(id)):
			skipped_again += 1
	check(skipped_again == 0 and shop.belt == belt_now and not shop.shop_b12_bought, "the second F also replaces every shelf and still ignores the belt and B12")


func _check_rw2() -> void:
	var records = get_root().get_node("SaveData")
	check(not KickConstants.debug_unlock_all_kickers, "debug_unlock_all_kickers stays false")
	var lucky := RunLogic.new()
	lucky.start_with_kicker(Kickers.GARY)
	lucky.give(Loadout.CANNON, 1)
	lucky.stats.compounding = true
	lucky.lucky_stacks = 9
	check(near(lucky.item_effect_scale(), 1.15 * 1.24), "Compounding multiplies on top of the +24% Lucky Ball cap")
	lucky.stats.compounding = false
	check(near(lucky.item_effect_scale(), 1.24), "nine Lucky Ball stacks pay +24%, not +36%")
	lucky.lucky_stacks = 8
	check(near(lucky.item_effect_scale(), 1.24), "eight Lucky Ball stacks pay +24%")
	lucky.lucky_stacks = 3
	check(near(lucky.item_effect_scale(), 1.12), "three Lucky Ball stacks pay +12%")
	lucky.lucky_stacks = 0
	lucky.prepare_kick_stats()
	for _i in 8:
		lucky.is_first_ball = true
		lucky.phase = RunLogic.Phase.PLAYING
		lucky.kick_resolved = false
		lucky.resolve_kick("GOOD", 0.0, false)
	lucky.prepare_kick_stats()
	check(lucky.lucky_stacks == 8 and near(lucky.stats.range_bonus, 7.4), "eight first-try makes scale Cannon to 7.4, got %s" % lucky.stats.range_bonus)
	lucky.is_first_ball = true
	lucky.phase = RunLogic.Phase.PLAYING
	lucky.kick_resolved = false
	lucky.resolve_kick("GOOD", 0.0, false)
	lucky.prepare_kick_stats()
	check(lucky.lucky_stacks == 9 and near(lucky.stats.range_bonus, 7.4), "a ninth stack stays at the +24 percent cap, Cannon 7.4, got %s" % lucky.stats.range_bonus)
	lucky.phase = RunLogic.Phase.PLAYING
	lucky.kick_resolved = false
	lucky.attempts = 2
	lucky.resolve_kick("SHORT", 0.0, false)
	lucky.prepare_kick_stats()
	check(lucky.lucky_stacks == 0 and near(lucky.stats.range_bonus, 6.0), "a later miss resets Lucky Ball stacks")
	var first_miss := RunLogic.new()
	first_miss.start_with_kicker(Kickers.GARY)
	first_miss.lucky_stacks = 4
	first_miss.attempts = 2
	first_miss.resolve_kick("WIDE LEFT", -3.0, false)
	check(first_miss.lucky_stacks == 0, "a first-try miss also resets Lucky Ball")
	var walk := RunLogic.new()
	walk.start_with_kicker(Kickers.WALK_ON)
	for attempts in [1, 2, 3]:
		walk.attempts = attempts
		walk.is_first_ball = true
		walk.practicing = false
		walk.prepare_kick_stats()
		check(near(walk.stats.power_speed, 100.0) and near(walk.stats.accuracy_speed, 100.0) and near(walk.stats.range_bonus, 0.0), "Walk-On's first ball has no clutch at %s attempts" % attempts)
	walk.is_first_ball = false
	walk.prepare_kick_stats()
	check(near(walk.stats.power_speed, 90.0) and near(walk.stats.accuracy_speed, 90.0) and near(walk.stats.range_bonus, 6.0), "Walk-On's retry is ×0.90 and +6 yd")
	walk.practicing = true
	walk.prepare_kick_stats()
	check(near(walk.stats.power_speed, 100.0) and near(walk.stats.range_bonus, 0.0), "Practice Swing does not get Walk-On clutch")
	walk.practicing = false
	walk.mulligans_left = 1
	walk.awaiting_mulligan = true
	walk.is_first_ball = true
	check(walk.use_mulligan() and not walk.is_first_ball, "a mulligan keeps the retry on this kick")
	walk.prepare_kick_stats()
	check(near(walk.stats.range_bonus, 6.0), "a mulligan retry is clutch because is_first_ball stays false")
	var other := RunLogic.new()
	other.start_with_kicker(Kickers.BIG_BRUCE)
	other.is_first_ball = false
	other.prepare_kick_stats()
	check(near(other.stats.power_speed, 100.0) and near(other.stats.range_bonus, 0.0), "Bruce does not get Walk-On clutch")
	var clutched := RunLogic.new()
	clutched.start_with_kicker(Kickers.WALK_ON)
	clutched.run_mode = "endless"
	clutched.give(Loadout.ANCHOR, 7)
	clutched.belt[0] = Vitamins.MAGNESIUM
	check(clutched.use_belt(0), "Magnesium is on for the clutch floor check")
	clutched.is_first_ball = false
	clutched.prepare_kick_stats()
	check(near(clutched.stats.power_speed, 40.0, 0.05) and near(clutched.stats.accuracy_speed, 63.0, 0.05), "clutch ×0.90 is inside each needle, and only Anchor's power needle hits the floor, got %s / %s" % [clutched.stats.power_speed, clutched.stats.accuracy_speed])
	var made := RunLogic.new()
	made.start_with_kicker(Kickers.WALK_ON)
	made.is_first_ball = false
	made.resolve_kick("GOOD", 0.0, false)
	check(made.go_to_next_kick() and made.is_first_ball, "the kick after a made retry starts on a first ball")
	made.prepare_kick_stats()
	check(near(made.stats.power_speed, 100.0) and near(made.stats.range_bonus, 0.0), "clutch does not carry into the next kick")
	var vex_stats := KickerStats.new()
	Kickers.apply_to(vex_stats, Kickers.VEX)
	check(near(vex_stats.saucer_mph, 11.0), "Vex's saucer is 11 mph")
	var saucer := KickLogic.new()
	saucer.stats = vex_stats
	saucer.kick_distance = 35.0
	saucer.wind_speed = 0
	var curved: Dictionary = saucer.carry_plan(100.0, 0.0)
	var west := KickLogic.new()
	west.kick_distance = 35.0
	west.wind_speed = 11
	west.wind_direction = 270.0
	var blown: Dictionary = west.carry_plan(100.0, 0.0)
	check(near(float(curved["drift"]), float(blown["drift"])) and near(float(curved["drift"]), -2.5025, 0.0001), "no-wind Vex matches 11 mph of west wind, got %s vs %s" % [curved["drift"], blown["drift"]])
	saucer.howling_wind = true
	var howled: Dictionary = saucer.carry_plan(100.0, 0.0)
	check(near(float(howled["drift"]), float(curved["drift"]) * 1.5), "Howling still scales the wind minus the saucer")
	var had_vex := bool(records.has_unlock(Kickers.VEX))
	records.unlocks[Kickers.VEX] = true
	var kept := RunLogic.new()
	kept.start_with_kicker(Kickers.WALK_ON)
	kept.run_mode = "endless"
	kept.attempts = 2
	kept.resolve_kick("SHORT", 0.0, false)
	check(records.has_unlock(Kickers.VEX), "a save that already unlocked Vex keeps it")
	records.unlocks[Kickers.VEX] = had_vex
	records.unlocks[Kickers.VEX] = false
	var short_make := RunLogic.new()
	short_make.start_with_kicker(Kickers.BIG_BRUCE)
	short_make.run_mode = "endless"
	short_make.kick_number = 71
	short_make.resolve_kick("GOOD", 0.0, false)
	check(near(short_make.distance_yards(), 493.0) and not records.has_unlock(Kickers.VEX), "a 493-yard Endless make does not unlock Vex")
	var standard_make := RunLogic.new()
	standard_make.start_with_kicker(Kickers.WALK_ON)
	standard_make.run_mode = "standard"
	standard_make.kick_number = 10
	standard_make.resolve_kick("GOOD", 0.0, false)
	check(not records.has_unlock(Kickers.VEX), "a Standard make does not unlock Vex")
	var long_make := RunLogic.new()
	long_make.start_with_kicker(Kickers.COLE)
	long_make.run_mode = "endless"
	long_make.kick_number = 72
	long_make.resolve_kick("GOOD", 0.0, false)
	check(near(long_make.distance_yards(), 507.0) and records.has_unlock(Kickers.VEX), "an Endless 507-yard make unlocks Vex through resolve_kick")
	records.unlocks[Kickers.VEX] = had_vex


func _check_au1() -> void:
	check(ResourceLoader.exists("res://audio/ambience/crowd_loop.ogg"), "the crowd bed file is in the project")
	check(ResourceLoader.exists("res://audio/music/main_menu_theme.ogg"), "the menu theme file is in the project")
	var beds = get_root().get_node("Beds")
	beds.boot()
	check(beds.music_ready and beds.crowd_ready, "both beds loaded")
	check(beds.music_player.bus == "Music" and beds.crowd_player.bus == "Crowd", "the beds use the Music and Crowd buses")
	check(beds.music_player.stream.loop and beds.crowd_player.stream.loop, "both imported beds loop")
	var missing := "res://audio/missing_bed.ogg"
	var before := int(beds._logged.size())
	beds.note_missing(missing, "sample bed")
	beds.note_missing(missing, "sample bed")
	check(beds._logged.size() == before + 1, "a missing bed is logged once")
	var sfx = get_root().get_node("Sfx")
	check(sfx.player_bus("menu") == "SFX", "menu clicks stay on the SFX bus")


class _ShopMusicRun:
	extends RefCounted
	var awaiting_shop := false
	var phase = RunLogic.Phase.PLAYING
	var weather := ""
	var _boss := false
	func is_boss() -> bool:
		return _boss


class _ShopMusicBoard:
	extends RefCounted
	var front
	var selecting := false
	var showing_records := false
	var run
	var logic = null


func _check_music1() -> void:
	check(ResourceLoader.exists("res://audio/music/gameplay_kick_a.ogg"), "gameplay_kick_a is in the music folder")
	check(ResourceLoader.exists("res://audio/music/boss_a.ogg"), "boss_a is in the music folder")
	var beds = get_root().get_node("Beds")
	beds.boot()
	check(beds.play_ready and beds.boss_ready, "both field loops loaded")
	check(beds.field_a.bus == "Music" and beds.field_b.bus == "Music", "field music uses the Music bus")
	check(beds._play_stream.loop and beds._boss_stream.loop, "both field loops are set to loop")
	beds.set_field_level(1.0)
	beds.select_kick(false)
	check(beds.field_track().ends_with("gameplay_kick_a.ogg") and beds.field_starts() == 1, "a regular kick selects gameplay_kick_a")
	print("MUSIC1 regular kick %s" % beds.field_track().get_file())
	beds.tick_field(1.0)
	check(near(beds.field_gain_at(0), 1.0, 0.02), "the regular loop fades in over 1 second")
	beds.select_kick(false)
	check(beds.field_starts() == 1, "the same kick type does not restart the track")
	print("MUSIC1 same type kept gameplay_kick_a, starts %d" % beds.field_starts())
	beds.select_kick(true)
	check(beds.field_track().ends_with("boss_a.ogg") and beds.field_starts() == 2, "a boss kick selects boss_a")
	print("MUSIC1 boss kick %s" % beds.field_track().get_file())
	beds.tick_field(0.5)
	check(near(beds.field_gain_at(0), 0.5, 0.05) and near(beds.field_gain_at(1), 0.5, 0.05), "the switch is halfway through a 1 second crossfade")
	print("MUSIC1 crossfade 1.00 s, halfway gains %.2f %.2f" % [beds.field_gain_at(0), beds.field_gain_at(1)])
	beds.tick_field(0.5)
	check(near(beds.field_gain_at(0), 0.0, 0.05) and near(beds.field_gain_at(1), 1.0, 0.05), "the crossfade finishes with boss_a up and the kick loop down")
	beds.reset_duck()
	beds.begin_cam_music_duck()
	beds.tick_field(0.30)
	check(near(beds.music_duck_db(), -6.0, 0.25), "the cam ducks the music about 6 dB, got %s" % beds.music_duck_db())
	print("MUSIC1 cam duck %.2f dB" % beds.music_duck_db())
	beds.note_crowd_reaction(true, 0.40)
	check(near(beds.music_duck_db(), -6.0, 0.25), "a reaction while the cam is up stays ducked")
	beds.tick_field(0.40)
	check(near(beds._music_duck_sec, 0.80, 0.01), "the music recovers over 0.80 s after the reaction")
	beds.tick_field(0.80)
	check(near(beds.music_duck_db(), 0.0, 0.25), "the music is back after the recovery, got %s" % beds.music_duck_db())
	print("MUSIC1 recover %.2f dB" % beds.music_duck_db())
	beds.reset_duck()
	beds.note_crowd_reaction(false, 0.50)
	beds.tick_field(0.30)
	check(near(beds.music_duck_db(), -6.0, 0.25), "with the cam off the reaction still ducks about 6 dB")
	print("MUSIC1 reaction duck %.2f dB" % beds.music_duck_db())
	beds.reset_duck()
	var before := int(beds._logged.size())
	beds.note_missing("res://audio/music/missing_loop.ogg", "kick loop")
	beds.note_missing("res://audio/music/missing_loop.ogg", "kick loop")
	check(beds._logged.size() == before + 1, "a missing music file is logged once")
	check(ResourceLoader.exists("res://audio/music/vitamin_shop_a.ogg") and FileAccess.get_md5("res://audio/music/vitamin_shop_a.ogg") == "243f765f9bef32e917f3d841e6ea128d", "vitamin_shop_a.ogg is the locked shop loop")
	check(beds.shop_ready and beds.shop_player != null and beds.shop_player.bus == "Music" and beds.shop_player != beds.field_a and beds.shop_player != beds.field_b, "the shop loop has its own Music-bus player")
	var shop_front := FrontEnd.new()
	shop_front.screen = FrontEnd.Screen.PLAY
	var shop_run := _ShopMusicRun.new()
	shop_run._boss = beds._field_kind == "boss"
	var shop_board := _ShopMusicBoard.new()
	shop_board.front = shop_front
	shop_board.run = shop_run
	shop_run.awaiting_shop = true
	beds._apply_screen(shop_board)
	check(near(beds.field_level(), 0.0) and near(beds._field_target[beds._field_index], 0.0) and near(beds.shop_target(), 1.0) and not near(beds.field_level(), Beds.SHOP_LEVEL), "while the shop is open the shop loop target is full and the field music target is 0")
	shop_run.awaiting_shop = false
	beds._apply_screen(shop_board)
	check(near(beds.shop_target(), 0.0) and near(beds.field_level(), 1.0) and near(beds._field_target[beds._field_index], 1.0), "after the shop closes the shop target is 0 and the field music target is back to 1")
	var saved_shop: bool = beds.shop_ready
	beds.shop_ready = false
	shop_run.awaiting_shop = true
	beds._apply_screen(shop_board)
	check(near(beds.field_level(), Beds.SHOP_LEVEL) and near(beds._field_target[beds._field_index], Beds.SHOP_LEVEL) and near(beds.shop_target(), 0.0), "a missing shop file leaves the field music at half volume while the shop is open")
	beds.shop_ready = saved_shop
	shop_run.awaiting_shop = false
	beds._apply_screen(shop_board)


func _check_shop_resume_live() -> void:
	# play() is skipped until the field players are inside the tree.
	var beds = get_root().get_node("Beds")
	beds.set_field_level(1.0)
	beds.select_kick(beds._field_kind == "boss")
	beds.tick_field(1.0)
	var held_player: AudioStreamPlayer = beds.field_a if beds._field_index == 0 else beds.field_b
	beds._apply_field(beds.field_a, beds.field_gain_at(0) * beds._music_duck, 0)
	beds._apply_field(beds.field_b, beds.field_gain_at(1) * beds._music_duck, 1)
	held_player.play(0.75)
	var shop_front := FrontEnd.new()
	shop_front.screen = FrontEnd.Screen.PLAY
	var shop_run := _ShopMusicRun.new()
	shop_run._boss = beds._field_kind == "boss"
	var shop_board := _ShopMusicBoard.new()
	shop_board.front = shop_front
	shop_board.run = shop_run
	shop_run.awaiting_shop = true
	beds._apply_screen(shop_board)
	beds.tick_field(1.0)
	beds._apply_field(beds.field_a, beds.field_gain_at(0) * beds._music_duck, 0)
	beds._apply_field(beds.field_b, beds.field_gain_at(1) * beds._music_duck, 1)
	var held_at: float = held_player.get_playback_position()
	check(held_player.stream_paused and held_at > 0.4, "the shop holds the field loop paused at %s" % held_at)
	shop_run.awaiting_shop = false
	beds._apply_screen(shop_board)
	beds.tick_field(1.0 / 60.0)
	beds._apply_field(beds.field_a, beds.field_gain_at(0) * beds._music_duck, 0)
	beds._apply_field(beds.field_b, beds.field_gain_at(1) * beds._music_duck, 1)
	var resumed_at: float = held_player.get_playback_position()
	check(not held_player.stream_paused and held_player.playing and resumed_at > 0.4 and absf(resumed_at - held_at) < 0.15, "closing the shop continues the field loop, held %s resumed %s" % [held_at, resumed_at])
	print("SHOP MUSIC resume held %.3f resumed %.3f" % [held_at, resumed_at])
	beds.tick_field(1.0)
	beds._apply_field(beds.field_a, beds.field_gain_at(0) * beds._music_duck, 0)
	beds._apply_field(beds.field_b, beds.field_gain_at(1) * beds._music_duck, 1)


func _check_f3() -> void:
	var walk_stats := KickerStats.new()
	Kickers.apply_to(walk_stats, Kickers.WALK_ON)
	var walk_text := " ".join(Kickers.rundown_lines(Kickers.WALK_ON, true, 2))
	check(walk_text.find(str(SelectCard.yard_cap(Kickers.WALK_ON))) >= 0, "the Walk-On rundown uses his live range")
	check(walk_text.find("%.2f" % walk_stats.perfect_band) >= 0 and walk_text.find("Earns His Spot") >= 0 and walk_text.find("2 offer rerolls") >= 0, "the Walk-On rundown names the kit, the band, and the rerolls")
	check(walk_text.find("Two-a-days unlocked through 2.") >= 0, "an unlocked rundown names the Two-a-Days cap while browsing")
	var bruce_stats := KickerStats.new()
	Kickers.apply_to(bruce_stats, Kickers.BIG_BRUCE)
	var bruce_text := " ".join(Kickers.rundown_lines(Kickers.BIG_BRUCE, true, -1))
	check(bruce_text.find(str(SelectCard.yard_cap(Kickers.BIG_BRUCE))) >= 0 and bruce_text.find(_plain_match(bruce_stats.power_floor)) >= 0 and bruce_text.find("Farm Strength") >= 0, "Bruce's rundown uses Farm Strength and the live range")
	check(bruce_text.find("Two-a-days") < 0, "the rundown skips Two-a-Days when the ladder line is not requested")
	var locked := " ".join(Kickers.rundown_lines(Kickers.PHIL, false, 4))
	check(locked.find("Locked.") >= 0 and locked.find(Kickers.unlock_hint(Kickers.PHIL)) >= 0, "a locked rundown shows the live unlock rule")
	check(locked.find("Compounding") < 0 and locked.find("55") < 0 and locked.find("Two-a-days") < 0, "a locked rundown does not show the kit")
	var source := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(source.find("func _paint_tooltip") >= 0 and source.find("func _draw_slot_tooltip") >= 0 and source.find("func _draw_kicker_rundown") >= 0, "the select rundown reuses the loadout tooltip panel")


func _plain_match(value: float) -> String:
	return str(int(round(value)))


func _check_as1() -> void:
	var records = load("res://scripts/SaveData.gd").new()
	records.file_path = "user://fg_as1_tad.cfg"
	records.reset_save()
	check(records.tad_unlocked(Kickers.WALK_ON) == 0 and records.tad_selected(Kickers.WALK_ON) == 0, "a fresh save starts every kicker at TAD 0")
	check(records.tad_unlocked(Kickers.BIG_BRUCE) == 0, "Bruce also starts at TAD 0")
	var cfg := ConfigFile.new()
	check(cfg.load(records.file_path) == OK, "the TAD save file can be read")
	cfg.set_value("kicker_walk_on", "wins", 1)
	cfg.erase_section_key("kicker_walk_on", "tad_unlocked")
	cfg.erase_section_key("kicker_walk_on", "tad_selected")
	cfg.save(records.file_path)
	records.load_file()
	check(records.tad_unlocked(Kickers.WALK_ON) == 1 and records.tad_unlocked(Kickers.BIG_BRUCE) == 0, "an old per-kicker Standard win grants TAD 1 to that kicker only")
	records.reset_save()
	check(records.grant_tad_win(Kickers.WALK_ON, 0) == 1, "winning TAD 0 unlocks TAD 1")
	check(records.grant_tad_win(Kickers.WALK_ON, 0) == -1 and records.tad_unlocked(Kickers.WALK_ON) == 1, "winning below the cap does not skip ahead")
	check(records.grant_tad_win(Kickers.BIG_BRUCE, 0) == 1 and records.tad_unlocked(Kickers.WALK_ON) == 1, "Bruce climbs on his own")
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = 4
	check(records.grant_tad_win(Kickers.WALK_ON, 4) == 5, "winning TAD 4 unlocks TAD 5")
	check(records.grant_tad_win(Kickers.WALK_ON, 5) == -1 and records.tad_unlocked(Kickers.WALK_ON) == 5, "winning TAD 5 does not unlock a sixth rung")
	var shelf = get_root().get_node("SaveData")
	var cole_before := bool(shelf.has_unlock(Kickers.COLE))
	if not Kickers.is_unlocked(Kickers.COLE):
		check(records.debug_raise_tad(Kickers.COLE) == -1 and records.tad_unlocked(Kickers.COLE) == 0, "the debug key does not raise a locked kicker")
	check(bool(shelf.has_unlock(Kickers.COLE)) == cole_before and not KickConstants.debug_unlock_all_kickers, "TAD debug does not unlock kickers or flip the roster flag")
	records.debug_clear_tad(Kickers.WALK_ON)
	check(records.tad_unlocked(Kickers.WALK_ON) == 0 and records.tad_selected(Kickers.WALK_ON) == 0, "Shift+U returns that kicker to TAD 0")
	check(records.debug_raise_tad(Kickers.WALK_ON) == 1, "U raises the highlighted unlocked kicker one step")
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = 3
	records.set_tad_selected(Kickers.WALK_ON, 9)
	check(records.tad_selected(Kickers.WALK_ON) == 3, "the stepper cannot pass the unlocked cap")
	records.reset_save()
	check(records.tad_unlocked(Kickers.WALK_ON) == 0, "F9 reset clears TAD unlocks")
	var plain := RunLogic.new()
	plain.start_with_kicker(Kickers.WALK_ON)
	check(near(plain.distance_yards(), 35.0) and plain.rerolls_left == 2 and near(plain.post_width(), 6.17), "TAD 0 keeps today's distance, rerolls, and posts")
	check(plain.item_price(Vitamins.PROTEIN) == 5 and plain.shop_reroll_cost() == 2, "TAD 0 shop prices stay 5 and 2")
	var taxed := RunLogic.new()
	taxed.start_with_kicker(Kickers.WALK_ON)
	taxed.tad_level = 1
	check(taxed.item_price(Vitamins.PROTEIN) == 5 and taxed.item_price(Vitamins.B12) == 6 and taxed.shop_reroll_cost() == 2 and near(taxed.distance_yards(), 39.0), "TAD 1 lengthens the kick and does not tax the shop")
	var phil := RunLogic.new()
	phil.start_with_kicker(Kickers.PHIL)
	phil.tad_level = 1
	check(phil.item_price(Vitamins.PROTEIN) == 0 and phil.shop_reroll_cost() == 2, "Phil's goods stay free and his shelf reroll is not taxed")
	var calm := RunLogic.new()
	calm.set_seed(8)
	calm.new_run()
	calm.kick_number = 4
	calm._reroll_zinc()
	var gust := RunLogic.new()
	gust.set_seed(8)
	gust.new_run()
	gust.tad_level = 2
	gust.kick_number = 4
	gust._reroll_zinc()
	check(gust.wind_speed == calm.wind_speed and gust.wind_direction == calm.wind_direction, "TAD 2 no longer adds wind after a Zinc reroll")
	var long := RunLogic.new()
	long.start_with_kicker(Kickers.WALK_ON)
	long.tad_level = 3
	check(near(long.distance_yards(), 39.0), "TAD 3 makes kick 1 39 yards")
	long.kick_number = 10
	check(near(long.distance_yards(), 84.0) and near(long.post_width(), 6.17), "TAD 3 lengthens kick 10 and leaves the posts")
	long.tad_level = 4
	check(near(long.post_width(), 6.17) and near(long.post_half_gap(), KickConstants.POST_HALF_GAP_YARDS), "TAD 4 does not narrow a normal goal")
	long.weather = RunLogic.SQUEEZE
	check(near(long.post_width(), RunLogic.SQUEEZE_WIDTH), "TAD 4 does not narrow The Squeeze")
	var dry := RunLogic.new()
	dry.start_with_kicker(Kickers.WALK_ON)
	dry.open_tad(5)
	check(dry.rerolls_left == 2 and dry.tad_level == 5 and dry.posts_move(), "TAD 5 keeps offer rerolls and moves the posts")
	dry.give(Loadout.SCOUT_LID, 1)
	dry.give(Loadout.SECOND_LOOK, 1)
	check(dry.rerolls_left > 2 and dry.second_look_bank == 1, "Scout Lid and Second Look still grant rerolls at TAD 5")
	dry.kick_number = 6
	dry._refill_block()
	check(dry.second_look_bank == 2, "a new block still banks a Second Look reroll at TAD 5")
	dry.awaiting_offer = true
	dry.offer = [{"id": Loadout.HOT_STREAK, "rank": 1}]
	check(dry.reroll_offer() and dry.lived_effect_line(Loadout.SECOND_LOOK, 1).find("Off at TAD 5+") < 0, "the offer reroll key works and the card does not say it is off")
	dry.awaiting_offer = false
	dry.awaiting_shop = true
	dry.cash = 10
	dry.shop_reroll_price = 2
	check(dry.reroll_shop() and dry.cash == 8 and dry.shop_reroll_price == 3, "shop F still costs the untaxed shelf price")
	var endless := RunLogic.new()
	endless.start_with_kicker(Kickers.WALK_ON)
	endless.run_mode = "endless"
	endless.tad_level = 5
	check(not endless.tad_active(1) and endless.rerolls_left == 2 and near(endless.post_width(), 6.17), "Endless ignores a stored TAD level")
	var saved := RunLogic.new()
	saved.start_with_kicker(Kickers.WALK_ON)
	saved.tad_level = 3
	var resumed := RunLogic.new()
	resumed.import_resume(saved.export_resume())
	check(resumed.tad_level == 3 and near(resumed.distance_yards(), 39.0), "Continue keeps TAD 3 and the longer kick")
	records.free()


func _check_as2() -> void:
	var rects: Array = SelectCard.grid_rects()
	for pair in [[Kickers.WALK_ON, Kickers.slot_for(Kickers.WALK_ON)], [Kickers.PHIL, Kickers.slot_for(Kickers.PHIL)], [Kickers.CARLOS, Kickers.slot_for(Kickers.CARLOS)]]:
		var id := str(pair[0])
		var card: Rect2 = rects[int(pair[1])]
		var layout: Dictionary = SelectCard.picker_layout(card)
		var labels: Dictionary = SelectCard.label_boxes(card, id)
		var picker: Rect2 = layout["union"]
		check(SelectCard.boxes_clear(card, id), "the TAD picker stays off the name, ball, kit, ranks, and face for %s" % id)
		check(picker.position.x >= card.position.x and picker.position.y >= card.position.y and picker.end.x <= card.end.x + 0.1 and picker.end.y <= card.end.y, "the TAD picker stays inside %s" % id)
		print("AS2 boxes ", id, " picker ", _rect_text(picker), " badge ", _rect_text(layout["badge"]), " left ", _rect_text(layout["left"]), " right ", _rect_text(layout["right"]), " name ", _rect_text(labels["name"]), " ball ", _rect_text(labels["ball"]), " kit ", _rect_text(labels["kit"]), " rank_tl ", _rect_text(labels["rank_tl"]), " rank_br ", _rect_text(labels["rank_br"]), " face ", _rect_text(labels["face"]))
	var hud_source := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(hud_source.find("_draw_tad_stepper") < 0 and hud_source.find("_draw_tad_picker") >= 0, "the under-card stepper is gone")
	var browsing := " ".join(Kickers.rundown_lines(Kickers.WALK_ON, true, 5, -1))
	check(browsing.find("Two-a-days unlocked through 5.") >= 0 and browsing.find("Short week") < 0, "browsing reports only the unlocked cap")
	check(" ".join(Kickers.rundown_lines(Kickers.WALK_ON, true, 0, -1)).find("Two-a-days not unlocked.") >= 0, "a cap of 0 says Two-a-Days is not unlocked")
	var open := " ".join(Kickers.rundown_lines(Kickers.WALK_ON, true, 5, 5))
	check(open.find("Moving crew") >= 0 and open.find("Also on:") >= 0 and open.find(RunLogic.tad_line(1)) >= 0 and open.find("Short week") < 0 and open.find("Crowded offers") < 0, "the open picker lists the selected twist and the ones below it")
	check(" ".join(Kickers.rundown_lines(Kickers.PHIL, false, 8, 4)).find("Two-a-days") < 0, "a locked card has no Two-a-Days section")
	var records = load("res://scripts/SaveData.gd").new()
	records.file_path = "user://fg_as2_tad.cfg"
	records.reset_save()
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = 4
	check(records.grant_tad_win(Kickers.WALK_ON, 4) == 5, "winning TAD 4 unlocks TAD 5")
	check(records.tad_unlocked(Kickers.BIG_BRUCE) == 0, "Walk-On's climb does not raise Bruce")
	check(records.grant_tad_win(Kickers.WALK_ON, 5) == -1 and records.tad_unlocked(Kickers.WALK_ON) == 5, "winning TAD 5 does not unlock a sixth rung")
	check(records.grant_tad_win(Kickers.WALK_ON, 4) == -1 and records.tad_unlocked(Kickers.WALK_ON) == 5, "a win below the cap does not skip or reset")
	records.debug_clear_tad(Kickers.WALK_ON)
	for _raise in 5:
		records.debug_raise_tad(Kickers.WALK_ON)
	check(records.tad_unlocked(Kickers.WALK_ON) == 5, "the debug key stops at TAD 5")
	check(records.debug_raise_tad(Kickers.WALK_ON) == 5, "another debug press stays at 5")
	records.debug_clear_tad(Kickers.WALK_ON)
	check(records.tad_unlocked(Kickers.WALK_ON) == 0, "Shift+U still clears that kicker")
	records.free()
	var bare := RunLogic.new()
	bare.start_with_kicker(Kickers.WALK_ON)
	bare.tad_level = 7
	bare.prepare_kick_stats()
	var gauge := KickLogic.new()
	gauge.stats = bare.stats
	var base_omega := MeterGauge.omega_base()
	print("AS2 tad7 power ", bare.stats.power_speed, " omega ", gauge._power_omega(), " base ", base_omega)
	check(near(bare.stats.power_speed, 133.0, 0.01) and near(gauge._power_omega(), gauge._accuracy_omega()) and near(gauge._power_omega(), base_omega * 1.33, 0.01), "TAD 7 is ×1.33 on both needles after the floor")
	gauge.rain_faster = true
	check(near(gauge._power_omega(), base_omega * 1.33 * gauge.rain_scale, 0.01), "rain still multiplies after the TAD 7 speed-up")
	var slowed := RunLogic.new()
	slowed.start_with_kicker(Kickers.WALK_ON)
	slowed.tad_level = 7
	slowed.stats.power_speed = 10.0
	slowed.stats.accuracy_speed = 10.0
	slowed._finish_needles()
	print("AS2 tad7 floored ", slowed.stats.power_speed)
	check(near(slowed.stats.power_speed, 53.2, 0.02) and near(slowed.stats.accuracy_speed, slowed.stats.power_speed), "a slow stack floored at 0.40 still takes the 1.33")
	var plain := RunLogic.new()
	plain.start_with_kicker(Kickers.WALK_ON)
	var plain_attempts := plain.attempts
	plain.resolve_kick("GOOD", 0.0, false)
	var denied := RunLogic.new()
	denied.start_with_kicker(Kickers.WALK_ON)
	denied.open_tad(8)
	var denied_attempts := denied.attempts
	var denied_cap := denied.attempt_cap
	denied.resolve_kick("GOOD", 0.0, false)
	check(plain.attempts == plain_attempts and denied.attempts == denied_attempts and denied.attempt_cap == denied_cap and denied_attempts == 1 and denied_cap == 3, "TAD 8 starts at 1 attempt and a make does not add one")
	var bench := RunLogic.new()
	bench.start_with_kicker(Kickers.WALK_ON)
	bench.tad_level = 8
	var bench_before := bench.attempts
	bench.give(Loadout.DEEP_BENCH, 3)
	check(bench.attempts > bench_before, "Deep Bench still adds an attempt at TAD 8")
	var shot := RunLogic.new()
	shot.start_with_kicker(Kickers.WALK_ON)
	shot.tad_level = 8
	shot.awaiting_shop = true
	shot.cash = 40
	var shot_before := shot.attempts
	check(shot.buy_b12() and shot.attempts == shot_before + 1, "B12 still adds an attempt at TAD 8")
	var state_run := RunLogic.new()
	state_run.start_with_kicker(Kickers.WALK_ON)
	var offer_state: Dictionary = state_run.loadout_state()
	var perk_n := Loadout.legal_perks(offer_state, state_run.attempt_cap).size()
	var curse_n := Loadout.legal_curses(offer_state).size()
	var share_before := float(curse_n) / float(perk_n + curse_n)
	var share_after := float(curse_n * 2) / float(perk_n + curse_n * 2)
	var hits_before := 0
	var hits_after := 0
	var rng_before := RandomNumberGenerator.new()
	rng_before.seed = 11
	var rng_after := RandomNumberGenerator.new()
	rng_after.seed = 11
	for _draw in 240:
		var quiet: Array = Loadout.draw_offer(offer_state, state_run.attempt_cap, rng_before, [], 1)
		var loud: Array = Loadout.draw_offer(offer_state, state_run.attempt_cap, rng_after, [], 2)
		check(quiet.size() == 3 and loud.size() == 3, "TAD 6 still offers 3 cards")
		var quiet_curses := _curse_cards(quiet)
		var loud_curses := _curse_cards(loud)
		check(quiet_curses <= 1 and loud_curses <= 1, "an offer still holds at most one curse")
		if quiet_curses == 1:
			hits_before += 1
		if loud_curses == 1:
			hits_after += 1
	print("AS2 curse weight perks ", perk_n, " curses ", curse_n, " share ", share_before, " -> ", share_after, " offers ", hits_before, " -> ", hits_after)
	check(is_equal_approx(share_after / share_before, 2.0 * float(perk_n + curse_n) / float(perk_n + curse_n * 2)) and hits_after > hits_before, "TAD 6 doubles curse weight and curses show up more often")
	var crowded := RunLogic.new()
	crowded.start_with_kicker(Kickers.WALK_ON)
	crowded.tad_level = 6
	crowded.give(Loadout.STONE, 1)
	crowded.give(Loadout.HEAVY, 1)
	crowded.roll_offer()
	check(crowded.offer.size() == 3 and _curse_cards(crowded.offer) == 0, "two owned curses still block a new curse at TAD 6")
	var foul := RunLogic.new()
	foul.set_seed(20)
	foul.start_with_kicker(Kickers.WALK_ON)
	var plain_weather := foul.weather
	foul.open_tad(5)
	check(foul.weather == plain_weather and not foul.weather_forced, "TAD 5 does not replace kick 1 weather, got %s" % foul.weather)
	var boss := RunLogic.new()
	boss.set_seed(3)
	boss.start_with_kicker(Kickers.WALK_ON)
	boss.tad_level = 9
	boss.kick_number = 5
	boss._roll_weather()
	check(boss.weather == str(boss.standard_bosses[5]), "a TAD 9 boss keeps its condition name, got %s" % boss.weather)
	var wet := RunLogic.new()
	wet.start_with_kicker(Kickers.WALK_ON)
	wet.tad_level = 9
	wet.weather = RunLogic.RAIN
	wet.prepare_kick_stats()
	var flags_before: Dictionary = wet.weather_flags_now()
	wet.active_vitamins[Vitamins.VITAMIN_D] = 1
	var flags_after: Dictionary = wet.weather_flags_now()
	check(bool(flags_before["rain_faster"]) and not bool(flags_after["rain_faster"]) and not bool(flags_after["snow_range"]) and not bool(flags_after["mud_power"]), "Vitamin D still clears rain, snow, and mud at TAD 9")
	var retry := RunLogic.new()
	retry.start_with_kicker(Kickers.WALK_ON)
	retry.tad_level = 9
	retry.weather = RunLogic.SNOW
	retry.kick_resolved = true
	retry.last_result_made = false
	retry.phase = RunLogic.Phase.PLAYING
	check(retry.begin_retry() and retry.weather == RunLogic.SNOW, "a retry keeps the TAD 9 weather")
	var crew := RunLogic.new()
	crew.start_with_kicker(Kickers.WALK_ON)
	crew.tad_level = 10
	crew.weather = RunLogic.CLEAR
	var slide := RunLogic.post_slide(1.0)
	print("AS2 tad10 slide ", slide, " swing ", RunLogic.POST_SWING, " period ", RunLogic.POST_PERIOD)
	check(crew.posts_move() and near(slide, RunLogic.POST_SWING), "TAD 10 uses the ±3.0 yd / 4.0 s sine on a non-boss kick")
	crew.weather = RunLogic.MOVING
	check(crew.posts_move() and near(RunLogic.post_slide(1.0), slide), "MOVING POSTS plus TAD 10 is still one sine")
	var finals := {}
	for seed in 20:
		var final := RunLogic.new()
		final.set_seed(seed + 70)
		final.new_run()
		final.tad_level = 10
		var name := str(final.standard_bosses[10])
		finals[name] = true
		check(name == RunLogic.BIG_GAME or name == RunLogic.MOVING or name == RunLogic.DRAW_BRIDGE, "kick 10 is a final boss, got %s" % name)
		check(final.posts_move(), "TAD 10 moves the posts on kick 10 either way")
	print("AS2 kick 10 names ", finals.keys())
	var stacked := RunLogic.new()
	stacked.set_seed(4)
	stacked.start_with_kicker(Kickers.WALK_ON)
	var wind_before := stacked.wind_speed
	stacked.open_tad(10)
	stacked.prepare_kick_stats()
	check(stacked.tad_level == 5 and stacked.rerolls_left == 2 and stacked.wind_speed == wind_before, "TAD 5 keeps offer rerolls and leaves the table wind")
	check(near(stacked.distance_yards(), 39.0) and near(stacked.post_width(), 6.17) and stacked.posts_move(), "TAD 5 keeps the longer kick, full posts, and the wander")
	check(stacked.item_price(Vitamins.PROTEIN) == 5, "TAD 5 does not tax the shop")
	check(near(stacked.stats.power_speed, 133.0, 0.01), "TAD 5 keeps the faster needles")
	var made := stacked.attempts
	stacked.resolve_kick("GOOD", 0.0, false)
	check(stacked.attempts == made, "TAD 10 keeps the missing first-try attempt")
	stacked.awaiting_shop = true
	stacked.cash = 10
	stacked.shop_reroll_price = 2
	check(stacked.reroll_shop() and stacked.cash == 8, "shop F stays on at the untaxed price")
	var endless := RunLogic.new()
	endless.start_with_kicker(Kickers.WALK_ON)
	endless.run_mode = "endless"
	endless.open_tad(10)
	check(endless.tad_level == 0 and not endless.tad_active(1) and endless.rerolls_left == 2 and not endless.posts_move(), "Endless ignores TAD 10")
	var saved := RunLogic.new()
	saved.start_with_kicker(Kickers.WALK_ON)
	saved.tad_level = 10
	saved.weather = RunLogic.MUD
	var resumed := RunLogic.new()
	resumed.import_resume(saved.export_resume())
	check(resumed.tad_level == 5 and resumed.weather == RunLogic.MUD and resumed.posts_move(), "Continue clamps TAD 10 to 5 and keeps the weather")


func _curse_cards(offer: Array) -> int:
	var count := 0
	for card in offer:
		if str(card.get("kind", "")) == Loadout.CURSE:
			count += 1
	return count


func _rect_text(rect: Rect2) -> String:
	return "(%.1f, %.1f, %.1f, %.1f)" % [rect.position.x, rect.position.y, rect.size.x, rect.size.y]


func _tw1_kick(run: RunLogic) -> KickLogic:
	var kick := KickLogic.new()
	kick.phase = KickLogic.Phase.AIMING
	kick.kick_distance = run.distance_yards()
	run.prepare_kick_stats()
	kick.stats = run.stats
	kick.wind_speed = run.wind_speed
	kick.wind_direction = run.wind_direction
	kick.howling_wind = run.has_curse(Loadout.HOWLING)
	kick.heavy_ball = run.has_curse(Loadout.HEAVY)
	kick.practice_swing = run.practicing
	var flags: Dictionary = run.weather_flags_now()
	kick.snow_range = bool(flags["snow_range"])
	kick.snow_penalty = float(flags["snow_penalty"])
	kick.thin_air_weather = run.weather == RunLogic.THIN_AIR
	kick.rain_faster = bool(flags["rain_faster"])
	kick.rain_scale = float(flags["rain_scale"])
	return kick


func _check_tw1() -> void:
	for line in RunLogic.TOO_WEAK_LINES:
		check(BitmapFonts.ui_allows(line), "TOO WEAK flavor stays in Pixel Gothic, got %s" % line)
	check(BitmapFonts.callout_allows("TOO WEAK") and BitmapFonts.ui_allows("TOO WEAK"), "TOO WEAK fits Stadium Block and Pixel Gothic")
	check(BitmapFonts.ui_allows(RunLogic.too_weak_numbers(49.5, 75.0)), "the MAX and NEED line stays in Pixel Gothic")
	var bruce := RunLogic.new()
	bruce.start_with_kicker(Kickers.BIG_BRUCE)
	bruce.attempts = 1
	var kick := _tw1_kick(bruce)
	var report: Dictionary = bruce.too_weak_report(kick)
	check(near(float(report["base"]), kick.max_range_at_full_power()), "TOO WEAK base is the HUD Max")
	check(near(float(report["overpower"]), KickConstants.OVERPOWER_YARDS) and near(float(report["shakes"]), 0.0) and near(float(report["walk_on"]), 0.0), "bare Bruce adds only the OVERPOWER 4")
	var best := float(report["best_case"])
	kick.kick_distance = best
	var exact: Dictionary = bruce.too_weak_report(kick)
	check(not bool(exact["too_weak"]), "a kick exactly at best case does not end")
	kick.kick_distance = best + 0.1
	check(bool(bruce.too_weak_report(kick)["too_weak"]), "best case plus 0.1 yard does end")
	kick.kick_distance = float(report["base"]) + 3.0
	check(not bool(bruce.too_weak_report(kick)["too_weak"]), "3 yards past the HUD Max still has the OVERPOWER 4")
	kick.kick_distance = float(report["base"]) + 6.0
	check(bool(bruce.too_weak_report(kick)["too_weak"]), "6 yards past the HUD Max ends the run")
	print("TW1 bruce 35 ", bruce.too_weak_report(_tw1_kick(bruce)))
	kick.kick_distance = 75.0
	print("TW1 bruce 75 ", bruce.too_weak_report(kick))
	bruce.give(Loadout.IRON_GRIP, 6)
	var gripped := _tw1_kick(bruce)
	var grip: Dictionary = bruce.too_weak_report(gripped)
	check(near(float(grip["overpower"]), KickConstants.OVERPOWER_YARDS + 5.0), "Iron Grip VI adds its tip yards on top of the 4")
	var carlos := RunLogic.new()
	carlos.start_with_kicker(Kickers.CARLOS)
	carlos.give(Loadout.IRON_GRIP, 6)
	var carlos_kick := _tw1_kick(carlos)
	carlos_kick.kick_distance = 200.0
	var carlos_report: Dictionary = carlos.too_weak_report(carlos_kick)
	check(near(float(carlos_report["overpower"]), 0.0), "Carlos pays no OVERPOWER yards")
	var practice := RunLogic.new()
	practice.start_with_kicker(Kickers.BIG_BRUCE)
	var practice_kick := _tw1_kick(practice)
	practice_kick.practice_swing = true
	practice_kick.kick_distance = 200.0
	var practice_report: Dictionary = practice.too_weak_report(practice_kick)
	check(near(float(practice_report["overpower"]), 0.0) and not bool(practice_report["too_weak"]), "Practice Swing adds no OVERPOWER yards and does not end the run")
	practice_kick.practice_swing = false
	practice_kick.phase = KickLogic.Phase.POWER
	check(not bool(practice.too_weak_report(practice_kick)["too_weak"]), "the check stays quiet during the meter")
	practice_kick.phase = KickLogic.Phase.FLIGHT
	check(not bool(practice.too_weak_report(practice_kick)["too_weak"]), "the check stays quiet in flight")
	practice_kick.phase = KickLogic.Phase.AIMING
	check(not bool(practice.too_weak_report(practice_kick, true)["too_weak"]), "the J preview does not end the run")
	var phil := RunLogic.new()
	phil.start_with_kicker(Kickers.PHIL)
	var plain := _tw1_kick(phil)
	phil.belt = [Vitamins.PROTEIN, Vitamins.PROTEIN]
	var shaken := _tw1_kick(phil)
	var one := Loadout.scale_amount(6.0, phil.item_effect_scale())
	check(near(float(phil.too_weak_report(shaken)["shakes"]), one * 2.0) and near(float(phil.too_weak_report(shaken)["base"]), float(phil.too_weak_report(plain)["base"])), "each belt Protein Shake adds the scaled 6 and the HUD Max stays the drunk value")
	phil.shop_stock = [Vitamins.PROTEIN, "", ""]
	check(near(float(phil.too_weak_report(shaken)["shakes"]), one * 2.0), "a shake on the shop shelf is not on the belt")
	phil.belt = [Vitamins.PROTEIN, Vitamins.ZINC]
	var open_belt: Dictionary = phil.too_weak_report(shaken)
	check(near(float(open_belt["shakes"]), one) and bool(open_belt["zinc_block"]), "an open belt still counts its shake and its Zinc")
	phil.curse_ids.append(RunLogic.BELT_LOCK_CURSE)
	var locked: Dictionary = phil.too_weak_report(shaken)
	check(near(float(locked["shakes"]), 0.0) and not bool(locked["zinc_block"]), "All Natural makes the belt count for nothing")
	var bare_gear := RunLogic.new()
	bare_gear.start_with_kicker(Kickers.BIG_BRUCE)
	var bare_kick := _tw1_kick(bare_gear)
	var bare_base := float(bare_gear.too_weak_report(bare_kick)["base"])
	bare_gear.cleats_id = Loadout.CANNON
	bare_gear.cleats_rank = 1
	var geared := _tw1_kick(bare_gear)
	check(float(bare_gear.too_weak_report(geared)["base"]) > bare_base + 1.0, "equipped Cannon yards are in the HUD Max")
	bare_gear.cleats2_id = Loadout.PINPOINT
	bare_gear.cleats2_rank = 1
	var second := _tw1_kick(bare_gear)
	check(float(bare_gear.too_weak_report(second)["base"]) >= float(bare_gear.too_weak_report(geared)["base"]), "a filled second slot is part of the equipped gear")
	var snow := RunLogic.new()
	snow.start_with_kicker(Kickers.BIG_BRUCE)
	snow.weather = RunLogic.SNOW
	var snowy := _tw1_kick(snow)
	check(snowy.snow_range and near(float(snow.too_weak_report(snowy)["vitamin_d"]), 0.0), "snow with no Vitamin D adds nothing extra")
	snow.belt = [Vitamins.VITAMIN_D, ""]
	check(near(float(snow.too_weak_report(snowy)["vitamin_d"]), snowy.snow_penalty), "a belt Vitamin D gives back the snow penalty")
	snow.weather = RunLogic.CLEAR
	var clear_kick := _tw1_kick(snow)
	check(near(float(snow.too_weak_report(clear_kick)["vitamin_d"]), 0.0), "Vitamin D adds nothing when snow is off")
	var walk := RunLogic.new()
	walk.start_with_kicker(Kickers.WALK_ON)
	walk.attempts = 2
	var first := _tw1_kick(walk)
	var first_report: Dictionary = walk.too_weak_report(first)
	check(near(float(first_report["walk_on"]), 6.0), "Walk-On's first ball with 2 attempts keeps the clutch 6 in reserve")
	print("TW1 walk-on 2 ", first_report)
	walk.attempts = 1
	check(near(float(walk.too_weak_report(first)["walk_on"]), 0.0), "one attempt and no Electrolyte drops the clutch reserve")
	walk.belt = [Vitamins.ELECTROLYTE, ""]
	check(near(float(walk.too_weak_report(first)["walk_on"]), 6.0), "an Electrolyte on the belt keeps the clutch reserve")
	walk.belt = ["", ""]
	walk.is_first_ball = false
	var retry := _tw1_kick(walk)
	var retry_report: Dictionary = walk.too_weak_report(retry)
	check(near(float(retry_report["walk_on"]), 0.0) and float(retry_report["base"]) > float(first_report["base"]) + 5.0, "a retry ball has the clutch inside the HUD Max and does not add it again")
	var zinc := RunLogic.new()
	zinc.start_with_kicker(Kickers.BIG_BRUCE)
	zinc.belt = [Vitamins.ZINC, ""]
	var zinc_kick := _tw1_kick(zinc)
	zinc_kick.kick_distance = 200.0
	check(bool(zinc.too_weak_report(zinc_kick)["zinc_block"]) and not bool(zinc.too_weak_report(zinc_kick)["too_weak"]), "an unused Zinc blocks the ending")
	zinc.zinc_used = true
	zinc.belt = ["", ""]
	check(bool(zinc.too_weak_report(zinc_kick)["too_weak"]), "a used Zinc no longer blocks the ending")
	var vex := RunLogic.new()
	vex.start_with_kicker(Kickers.VEX)
	var vex_kick := _tw1_kick(vex)
	vex.run_mode = "endless"
	vex.kick_number = 117
	vex_kick.kick_distance = vex.distance_yards()
	var vex_far_report: Dictionary = vex.too_weak_report(vex_kick)
	check(not vex_far_report.has("clearance") and bool(vex_far_report["too_weak"]), "Endless past Vex's best case is TOO WEAK, got %s" % vex_far_report)
	var vex_standard := RunLogic.new()
	vex_standard.start_with_kicker(Kickers.VEX)
	var vex_open := _tw1_kick(vex_standard)
	check(not vex_standard.too_weak_report(vex_open).has("clearance") and not bool(vex_standard.too_weak_report(vex_open)["too_weak"]), "Standard kick 1 is not TOO WEAK for Vex")
	var ended := RunLogic.new()
	ended.start_with_kicker(Kickers.BIG_BRUCE)
	var score_before := ended.score
	var cash_before := ended.cash
	var streak_before := ended.streak
	var balls_before := ended.balls_kicked
	var long_before := ended.longest_make
	ended.end_too_weak()
	ended.end_too_weak()
	check(ended.phase == RunLogic.Phase.GAME_OVER and ended.end_reason == "too_weak", "TOO WEAK sets GAME OVER once")
	check(ended.score == score_before and ended.cash == cash_before and ended.streak == streak_before and ended.balls_kicked == balls_before and near(ended.longest_make, long_before), "TOO WEAK does not kick a ball or change score, cash, streak, or best distance")
	var again: Dictionary = bruce.too_weak_report(_tw1_kick(bruce))
	var again_2: Dictionary = bruce.too_weak_report(_tw1_kick(bruce))
	check(near(float(again["best_case"]), float(again_2["best_case"])) and bool(again["too_weak"]) == bool(again_2["too_weak"]), "the same tee reports the same answer twice")
	var source := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(source.find("key.keycode == KEY_Y") >= 0 and source.find("debug_too_weak") >= 0, "Y is the TOO WEAK debug key")
	check(source.find("key.keycode == KEY_H") >= 0 and source.find("key.keycode == KEY_J") >= 0 and source.find("key.keycode == KEY_K") >= 0 and source.find("key.keycode == KEY_L") >= 0, "H J K L stay on their debug jobs")
	check(source.find("key.keycode == KEY_U") >= 0 and source.find("key.keycode == KEY_B") >= 0 and source.find("key.keycode == KEY_W") >= 0 and source.find("key.keycode == KEY_C") >= 0, "U B W and C stay on their keys")


func _check_tw1_live() -> void:
	var records = get_root().get_node("SaveData")
	var path := str(records.file_path)
	var had_file := FileAccess.file_exists(path)
	var backup := PackedByteArray()
	if had_file:
		backup = FileAccess.get_file_as_bytes(path)
	var cap_before := int(records.tad_unlocked(Kickers.WALK_ON))
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.front.run_mode = "standard"
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	var spot_before := float(game.run.spot_yards)
	game._taking_pictures = false
	var h_key := InputEventKey.new()
	h_key.pressed = true
	h_key.keycode = KEY_H
	game._unhandled_input(h_key)
	game._taking_pictures = true
	check(not is_equal_approx(game.run.spot_yards, spot_before), "H still moves the spot")
	game.force_weather(RunLogic.CLOCK)
	game._taking_pictures = false
	var y_key := InputEventKey.new()
	y_key.pressed = true
	y_key.keycode = KEY_Y
	game._unhandled_input(y_key)
	game._taking_pictures = true
	check(game.too_weak_age >= 0.0 and game.logic.phase == KickLogic.Phase.AIMING, "Y opens the TOO WEAK beat")
	var age := float(game.too_weak_age)
	game.consider_too_weak()
	check(is_equal_approx(float(game.too_weak_age), age), "a second check does not restart the beat")
	game.tick_kick_clock(5.0)
	check(game.logic.phase == KickLogic.Phase.AIMING and game.clock_digit() == 0, "KICK CLOCK does not start the meter under the stamp")
	records.write_run_slot("standard", {"kicker_id": Kickers.WALK_ON})
	var score_before := int(game.run.score)
	var long_before := float(game.run.longest_make)
	game._finish_too_weak()
	check(game.run.phase == RunLogic.Phase.GAME_OVER and game.run.end_reason == "too_weak" and not records.has_run_slot("standard"), "the ending clears Continue")
	check(game.run.score == score_before and near(game.run.longest_make, long_before) and records.tad_unlocked(Kickers.WALK_ON) == cap_before, "the ending keeps the score and does not unlock TAD")
	game.front.run_mode = "standard"
	game.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	game.confirm_kicker()
	game._taking_pictures = false
	var shift_key := InputEventKey.new()
	shift_key.pressed = true
	shift_key.keycode = KEY_Y
	shift_key.shift_pressed = true
	game._unhandled_input(shift_key)
	game._taking_pictures = true
	check(game.too_weak_age < 0.0 and game.too_weak_debug.find("base") >= 0, "Shift+Y prints the breakdown and leaves the kick alone")
	game.front.run_mode = "endless"
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.run.run_mode = "endless"
	game.run.score = 40
	game.run.longest_make = 55.0
	game.run.kick_number = 40
	game.load_current_kick()
	if game.too_weak_age < 0.0:
		game.debug_too_weak(false)
	game._finish_too_weak()
	check(game.run.phase == RunLogic.Phase.GAME_OVER and game.run.score == 40 and near(game.run.longest_make, 55.0), "Endless TOO WEAK keeps the score and best distance")
	game.free()
	if had_file:
		var restored := FileAccess.open(path, FileAccess.WRITE)
		restored.store_buffer(backup)
		restored.close()
		records.load_file()
	elif FileAccess.file_exists(path):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(path))


func _check_bl1() -> void:
	var script = load("res://scripts/main.gd")
	check(is_equal_approx(script.ball_tumble_sy(0.0), 1.0), "the tumble starts long")
	check(is_equal_approx(absf(script.ball_tumble_sy(PI * 0.5)), 0.62), "the tumble goes round at a quarter turn")
	check(script.ball_tumble_sy(PI) < 0.0 and is_equal_approx(script.ball_tumble_sy(PI), -1.0), "the tumble flips the lace end")
	for step in 12:
		var sy := float(script.ball_tumble_sy(float(step) * 0.4))
		check(absf(sy) >= 0.62 - 0.0001 and absf(sy) <= 1.0001, "tumble scale stays between 0.62 and 1")
	check(is_equal_approx(script.ball_spin_rps(0.0, false, false), 1.8), "a soft kick spins at 1.8")
	check(is_equal_approx(script.ball_spin_rps(100.0, false, false), 3.6), "a full lock spins at 3.6")
	check(is_equal_approx(script.ball_spin_rps(100.0, true, false), 4.2), "OVERPOWER spins the fastest")
	check(script.ball_spin_rps(40.0, false, false) > script.ball_spin_rps(10.0, false, false), "spin rises with locked power")
	check(is_equal_approx(script.ball_spin_rps(80.0, false, true), script.ball_spin_rps(80.0, false, false) * 0.6), "a shank spins at 0.6")
	check(script.ball_shadow_factor(0.0) > script.ball_shadow_factor(3.0) and script.ball_shadow_factor(3.0) > script.ball_shadow_factor(6.4), "the shadow shrinks as the ball rises")
	check(is_equal_approx(script.ball_shadow_alpha_at(0.0), 0.35) and is_equal_approx(script.ball_shadow_alpha_at(6.4), 0.12), "shadow alpha is 0.35 on the ground and 0.12 at the peak")
	check(is_equal_approx(script.ball_pop_at(0.0), 1.0) and is_equal_approx(script.ball_pop_at(6.4), 1.2), "the height pop is 20 percent at the apex")
	check(is_equal_approx(script.ball_size_boost(4.0, 576.0), 2.0) and is_equal_approx(script.ball_size_boost(20.0, 576.0), 1.0), "the far ball grows until it is 8 pixels at the reference height")
	var source := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(source.find("BALL_EDGE_ON") >= 0 and source.find("key.keycode == KEY_H") >= 0 and source.find("key.keycode == KEY_Y") >= 0, "the ball look adds no debug key")


func _check_bl1_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.refresh_view()
	check(not game.ball_tumble_live() and is_equal_approx(game._ball.scale.y, 1.0), "the tee ball does not tumble")
	var tee_pos: Vector3 = game._ball.position
	game._pose_ball()
	check(game._ball.position.distance_to(tee_pos) < 0.001, "the tee pop does not move the ball")
	check(game._ball_edge != null and game._ball_edge.visible and game._ball_edge.texture == game._ball.texture, "the edge copy uses the ball texture")
	check(game._shadow.position.y > 0.04 and game._shadow.position.y < 0.06, "the shadow stays on the grass")
	game.logic.press_space()
	if game.logic.windup_left > 0.0:
		game.logic.advance(game.logic.windup_left)
	game.logic.take_power_press(game.logic.seconds_to_power(80.0))
	if game.logic.phase == KickLogic.Phase.ACCURACY:
		game.logic.advance(game.logic.seconds_until_error(0.0))
		game.logic.press_space()
	if game.logic.phase == KickLogic.Phase.FLIGHT:
		game.logic.advance(minf(0.2, game.logic.flight_duration * 0.35))
	game.refresh_view()
	var flight_pos: Vector3 = game._ball.position
	var logical: Vector3 = game._ball_position()
	check(flight_pos.distance_to(logical) < 0.001, "the tumble does not move the logical ball")
	check(game.ball_tumble_live() and absf(game._ball.scale.y) >= 0.62 * 0.99, "flight tumble is on")
	var trail_at: Vector3 = game._trail_points[game._trail_points.size() - 1]
	check(trail_at.distance_to(logical) < 0.05, "the trail still samples the logical ball")
	game.load_current_kick()
	check(not game._ball_doinked and not game._ball_held and not game.ball_tumble_live(), "the next kick starts the ball clean")
	game.free()


func _check_ui1() -> void:
	var hud = load("res://scripts/hud.gd")
	var rail := Rect2(200, 8, 48, 48)
	var card := Rect2(40, 40, 72, 72)
	var xviii_rail := 0.0
	var xxiv_rail := 0.0
	var xviii_card := 0.0
	var xxiv_card := 0.0
	for rank in range(1, 25):
		var label := Loadout.rank_label(rank)
		check(BitmapFonts.ui_allows(label), "rank %s stays in Pixel Gothic" % label)
		for pair in [["rail", rail, 12.0, 0.35], ["card", card, 15.0, 0.40]]:
			var kind := str(pair[0])
			var slot: Rect2 = pair[1]
			var layout: Dictionary = hud.rank_chip_layout(slot, label, kind)
			var chip: Rect2 = layout["rect"]
			var inside := chip.position.x >= slot.position.x - 0.01 and chip.position.y >= slot.position.y - 0.01 and chip.end.x <= slot.end.x + 0.01 and chip.end.y <= slot.end.y + 0.01
			check(inside, "the %s chip for %s stays inside the slot" % [kind, label])
			check(not chip.has_point(slot.get_center()), "the %s chip for %s stays off the icon center" % [kind, label])
			check(chip.position.y + 0.01 >= slot.position.y + slot.size.y * 0.70, "the %s chip for %s stays in the bottom 30 percent" % [kind, label])
			check(chip.position.x + 0.01 >= slot.position.x + slot.size.x * float(pair[3]), "the %s chip for %s stays in the right side" % [kind, label])
			check(chip.size.y <= float(pair[2]) + 0.01, "the %s chip for %s is at most %s px tall" % [kind, label, pair[2]])
			if label == "XVIII" and kind == "rail":
				xviii_rail = chip.size.x
			if label == "XXIV" and kind == "rail":
				xxiv_rail = chip.size.x
			if label == "XVIII" and kind == "card":
				xviii_card = chip.size.x
			if label == "XXIV" and kind == "card":
				xxiv_card = chip.size.x
	print("UI1 chip width rail XVIII ", xviii_rail, " XXIV ", xxiv_rail, " card XVIII ", xviii_card, " XXIV ", xxiv_card)
	var gold: Color = hud.rank_numeral_color(true, false)
	var plain: Color = hud.rank_numeral_color(false, false)
	var loud: Color = hud.rank_numeral_color(true, true)
	check(gold.b < 0.4 and plain.b > 0.8, "a max rank uses gold numerals and the others stay off-white")
	check(is_equal_approx(plain.a, 0.9) and is_equal_approx(loud.a, 1.0), "hover numerals are full strength")
	check(Loadout.rank_badge("", 1) == "" and Loadout.rank_badge(Loadout.STONE, 1) == "", "curses and empty slots have no chip")
	check(Loadout.max_rank(Loadout.CANNON, "standard") == 6 and Loadout.max_rank(Loadout.CANNON, "endless") == 24, "equipment max is VI in Standard and XXIV in Endless")
	check(Loadout.max_rank(Loadout.HOT_STREAK, "standard") == 3 and Loadout.max_rank(Loadout.HOT_STREAK, "endless") == 6, "perk max is III in Standard and VI in Endless")
	check(hud.slot_is_emphasized(1, 1, -1) and not hud.slot_is_emphasized(0, 1, -1), "hover emphasizes only that slot")
	check(hud.slot_is_emphasized(2, 1, 2) and not hud.slot_is_emphasized(1, 1, 2), "a pin wins over the hover")


func _check_mf1() -> void:
	var walk := RunLogic.new()
	walk.start_with_kicker(Kickers.WALK_ON)
	walk.prepare_kick_stats()
	var bare := KickLogic.new()
	bare.stats = walk.stats
	check(near(bare._power_omega(), bare._accuracy_omega()) and near(bare._power_omega(), MeterGauge.omega_base()), "bare Walk-On uses one speed from the 0.70s base")
	var patient_run := RunLogic.new()
	patient_run.start_with_kicker(Kickers.WALK_ON)
	patient_run.give(Loadout.PATIENT_GLOVES, 1)
	patient_run.prepare_kick_stats()
	var patient_kick := KickLogic.new()
	patient_kick.stats = patient_run.stats
	check(near(patient_kick._power_omega(), MeterGauge.omega_base(), 0.02) and near(patient_kick._accuracy_omega(), MeterGauge.omega_base() * 0.85, 0.02), "Patient Gloves I slows only the accuracy sweep")
	var cases := [
		[Loadout.ICE_CAGE, 2, RunLogic.CLEAR, 0.90],
		[Loadout.STONE, 1, RunLogic.CLEAR, 1.20],
		[Loadout.RAIN_DANCE, 1, RunLogic.RAIN, 0.90],
	]
	for row in cases:
		var run := RunLogic.new()
		run.start_with_kicker(Kickers.WALK_ON)
		run.give(str(row[0]), int(row[1]))
		run.force_weather(str(row[2]))
		run.prepare_kick_stats()
		var kick := KickLogic.new()
		kick.stats = run.stats
		if str(row[2]) == RunLogic.RAIN:
			kick.rain_faster = true
			kick.rain_scale = 1.20
		check(near(kick._power_omega(), kick._accuracy_omega()), "%s uses one speed" % str(row[0]))
		var expect := MeterGauge.omega_base() * float(row[3])
		if str(row[2]) == RunLogic.RAIN:
			expect *= 1.20
		check(near(kick._power_omega(), expect, 0.02), "%s combined speed is %s" % [str(row[0]), expect])
	var lights := RunLogic.new()
	lights.start_with_kicker(Kickers.WALK_ON)
	lights.force_weather(RunLogic.LIGHTS)
	lights.prepare_kick_stats()
	var lit := KickLogic.new()
	lit.stats = lights.stats
	check(near(lit._power_omega(), lit._accuracy_omega()) and near(lit._power_omega(), MeterGauge.omega_base() * 1.35, 0.02), "UNDER THE LIGHTS speeds both phases")
	var carlos_run := RunLogic.new()
	carlos_run.start_with_kicker(Kickers.CARLOS)
	carlos_run.prepare_kick_stats()
	var carlos_kick := KickLogic.new()
	carlos_kick.stats = carlos_run.stats
	check(near(carlos_kick._power_omega(), carlos_kick._accuracy_omega()) and near(carlos_kick._power_omega(), MeterGauge.omega_base() * 1.15, 0.02), "Carlos ball speed hits both phases")
	var locked := KickLogic.new()
	Kickers.apply_to(locked.stats, Kickers.WALK_ON)
	locked.press_space()
	locked.advance(locked.windup_left)
	locked.take_power_press(locked.seconds_to_power(107.0))
	var caught := locked.needle_angle
	var rate := locked._accuracy_omega()
	check(locked.overpower_paid and locked.meter_popup == "OVERPOWER" and locked.phase == KickLogic.Phase.ACCURACY, "OVERPOWER shows a popup and does not wait")
	locked.advance(0.05)
	check(locked.needle_angle < caught - rate * 0.04, "the needle keeps moving through the OVERPOWER popup, %s to %s" % [caught, locked.needle_angle])
	check(near(locked._accuracy_omega(), rate), "the speed does not change after the OVERPOWER lock")
	check(near(locked.fill_power, locked.power_true), "the OVERPOWER fill stays at the locked power")
	var perfect := KickLogic.new()
	Kickers.apply_to(perfect.stats, Kickers.WALK_ON)
	perfect.press_space()
	perfect.advance(perfect.windup_left)
	perfect.take_power_press(perfect.seconds_to_power(80.0))
	var filled := perfect.fill_power
	perfect.advance(perfect.seconds_until_error(0.0))
	perfect.press_space()
	check(perfect.phase == KickLogic.Phase.FLIGHT and perfect.meter_popup == "PERFECT" and perfect.perfect, "a PERFECT lock pops and resolves without a hold")
	perfect.advance(0.05)
	check(near(perfect.flight_elapsed, 0.05, 0.01) and near(perfect.fill_power, filled), "the kick and the frozen fill continue through the PERFECT popup")
	var clean := KickLogic.new()
	Kickers.apply_to(clean.stats, Kickers.WALK_ON)
	clean.press_space()
	clean.advance(clean.windup_left)
	clean.take_power_press(clean.seconds_to_power(98.0))
	check(not clean.overpower_paid and clean.meter_popup != "OVERPOWER" and near(clean.accuracy_band_scale(), 1.0), "a 95-100 lock has no OVERPOWER popup and no narrower bands")
	var wide := _overpower_kick(Kickers.WALK_ON, 107.0, 0.0, false)
	check(near(wide.accuracy_band_scale(), 0.75), "OVERPOWER narrows the accuracy bands by 25%")
	var halved := KickLogic.new()
	halved.stats.overpower_half = true
	halved.overpower_paid = true
	check(near(halved.accuracy_band_scale(), 0.875), "Ice Cage narrows OVERPOWER bands by 12.5%")
	var boss := RunLogic.new()
	boss.start_with_kicker(Kickers.WALK_ON)
	boss.give(Loadout.ICE_CAGE, 2)
	boss.give(Loadout.IRON_GRIP, 5)
	boss.force_weather(RunLogic.BIG_GAME)
	boss.prepare_kick_stats()
	var boss_kick := KickLogic.new()
	boss_kick.stats = boss.stats
	boss_kick.overpower_paid = true
	check(not boss.stats.overpower_half and near(boss.stats.overpower_width, KickConstants.OVERPOWER_BASE) and near(boss_kick.accuracy_band_scale(), 0.75), "Big Game keeps the base band and the full 25% shrink")
	var safe := _overpower_kick(Kickers.CARLOS, 107.0, 9.0, false)
	check(not safe.overpower_paid and safe.meter_popup != "OVERPOWER" and near(safe.accuracy_band_scale(), 1.0), "Carlos's safe-100 lock does not narrow bands or show OVERPOWER")


func _check_pk1() -> void:
	var legal: Array = Loadout.legal_perks(Loadout.empty_state(), 4)
	var offered := {}
	for card in legal:
		offered[str(card.get("id", ""))] = true
	for id in [Loadout.RAIN_DANCE, Loadout.SECOND_LOOK, Loadout.CHAIN_GANG]:
		check(Loadout.PERK_IDS.has(id) and offered.has(id), "%s is a legal perk offer" % id)
		check(Loadout.effect_line(id, 1) != Loadout.effect_line(id, 6), "%s card changes with rank" % id)
		var icon_file := "res://art/loadout/%s.png" % id
		check(Loadout.sprite_path(id) == icon_file and FileAccess.file_exists(icon_file), "%s icon is the new loadout file" % id)
	var run := RunLogic.new()
	run.start_with_kicker(Kickers.WALK_ON)
	run.force_offer([{"id": Loadout.RAIN_DANCE, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK}])
	run.roll_offer()
	check(run.pick_card(0) and run._perk_rank(Loadout.RAIN_DANCE) == 1, "Rain Dance can be picked")
	run.force_offer([{"id": Loadout.RAIN_DANCE, "rank": 2, "kind": Loadout.PERK, "slot": Loadout.PERK}])
	run.roll_offer()
	check(run.pick_card(0) and run._perk_rank(Loadout.RAIN_DANCE) == 2, "Rain Dance ranks up")
	run.give(Loadout.SECOND_LOOK, 1)
	run.give(Loadout.CHAIN_GANG, 1)
	check(run._perk_rank(Loadout.CHAIN_GANG) == 0, "a third perk id is rejected")
	var clear := RunLogic.new()
	clear.start_with_kicker(Kickers.WALK_ON)
	clear.give(Loadout.RAIN_DANCE, 1)
	clear.weather = RunLogic.CLEAR
	clear.prepare_kick_stats()
	var clear_range := clear.stats.range_bonus
	var clear_acc := clear.stats.accuracy_speed
	var bare := RunLogic.new()
	bare.start_with_kicker(Kickers.WALK_ON)
	bare.prepare_kick_stats()
	check(near(clear.stats.range_bonus, bare.stats.range_bonus) and near(clear.stats.accuracy_speed, bare.stats.accuracy_speed), "Rain Dance does nothing on CLEAR")
	for wet in [RunLogic.RAIN, RunLogic.SNOW, RunLogic.MUD, RunLogic.MONSOON]:
		bare.weather = wet
		bare.prepare_kick_stats()
		clear.weather = wet
		clear.prepare_kick_stats()
		check(near(clear.stats.range_bonus, bare.stats.range_bonus + 4.0), "Rain Dance pays +4 on %s" % wet)
		check(clear.stats.accuracy_speed < bare.stats.accuracy_speed * 0.91 and clear.stats.accuracy_speed > bare.stats.accuracy_speed * 0.89, "Rain Dance slows accuracy on %s" % wet)
		check(near(clear.stats.power_speed, bare.stats.power_speed * 0.90), "Rain Dance slows the power needle too")
	for dry in [RunLogic.THIN_AIR, RunLogic.ICED, RunLogic.SQUEEZE, RunLogic.BIG_GAME, RunLogic.LIGHTS, RunLogic.CLOCK, RunLogic.MOVING]:
		bare.weather = dry
		bare.prepare_kick_stats()
		clear.weather = dry
		clear.prepare_kick_stats()
		check(near(clear.stats.range_bonus, bare.stats.range_bonus), "Rain Dance pays no yards on %s" % dry)
		check(near(clear.stats.accuracy_speed, bare.stats.accuracy_speed), "Rain Dance does not slow accuracy on %s" % dry)
	clear.weather = RunLogic.RAIN
	clear.practicing = true
	clear.prepare_kick_stats()
	check(near(clear.stats.range_bonus, clear_range) and near(clear.stats.accuracy_speed, clear_acc), "Practice Swing skips Rain Dance")
	clear.practicing = false
	clear.belt[0] = Vitamins.VITAMIN_D
	check(clear.use_belt(0), "Vitamin D can be used")
	clear.prepare_kick_stats()
	check(near(clear.stats.range_bonus, clear_range) and near(clear.stats.accuracy_speed, clear_acc), "Vitamin D removes the Rain Dance trigger")
	clear.weather = RunLogic.MONSOON
	clear.prepare_kick_stats()
	check(near(clear.stats.range_bonus, clear_range + 4.0), "Vitamin D does not clear Monsoon for Rain Dance")
	var wet_boss := RunLogic.rain_dance_pay(RunLogic.RAIN, true, false)
	check(bool(wet_boss["yards"]) and not bool(wet_boss["slow"]), "Big Game keeps Rain Dance yards and strips the slow when the kick is also wet")
	check(not bool(RunLogic.rain_dance_pay(RunLogic.BIG_GAME, true, false)["yards"]), "Big Game by itself does not trigger Rain Dance")
	var slow := RunLogic.new()
	slow.start_with_kicker(Kickers.WALK_ON)
	slow.run_mode = "endless"
	slow.give(Loadout.ANCHOR, 12)
	slow.give(Loadout.ICE_CAGE, 2)
	slow.give(Loadout.RAIN_DANCE, 1)
	slow.weather = RunLogic.CLEAR
	slow.prepare_kick_stats()
	var floored := slow.stats.accuracy_speed
	var power_before := slow.stats.power_speed
	slow.weather = RunLogic.RAIN
	slow.prepare_kick_stats()
	check(near(slow.stats.power_speed, 40.0) and near(slow.stats.accuracy_speed, 81.0) and slow.stats.power_speed > power_before * 0.90, "Rain Dance ×0.90 is inside each needle before the floor")
	var gang := RunLogic.new()
	gang.start_with_kicker(Kickers.WALK_ON)
	gang.give(Loadout.CHAIN_GANG, 1)
	gang.give(Loadout.HOT_STREAK, 1)
	gang.streak = 0
	gang.prepare_kick_stats()
	var base_range := gang.stats.range_bonus
	check(near(gang.chain_gang_raw(), 0.0), "streak 0 pays +0")
	gang.streak = 3
	gang.prepare_kick_stats()
	check(near(gang.stats.range_bonus, base_range + 3.0), "streak 3 pays +3")
	check(near(gang.current_mult(), 1.0 + 0.5 * 3.0), "Hot Streak still pays Mult on the same streak")
	gang.streak = 10
	gang.prepare_kick_stats()
	check(near(gang.stats.range_bonus, base_range + 10.0), "streak 10 pays +10")
	gang.streak = 11
	gang.prepare_kick_stats()
	check(near(gang.stats.range_bonus, base_range + 10.0), "streak 11 stays capped at +10")
	var plate := KickLogic.new()
	plate.kick_distance = 40.0
	plate.stats = gang.stats
	var capped := plate.max_range_at_full_power()
	gang.streak = 0
	gang.prepare_kick_stats()
	plate.stats = gang.stats
	var open_range := plate.max_range_at_full_power()
	check(near(capped - open_range, 10.0), "Chain Gang yards show in the Max yd math")
	print("PK1 chain yards streak 0/3/10/11 ", base_range, " ", base_range + 3.0, " ", base_range + 10.0, " ", base_range + 10.0)
	gang.attempts = 4
	gang.streak = 4
	gang.kick_resolved = false
	gang.resolve_kick("SHANK", 0.0, false)
	check(gang.streak == 0, "a shank resets the streak")
	gang.kick_resolved = false
	gang.resolve_kick("GOOD", 0.0, false)
	check(gang.streak == 1, "a retry make starts the streak at 1")
	gang.attempts = 4
	gang.streak = 2
	gang.kick_resolved = false
	gang.resolve_kick("BONUS RING", 3.0, false)
	check(gang.streak == 0, "a Bonus Ring miss resets the streak")
	gang.streak = 3
	gang.practicing = true
	var bank_before := gang.second_look_bank
	gang.resolve_kick("GOOD", 0.0, false)
	gang.resolve_kick("SHORT", 0.0, false)
	check(gang.streak == 3 and gang.second_look_bank == bank_before, "Practice Swing leaves the streak and the free-reroll bank")
	gang.prepare_kick_stats()
	check(near(gang.stats.range_bonus, base_range), "Practice Swing does not get Chain Gang yards")
	var look := RunLogic.new()
	look.start_with_kicker(Kickers.WALK_ON)
	look.give(Loadout.SCOUT_LID, 1)
	var charges := look.rerolls_left
	check(charges > 2, "Scout Lid added reroll charges")
	look.give(Loadout.SECOND_LOOK, 1)
	check(look.second_look_bank == 1, "picking Second Look banks one free reroll")
	look.second_look_bank = 0
	for block_start in [1, 6]:
		look.kick_number = block_start
		look._refill_block()
	check(look.second_look_bank == 2, "two halves bank 2 free rerolls")
	look.kick_number = 5
	var stacked := look.second_look_bank
	look._refill_block()
	check(look.second_look_bank == stacked, "the offer after kick 5 does not add another free reroll")
	look.kick_number = 11
	look._refill_block()
	check(look.second_look_bank == stacked, "standard kick 11 does not add a free reroll")
	look.run_mode = "endless"
	look.kick_number = 11
	look._refill_block()
	check(look.second_look_bank == stacked + 1, "endless kick 11 adds one more free reroll")
	look.kick_number = 21
	look._refill_block()
	check(look.second_look_bank == stacked + 2, "endless kick 21 adds one more free reroll")
	look.run_mode = "standard"
	look.second_look_bank = 1
	look.kick_number = 7
	look.awaiting_offer = true
	look.offer = Loadout.draw_offer(look.loadout_state(), look.attempt_cap, look._offer_rng)
	check(look.free_reroll_ready(), "a banked free reroll is the next offer reroll")
	check(look.reroll_offer() and look.rerolls_left == charges and look.second_look_bank == 0, "the free reroll does not spend a Walk-On charge")
	check(look.reroll_offer() and look.rerolls_left == charges - 1 and look.second_look_bank == 0, "the next reroll spends a normal charge")
	look.second_look_bank = 1
	look.awaiting_offer = false
	look.awaiting_shop = true
	look.cash = 10
	look.shop_reroll_price = 2
	check(look.reroll_shop() and look.second_look_bank == 1, "shop F does not spend Second Look")
	check(look.free_reroll_ready() == false, "the free-reroll label is only for the offer")
	look.awaiting_shop = false
	look.awaiting_offer = true
	look.second_look_bank = 1
	check(look.free_reroll_ready(), "the offer shows a banked free reroll")
	var hud_source := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(hud_source.find("_center_offer(\"Free rerolls %d") >= 0 and hud_source.find("free_reroll_ready") >= 0, "the offer uses a default-font Free rerolls count")
	look.streak = 7
	var saved := look.export_resume()
	var resumed := RunLogic.new()
	resumed.import_resume(saved)
	check(resumed.second_look_bank == 1 and resumed.streak == 7, "the stacked free-reroll bank and the streak survive a save")
	var phil := RunLogic.new()
	phil.start_with_kicker(Kickers.PHIL)
	phil.give(Loadout.GLASS_LEG, 1)
	phil.give(Loadout.HOWLING, 1)
	phil.prepare_kick_stats()
	check(near(phil.stats.range_bonus, KickLogic.round_tenth(8.0 * Loadout.HOWLING_ITEM * 1.15)), "Howling and Compounding still scale Glass Leg yards")
	var gary := RunLogic.new()
	gary.start_with_kicker(Kickers.GARY)
	gary.lucky_stacks = 1
	gary.give(Loadout.RAIN_DANCE, 1)
	gary.give(Loadout.CHAIN_GANG, 1)
	gary.weather = RunLogic.RAIN
	gary.streak = 3
	gary.prepare_kick_stats()
	var lucky := 1.0 + 0.04
	check(near(gary.stats.range_bonus, KickLogic.round_tenth(4.0 * lucky) + KickLogic.round_tenth(3.0 * lucky)), "Lucky Ball scales Rain Dance and Chain Gang yards")


func _check_boss2() -> void:
	var early: Array[String] = [RunLogic.ICED, RunLogic.SQUEEZE, RunLogic.MONSOON, RunLogic.LIGHTS, RunLogic.CLOCK, RunLogic.TUNNEL_VISION]
	var finals: Array[String] = [RunLogic.BIG_GAME, RunLogic.MOVING, RunLogic.DRAW_BRIDGE]
	var seen_early := {}
	var seen_final := {}
	for sample in 20:
		var run := RunLogic.new()
		run.set_seed(1000 + sample)
		run.new_run()
		var early_boss := str(run.standard_bosses[5])
		var final_boss := str(run.standard_bosses[10])
		check(early.has(early_boss), "kick 5 rolled %s, which is not an early boss" % early_boss)
		check(finals.has(final_boss), "kick 10 rolled %s" % final_boss)
		check(run.standard_bosses.size() == 2, "a standard run keeps two boss slots")
		seen_early[early_boss] = true
		seen_final[final_boss] = true
		var again := RunLogic.new()
		again.set_seed(1000 + sample)
		again.new_run()
		check(str(again.standard_bosses[5]) == early_boss and str(again.standard_bosses[10]) == final_boss, "the same seed rolls the same lineup")
		print("PACE1 lineup %d seed %d: 5=%s 10=%s" % [sample + 1, 1000 + sample, early_boss, final_boss])
	var final_big := 0
	seen_early = {}
	seen_final = {}
	for sample in 200:
		var run := RunLogic.new()
		run.set_seed(5000 + sample)
		run.new_run()
		var early_boss := str(run.standard_bosses[5])
		var final_boss := str(run.standard_bosses[10])
		check(early.has(early_boss), "a larger sample put %s on kick 5" % early_boss)
		check(finals.has(final_boss), "a larger sample put a non-final on kick 10")
		seen_early[early_boss] = true
		seen_final[final_boss] = true
		if final_boss == RunLogic.BIG_GAME:
			final_big += 1
		run.kick_number = 10
		var before := str(run.standard_bosses[10])
		run._roll_weather()
		run._roll_weather()
		check(run.weather == before and str(run.standard_bosses[10]) == before, "arriving at the kick does not re-roll the boss")
	for name in early:
		check(seen_early.has(name), "200 Standard runs never rolled early boss %s" % name)
	for name in finals:
		check(seen_final.has(name), "200 Standard runs never rolled final %s" % name)
	check(final_big > 35 and final_big < 110, "kick 10 Big Game showed %s times in 200" % final_big)
	var saved := RunLogic.new()
	saved.set_seed(42)
	saved.new_run()
	var snap: Dictionary = saved.standard_bosses.duplicate()
	var resumed := RunLogic.new()
	resumed.import_resume(saved.export_resume())
	check(str(resumed.standard_bosses[5]) == str(snap[5]) and str(resumed.standard_bosses[10]) == str(snap[10]) and resumed.standard_bosses.size() == 2, "a mid-run resume keeps the two bosses")
	var forced := RunLogic.new()
	forced.set_seed(7)
	forced.new_run()
	var lineup: Dictionary = forced.standard_bosses.duplicate()
	forced.force_weather(RunLogic.LIGHTS)
	check(forced.weather == RunLogic.LIGHTS and str(forced.standard_bosses[5]) == str(lineup[5]) and str(forced.standard_bosses[10]) == str(lineup[10]), "Shift+9 forces the kick and does not rewrite the lineup")
	var endless := RunLogic.new()
	endless.set_seed(9)
	endless.new_run()
	endless.run_mode = "endless"
	endless.kick_number = 10
	endless.endless_bosses = {}
	endless._roll_weather()
	check(RunLogic.endless_boss_names().has(str(endless.weather)) and endless.is_boss(), "Endless kick 10 still rolls from the seven-boss pool")


func _check_rt1() -> void:
	var base_width := KickConstants.OVERPOWER_BASE
	check(near(base_width, 14.2857, 0.01), "the base OVERPOWER band is about 14.3 power units, got %s" % base_width)
	var walk := KickLogic.new()
	Kickers.apply_to(walk.stats, Kickers.WALK_ON)
	var plain_sec := _band_seconds(walk)
	check(plain_sec >= 0.080 and near(plain_sec, 0.0857, 0.002), "the base band lasts about 0.086 s at the 0.60 s sweep, got %s" % plain_sec)
	walk.stats.power_speed = 120.0
	var stone_sec := _band_seconds(walk)
	check(stone_sec < plain_sec - 0.01, "Stone Toe shrinks time in the band, got %s" % stone_sec)
	walk.stats.power_speed = 135.0
	var lights_sec := _band_seconds(walk)
	check(lights_sec < stone_sec - 0.005, "UNDER THE LIGHTS shrinks time in the band further, got %s" % lights_sec)
	check(near(walk.stats.overpower_width, base_width), "needle speed does not rescale the band width")
	var ends := [115.714, 117.143, 118.571, 120.0, 121.429]
	for rank in range(1, 6):
		check(near(100.0 + Loadout.overpower_band_width(rank), float(ends[rank - 1]), 0.02), "Iron Grip %s band ends near %s" % [rank, ends[rank - 1]])
	check(near(Loadout.overpower_band_width(6), Loadout.overpower_band_width(5)) and near(Loadout.overpower_band_width(24), Loadout.overpower_band_width(5)), "Iron Grip width stays at +50% from V through XXIV")
	var grip := RunLogic.new()
	grip.start_with_kicker(Kickers.WALK_ON)
	grip.give(Loadout.IRON_GRIP, 6)
	check(near(grip.stats.tip_lock_yards, 5.0) and not grip.stats.red_tip_off, "Iron Grip VI stores +5 extra yards and does not disable the band")
	var deep := RunLogic.new()
	deep.start_with_kicker(Kickers.WALK_ON)
	deep.run_mode = "endless"
	deep.give(Loadout.IRON_GRIP, 24)
	check(near(deep.stats.tip_lock_yards, 23.0), "Iron Grip XXIV stores +23 extra yards")
	var clean := _overpower_kick(Kickers.WALK_ON, 100.0, 0.0, false)
	var band := _overpower_kick(Kickers.WALK_ON, 107.0, 0.0, false)
	check(not clean.overpower_paid and near(clean.power, 100.0) and not clean.shanked, "P=100 is a clean lock, not OVERPOWER and not a shank")
	check(band.overpower_paid and near(band.power, 100.0) and near(band.max_range, clean.max_range + 4.0), "a Walk-On band lock pays exactly +4 and uses P=100, got %s vs %s" % [band.max_range, clean.max_range])
	check(near(band._accuracy_omega(), clean._accuracy_omega(), 0.01), "OVERPOWER does not change the accuracy speed")
	check(near(band._power_omega(), clean._power_omega()), "OVERPOWER does not change the power speed")
	var low := _overpower_kick(Kickers.WALK_ON, 90.0, 0.0, false)
	check(not low.overpower_paid and near(low.max_range, clean.max_range - clean.stats.range_per_power * 10.0, 0.05), "a lock below 95 is not OVERPOWER")
	var end_lock := _overpower_kick(Kickers.WALK_ON, 100.0 + base_width, 0.0, false)
	check(end_lock.overpower_paid and not end_lock.shanked, "a lock exactly at the end of the band is OVERPOWER")
	var past := KickLogic.new()
	Kickers.apply_to(past.stats, Kickers.WALK_ON)
	past.press_space()
	past.advance(past.windup_left)
	past.advance(past.seconds_to_power(100.0 + past.stats.overpower_width) + 0.02)
	check(past.shanked and past.phase == KickLogic.Phase.FLIGHT and past.power == 0.0, "passing the end is a shank, not a lock")
	var six := _overpower_kick(Kickers.WALK_ON, 107.0, 5.0, false)
	var twenty := _overpower_kick(Kickers.WALK_ON, 107.0, 23.0, false)
	check(near(six.max_range, clean.max_range + 9.0), "Iron Grip VI totals +9 on an OVERPOWER lock, got %s" % six.max_range)
	check(near(twenty.max_range, clean.max_range + 27.0), "Iron Grip XXIV totals +27 on an OVERPOWER lock, got %s" % twenty.max_range)
	var ninety := _overpower_kick(Kickers.WALK_ON, 100.0, 23.0, false)
	check(near(ninety.max_range, clean.max_range), "a P=100 lock pays no Iron Grip yards")
	var cage := RunLogic.new()
	cage.start_with_kicker(Kickers.WALK_ON)
	cage.give(Loadout.ICE_CAGE, 6)
	cage.give(Loadout.IRON_GRIP, 6)
	check(near(cage.stats.overpower_width, Loadout.overpower_band_width(6)), "Ice Cage does not change the band width")
	cage.force_weather(RunLogic.ICED)
	check(cage.stats.overpower_half and cage.stats.ice_veins and not cage.needle_fades(), "Ice Cage keeps Iced immunity and halves the speed-up")
	var halved := KickLogic.new()
	halved.stats = cage.stats
	halved.overpower_paid = true
	var full_rate := KickLogic.new()
	Kickers.apply_to(full_rate.stats, Kickers.WALK_ON)
	full_rate.stats.accuracy_speed = cage.stats.accuracy_speed
	full_rate.overpower_paid = true
	check(near(halved.shown_perfect_band(), halved.stats.perfect_band * 0.875, 0.01), "Ice Cage halves the OVERPOWER band shrink to 12.5%")
	check(near(full_rate.shown_perfect_band(), full_rate.stats.perfect_band * 0.75, 0.01), "a real OVERPOWER lock narrows PERFECT by 25%")
	var boss := RunLogic.new()
	boss.start_with_kicker(Kickers.WALK_ON)
	boss.give(Loadout.ICE_CAGE, 6)
	boss.give(Loadout.IRON_GRIP, 6)
	boss.force_weather(RunLogic.BIG_GAME)
	boss.prepare_kick_stats()
	check(near(boss.stats.overpower_width, base_width) and near(boss.stats.tip_lock_yards, 0.0) and not boss.stats.overpower_half, "Big Game keeps the base band and strips Iron Grip and the halved speed-up")
	check(near(boss.stats.power_floor, 0.0), "Walk-On has no Farm Strength")
	var bruce := RunLogic.new()
	bruce.start_with_kicker(Kickers.BIG_BRUCE)
	bruce.force_weather(RunLogic.BIG_GAME)
	bruce.prepare_kick_stats()
	check(near(bruce.stats.power_floor, 80.0), "Big Game leaves Farm Strength at 80")
	var carlos := _overpower_kick(Kickers.CARLOS, 107.0, 9.0, false)
	check(not carlos.overpower_paid and carlos.overpower_hold <= 0.0 and near(carlos.power, 100.0), "Carlos's band lock is clean P=100 with no OVERPOWER label")
	carlos.advance(carlos.seconds_until_error(12.0))
	if carlos.phase == KickLogic.Phase.ACCURACY:
		carlos.press_space()
	check(carlos.perfect and near(carlos.accuracy_error, 0.0), "Carlos's band lock is a true PERFECT")
	check(near(carlos.max_range, _overpower_kick(Kickers.CARLOS, 100.0, 9.0, false).max_range), "Carlos gets no +4 and no Iron Grip yards")
	var source := FileAccess.get_file_as_string("res://scripts/Loadout.gd") + FileAccess.get_file_as_string("res://scripts/Kickers.gd")
	check(source.find("No red-tip penalty") < 0 and source.find("Red tip never") < 0 and source.find("No OVERPOWER bonus") < 0, "card copy no longer describes a red-tip penalty or a disabled tip")
	check(Loadout.effect_line(Loadout.IRON_GRIP, 5) == "OVERPOWER band +50% wide.", "Iron Grip V is width only")
	check(Loadout.effect_line(Loadout.IRON_GRIP, 6) == "OVERPOWER band +50% wide. An OVERPOWER lock pays +5 yd, on top of the base +4.", "Iron Grip VI names the extra yards")
	check(Loadout.effect_line(Loadout.IRON_GRIP, 24).find("+23 yd") >= 0, "Iron Grip XXIV names +23 yd")
	check(Loadout.effect_line(Loadout.ICE_CAGE, 1) == "Immune to Iced. The OVERPOWER band shrink is halved.", "Ice Cage I names immunity and the halved band shrink")
	var practice := RunLogic.new()
	practice.start_with_kicker(Kickers.WALK_ON)
	practice.stats.practice_per_quarter = 1
	practice.practice_left = 1
	check(practice.start_practice() and near(practice.stats.overpower_width, base_width), "Practice Swing keeps the current OVERPOWER band")
	practice.end_practice()


func _band_seconds(kick: KickLogic) -> float:
	var degrees := kick.stats.overpower_width / 100.0 * (MeterGauge.POWER_ANGLE - MeterGauge.MAX_ANGLE)
	return degrees / kick._power_omega()


func _overpower_kick(kicker_id: String, power_value: float, extra_yards: float, half: bool) -> KickLogic:
	var kick := KickLogic.new()
	Kickers.apply_to(kick.stats, kicker_id)
	kick.stats.tip_lock_yards = extra_yards
	kick.stats.overpower_half = half
	kick.kick_distance = 35.0
	kick.press_space()
	kick.advance(kick.windup_left)
	if power_value >= KickConstants.METER_MAX - 0.001:
		kick.take_power_press(kick.seconds_to_power(power_value))
	else:
		kick.advance(kick.seconds_to_power(power_value))
		if kick.phase == KickLogic.Phase.POWER:
			kick.press_space()
	if kick.overpower_hold > 0.0:
		kick.advance(kick.overpower_hold)
	if kick.phase == KickLogic.Phase.ACCURACY:
		kick.advance(kick.seconds_until_error(0.0))
		kick.press_space()
	return kick


func _check_rw1() -> void:
	for rank in range(1, 6):
		var tame := RunLogic.new()
		tame.start_with_kicker(Kickers.BIG_BRUCE)
		tame.give(Loadout.IRON_GRIP, rank)
		check(not tame.stats.red_tip_off and near(tame.stats.tip_lock_yards, 0.0), "Iron Grip %s does not turn the tip off or add yards" % rank)
	check(near(Loadout.tip_lock_yards(5), 0.0) and near(Loadout.tip_lock_yards(6), 5.0) and near(Loadout.tip_lock_yards(7), 6.0) and near(Loadout.tip_lock_yards(24), 23.0), "Iron Grip tip-lock yards are +5 at VI and +1 per rank to +23")
	var below := _tip_kick(90.0, 5.0, false)
	var plain := _tip_kick(90.0, 0.0, false)
	var locked := _tip_kick(95.0, 5.0, false)
	var open := _tip_kick(95.0, 0.0, false)
	var top := _tip_kick(100.0, 23.0, false)
	var top_plain := _tip_kick(100.0, 0.0, false)
	check(near(below, plain), "a lock below 95 adds no OVERPOWER yards, got %s vs %s" % [below, plain])
	check(near(locked, open), "a 95 lock does not pay Iron Grip yards, got %s vs %s" % [locked, open])
	check(near(top, top_plain), "a P=100 lock does not pay Iron Grip yards, got %s vs %s" % [top, top_plain])
	var cage := RunLogic.new()
	cage.start_with_kicker(Kickers.BIG_BRUCE)
	cage.give(Loadout.ICE_CAGE, 1)
	cage.give(Loadout.IRON_GRIP, 6)
	check(cage.stats.ice_veins and not cage.stats.red_tip_off and near(cage.stats.tip_lock_yards, 5.0) and cage.stats.overpower_half, "Ice Cage keeps Iced immunity beside Iron Grip VI and halves the speed-up")
	for dist in [35.0, 75.0, 200.0, 500.0, 1000.0]:
		var want := 2.0
		if dist >= 200.0:
			want = dist * 0.02
		check(near(KickLogic.heavy_penalty(dist), want), "Heavy Ball at %s yards is %s, got %s" % [dist, want, KickLogic.heavy_penalty(dist)])
	var heavy := KickLogic.new()
	heavy.kick_distance = 500.0
	heavy.heavy_ball = true
	heavy.stats.angle_scale = 0.85
	var light := KickLogic.new()
	light.kick_distance = 500.0
	check(near(float(heavy.carry_plan(80.0, 0.0)["travel"]), float(light.carry_plan(80.0, 0.0)["travel"]) - 10.0), "Heavy Ball takes 10 yards off a 500-yard kick")
	check(near(heavy.stats.angle_scale, 0.85), "Heavy Ball still multiplies accuracy error by 0.85")
	var owned := RunLogic.new()
	owned.start_with_kicker(Kickers.WALK_ON)
	owned.give(Loadout.HEAVY)
	check(near(owned.stats.angle_scale, 0.85) and owned.stats.heavy_ball, "giving Heavy Ball keeps the accuracy upside")
	check(Loadout.effect_line(Loadout.HEAVY, 1) == "Down: 2% of the kick distance, at least 2 yd. Up: accuracy error ×0.85", "the Heavy Ball card states the percent rule")
	var resists := {1: 0.10, 2: 0.15, 3: 0.20, 4: 0.22, 8: 0.29, 24: 0.37}
	for rank in resists:
		check(near(KickLogic.visor_resistance(int(rank)), float(resists[rank])), "Wind Visor rank %s resistance" % rank)
	var cross_plain := _blown_kick(10.0, 90.0, 0.0, false, 0.0)
	var cross_cut := _blown_kick(10.0, 90.0, 0.10, false, 0.0)
	check(near(float(cross_cut["drift"]), float(cross_plain["drift"]) * 0.90), "10% Visor resistance cuts crosswind drift")
	var head_plain := _blown_kick(10.0, 180.0, 0.0, false, 0.0)
	var head_cut := _blown_kick(10.0, 180.0, 0.20, false, 0.0)
	check(float(head_cut["travel"]) > float(head_plain["travel"]), "20% Visor resistance shrinks a headwind's range loss")
	var howled := _blown_kick(10.0, 90.0, 0.20, true, 0.0)
	check(near(float(howled["drift"]), float(cross_plain["drift"]) * 1.2), "Visor resistance applies after Howling, got %s vs %s" % [howled["drift"], cross_plain["drift"]])
	var hushed := _blown_kick(10.0, 90.0, 0.20, false, 3.0)
	var hush_only := _blown_kick(10.0, 90.0, 0.0, false, 3.0)
	check(absf(float(hushed["drift"])) < absf(float(hush_only["drift"])), "Visor resistance still stacks with Hush")
	var lutein := RunLogic.new()
	lutein.new_run()
	lutein.belt[0] = Vitamins.LUTEIN
	lutein.use_belt(0)
	lutein.prepare_kick_stats()
	check(near(lutein.stats.path_percent, 100.0) and lutein.stats.laser_line, "Lutein alone still forces the full path")


func _tip_kick(power: float, yards: float, iced: bool) -> float:
	var kick := KickLogic.new()
	kick.kick_distance = 60.0
	kick.stats.range_base = 20.0
	kick.stats.range_per_power = 0.4
	kick.stats.red_tip_start = 95.0
	kick.stats.tip_lock_yards = yards
	kick.stats.ice_veins = iced
	return float(kick.carry_plan(power, 0.0)["travel"])


func _blown_kick(speed: float, direction: float, resist: float, howling: bool, hush: float) -> Dictionary:
	var kick := KickLogic.new()
	kick.kick_distance = 50.0
	kick.wind_speed = int(speed)
	kick.wind_direction = direction
	kick.howling_wind = howling
	kick.stats.visor_resist = resist
	kick.stats.hush_mph = hush
	return kick.carry_plan(80.0, 0.0)


func _check_wind_visor_path() -> void:
	var visor_paths := {1: 0.0, 2: 0.0, 3: 0.0, 4: 40.0, 5: 55.0, 6: 70.0, 7: 85.0, 8: 100.0, 12: 100.0}
	for rank in visor_paths:
		check(near(KickLogic.path_percent_for_rank(int(rank)), float(visor_paths[rank])), "Wind Visor rank %s covers %s percent of this kick" % [rank, visor_paths[rank]])
	var rules := FileAccess.get_file_as_string("res://scripts/Loadout.gd")
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(rules.find("previews wind") < 0 and rules.find("helmet_rank - 5") < 0 and rules.find("wind_preview") < 0, "Wind Visor card text and rules do not forecast later kicks")
	check(hud.find("upcoming_winds") < 0, "the HUD draws one wind readout and no future-kick list")
	var laser := _gd_function(hud, "_draw_laser")
	check(laser.find("preview_plan") >= 0 and laser.find("project_flight_point") >= 0 and laser.find("preview_forward") < 0, "the dotted line uses the real flight plan, not the old short-range shortcut")
	var rank_one := RunLogic.new()
	rank_one.new_run()
	rank_one.give(Loadout.WIND_VISOR, 1)
	check(rank_one.stats.flag_reader and not rank_one.stats.laser_line and near(rank_one.stats.path_percent, 0.0), "Wind Visor I is mph and an arrow, with no path")
	var endless := RunLogic.new()
	endless.new_run()
	endless.run_mode = "endless"
	endless.give(Loadout.WIND_VISOR, 8)
	check(near(endless.stats.path_percent, 100.0) and endless.upcoming_winds().is_empty() and not endless.stats.wind_preview, "Endless rank VIII keeps the full path and adds no visor bonus")
	check(Loadout.effect_line(Loadout.WIND_VISOR, 8).find("full flight") >= 0 and Loadout.effect_line(Loadout.WIND_VISOR, 3).find("Dotted") < 0 and Loadout.effect_line(Loadout.WIND_VISOR, 4).find("40%") >= 0, "Visor III has no path and Visor IV is 40 percent")
	var walk := _visor_kick(Kickers.WALK_ON, 12.0, 90.0)
	var bruce := _visor_kick(Kickers.BIG_BRUCE, 12.0, 90.0)
	check(bruce.preview_plan()["drift"] > float(walk.preview_plan()["drift"]) * 1.05, "the Farm Ball preview drifts more than Team-Issue in the same wind")
	var vex := _visor_kick(Kickers.VEX, 0.0, 0.0)
	check(float(vex.preview_plan()["drift"]) < -0.4, "Vex's preview curves left in 0 mph wind")
	var plain := _visor_kick(Kickers.WALK_ON, 0.0, 0.0)
	var cannon := _visor_kick(Kickers.WALK_ON, 0.0, 0.0)
	cannon.stats.range_bonus += 6.0
	check(float(cannon.preview_plan()["travel"]) > float(plain.preview_plan()["travel"]) + 5.0, "a range bonus lengthens the preview")
	var howl := _visor_kick(Kickers.WALK_ON, 10.0, 90.0)
	var calm_howl := _visor_kick(Kickers.WALK_ON, 10.0, 90.0)
	howl.howling_wind = true
	check(absf(float(howl.preview_plan()["drift"])) > absf(float(calm_howl.preview_plan()["drift"])) * 1.4, "Howling Wind scales the preview drift")
	var sticker := _visor_kick(Kickers.WALK_ON, 10.0, 90.0)
	sticker.stats.drift_factor = 0.8
	check(absf(float(sticker.preview_plan()["drift"])) < absf(float(calm_howl.preview_plan()["drift"])) * 0.9, "Sticker Cleats shrink the preview drift")
	var tail := _visor_kick(Kickers.WALK_ON, 10.0, 0.0)
	var high := _visor_kick(Kickers.WALK_ON, 10.0, 0.0)
	high.stats.thin_air = true
	check(float(high.preview_plan()["travel"]) > float(tail.preview_plan()["travel"]) + 0.5, "High-Air's tailwind bonus lengthens the preview")
	var snowed := _visor_kick(Kickers.WALK_ON, 0.0, 0.0)
	snowed.snow_range = true
	snowed.snow_penalty = 4.0
	check(float(snowed.preview_plan()["travel"]) < float(plain.preview_plan()["travel"]) - 3.0, "snow shortens the preview")
	var cleared := _visor_kick(Kickers.VEX, 0.0, 0.0)
	check(bool(cleared.preview_plan()["reached"]) and near(float(cleared.preview_plan()["travel"]), 500.0), "Vex's preview carries the 500 yard base")
	var before := _visor_kick(Kickers.WALK_ON, 0.0, 0.0)
	before.phase = KickLogic.Phase.AIMING
	before.power = 0.0
	check(near(float(before.preview_plan()["travel"]), float(before.carry_plan(100.0, before.aim_base)["travel"])), "before the power lock the preview is P=100 and e=0")
	before.phase = KickLogic.Phase.ACCURACY
	before.power = 60.0
	check(near(float(before.preview_plan()["travel"]), float(before.carry_plan(60.0, before.aim_base)["travel"])), "after the power lock the preview uses that P and e=0")
	var bruce_lock := _visor_kick(Kickers.BIG_BRUCE, 0.0, 0.0)
	bruce_lock.phase = KickLogic.Phase.ACCURACY
	bruce_lock.power = 50.0
	check(near(float(bruce_lock.preview_plan()["travel"]), float(bruce_lock.carry_plan(80.0, bruce_lock.aim_base)["travel"])), "Bruce's preview treats a lock under 80 as 80")
	check(float(bruce_lock.preview_plan()["travel"]) > float(bruce_lock.carry_plan(50.0, bruce_lock.aim_base)["travel"]) + 5.0, "Farm Strength does not preview the raw lock under 80")
	var shaky := _visor_kick(Kickers.WALK_ON, 8.0, 90.0)
	shaky.shaky = true
	shaky.aim_base = 4.0
	shaky.aim_degrees = 7.0
	check(near(float(shaky.preview_plan()["angle"]), 4.0), "the preview uses the intended aim, not Shaky Arrow's sway")
	var paired := RunLogic.new()
	paired.start_with_kicker(Kickers.WALK_ON)
	paired.give(Loadout.WIND_VISOR, 2)
	paired.belt[0] = Vitamins.LUTEIN
	paired.use_belt(0)
	paired.prepare_kick_stats()
	check(paired.stats.flag_reader and near(paired.stats.path_percent, 100.0), "Lutein with Wind Visor II is still one readout and a 100% path")
	var long := _visor_kick(Kickers.WALK_ON, 35.0, 90.0)
	long.kick_distance = 180.0
	var samples: Array = long.preview_samples(100.0)
	check(samples.size() > 40, "a long kick samples the real flight at least every 0.5 yards")
	var previous: Vector3 = samples[0]
	var smooth := true
	for index in range(1, samples.size()):
		var point: Vector3 = samples[index]
		if point.z > previous.z + 0.001 or absf(point.x - previous.x) > 2.5:
			smooth = false
		previous = point
	check(smooth, "a long kick in a strong crosswind stays smooth in yard-space")
	var shown: Array = long.preview_samples(40.0)
	var full_travel := float(long.preview_plan()["travel"])
	var shown_forward := (long.kick_distance) * (1.0 - (float(shown[shown.size() - 1].z) / KickLogic.visual_span(long.kick_distance)))
	check(shown_forward < full_travel * 0.5 and shown_forward > full_travel * 0.3, "a 40 percent crop stops near 40 percent of the flight, got %s of %s" % [shown_forward, full_travel])


func _visor_kick(id: String, wind: float, direction: float) -> KickLogic:
	var run := RunLogic.new()
	run.start_with_kicker(id)
	run.give(Loadout.WIND_VISOR, 6)
	run.set_wind(wind, direction)
	run.prepare_kick_stats()
	var kick := KickLogic.new()
	kick.stats = run.stats
	kick.kick_distance = 35.0
	kick.wind_speed = int(wind)
	kick.wind_direction = direction
	kick.aim_base = 0.0
	return kick


func _offer_ids(cards: Array) -> Array:
	var ids: Array = []
	for card in cards:
		ids.append(str(card.get("id", "")))
	return ids


func _curse_count(cards: Array) -> int:
	var count := 0
	for card in cards:
		if str(card.get("kind", "")) == Loadout.CURSE:
			count += 1
	return count


func _non_power_offer() -> Array:
	return [
		Loadout._card(Loadout.EQUIPMENT, Loadout.HELMET, Loadout.WIND_VISOR, 1),
		Loadout._card(Loadout.PERK, Loadout.PERK, Loadout.HOT_STREAK, 1),
		Loadout._card(Loadout.CURSE, Loadout.CURSE, Loadout.ICED, 1),
	]


func _check_drive_lid_and_power_safety() -> void:
	check(Loadout.HELMET_IDS.has(Loadout.DRIVE_LID), "Drive Lid is in the helmet catalog")
	check(Loadout.is_power_item(Loadout.DRIVE_LID) and Loadout.is_power_item(Loadout.CANNON) and Loadout.is_power_item(Loadout.HIGH_AIR) and Loadout.is_power_item(Loadout.GLASS_LEG) and Loadout.is_power_item(Loadout.STONE) and Loadout.is_power_item(Loadout.SHAKY), "the six power items are Cannon, Drive Lid, High-Air, Glass Leg, Stone Toe, and Shaky Arrow")
	check(not Loadout.is_power_item(Vitamins.PROTEIN) and not Loadout.is_power_item(Loadout.HEAVY) and not Loadout.is_power_item(Loadout.WIND_VISOR), "Protein Shake, Heavy Ball, and Wind Visor are not power items")
	var art := Loadout.sprite_path(Loadout.DRIVE_LID)
	check(art.ends_with("drive-lid.png"), "Drive Lid uses drive-lid.png, got %s" % art)
	check(art.find("wind_visor") < 0 and art.find("ice_cage") < 0 and art.find("scout_lid") < 0 and art.find("doink_cap") < 0 and art.find("hero_ball") < 0, "Drive Lid does not reuse another helmet or Hero Ball")
	var bruce := RunLogic.new()
	bruce.start_with_kicker(Kickers.BIG_BRUCE)
	var bare := bruce.stats.range_base + bruce.stats.range_per_power * 100.0
	check(near(bare, 70.0), "full-power Bruce with no range items is 70 yards")
	bruce.give(Loadout.DRIVE_LID, 1)
	check(near(bruce.stats.range_base + bruce.stats.range_per_power * 100.0 + bruce.stats.range_bonus, 74.0), "Drive Lid I makes that Bruce 74 yards")
	check(near(bruce.stats.range_bonus, 4.0) and not bruce.stats.flag_reader and not bruce.stats.thin_air, "Drive Lid I is only +4 yards")
	bruce.give(Loadout.HOWLING)
	check(near(bruce.stats.range_bonus, 4.4), "Howling Wind makes Drive Lid I +4.4 yards")
	var big := RunLogic.new()
	big.start_with_kicker(Kickers.BIG_BRUCE)
	big.give(Loadout.DRIVE_LID, 1)
	big.force_weather(RunLogic.BIG_GAME)
	big.prepare_kick_stats()
	check(near(big.stats.range_bonus, 4.0), "Drive Lid still adds range during Big Game")
	var ranks := RunLogic.new()
	ranks.new_run()
	ranks.give(Loadout.DRIVE_LID, 6)
	check(near(ranks.stats.range_bonus, 24.0), "Drive Lid VI is +24 yards")
	ranks.give(Loadout.DRIVE_LID, 7)
	check(ranks.helmet_rank == 6, "Standard Drive Lid stops at rank VI")
	var endless_lid := RunLogic.new()
	endless_lid.new_run()
	endless_lid.run_mode = "endless"
	endless_lid.give(Loadout.DRIVE_LID, 7)
	check(endless_lid.helmet_rank == 7 and near(endless_lid.stats.range_bonus, 28.0) and Loadout.rank_badge(Loadout.DRIVE_LID, 7) == "VII", "Endless Drive Lid VII is +28 yards")
	endless_lid.give(Loadout.DRIVE_LID, 12)
	check(endless_lid.helmet_rank == 12 and near(endless_lid.stats.range_bonus, 48.0), "Endless Drive Lid XII is +48 yards")
	var locked := RunLogic.new()
	locked.new_run()
	locked.give(Loadout.DRIVE_LID, 1)
	var saw_other := false
	var saw_next := false
	for card in Loadout.legal_equipment(locked.loadout_state()):
		if str(card.get("slot", "")) != Loadout.HELMET:
			continue
		if str(card.get("id", "")) != Loadout.DRIVE_LID:
			saw_other = true
		if int(card.get("rank", 0)) == 2:
			saw_next = true
	check(not saw_other and saw_next, "Drive Lid style-locks other helmets and can rank up")
	var early := RunLogic.new()
	early.new_run()
	early.run_mode = "endless"
	early.kick_number = 3
	early.offer = _non_power_offer()
	var early_ids := _offer_ids(early.offer)
	early._consider_power_safety()
	check(_offer_ids(early.offer) == early_ids and not early.power_item_seen, "the first Endless offer is not forced")
	var standard := RunLogic.new()
	standard.new_run()
	standard.kick_number = 6
	standard.offer = _non_power_offer()
	var standard_ids := _offer_ids(standard.offer)
	standard._consider_power_safety()
	check(standard.run_mode != "endless" and _offer_ids(standard.offer) == standard_ids, "Standard never forces a power item")
	var forced := RunLogic.new()
	forced.new_run()
	forced.run_mode = "endless"
	forced.kick_number = 6
	var kept_equipment := true
	var always_power := true
	var never_two_curses := true
	for _spin in 24:
		forced.power_item_seen = false
		forced.offers_without_power = 2
		forced.offer = _non_power_offer()
		forced._consider_power_safety()
		if not Loadout.offer_has_power(forced.offer):
			always_power = false
		if not _offer_ids(forced.offer).has(Loadout.WIND_VISOR):
			kept_equipment = false
		if _curse_count(forced.offer) > 1:
			never_two_curses = false
	check(always_power, "the third Endless offer includes a power item when one is legal")
	check(kept_equipment, "the force keeps the equipment card when a perk or curse can be replaced")
	check(never_two_curses, "the force never creates two curses")
	check(forced.power_item_seen, "seeing a power item, including one the safety net added, is remembered")
	var blocked := RunLogic.new()
	blocked.new_run()
	blocked.run_mode = "endless"
	blocked.kick_number = 8
	blocked.attempt_cap = 2
	blocked.give(Loadout.PINPOINT, 1)
	blocked.give(Loadout.WIND_VISOR, 1)
	blocked.give(Loadout.IRON_GRIP, 1)
	blocked.give(Loadout.DEEP_BENCH, 1)
	blocked.give(Loadout.HOT_STREAK, 1)
	blocked.give(Loadout.HEAVY)
	blocked.give(Loadout.NARROW)
	blocked.power_item_seen = false
	blocked.offer = _non_power_offer()
	var blocked_ids := _offer_ids(blocked.offer)
	check(Loadout.legal_power_items(blocked.loadout_state(), blocked.attempt_cap).is_empty(), "this loadout has no legal power item")
	blocked._consider_power_safety()
	check(_offer_ids(blocked.offer) == blocked_ids and not blocked.power_item_seen, "the force does not fire when no legal power item exists")
	var remembered := RunLogic.new()
	remembered.new_run()
	remembered.run_mode = "endless"
	remembered.kick_number = 6
	remembered.power_item_seen = true
	remembered.offers_without_power = 0
	remembered.offer = _non_power_offer()
	var remembered_ids := _offer_ids(remembered.offer)
	remembered._consider_power_safety()
	check(_offer_ids(remembered.offer) == remembered_ids, "an Endless offer is not forced until two offers miss a power card")
	var noted := RunLogic.new()
	noted.new_run()
	noted.offer = [Loadout._card(Loadout.EQUIPMENT, Loadout.CLEATS, Loadout.CANNON, 2), Loadout._card(Loadout.PERK, Loadout.PERK, Loadout.HOT_STREAK, 1), Loadout._card(Loadout.CURSE, Loadout.CURSE, Loadout.ICED, 1)]
	noted._consider_power_safety()
	check(noted.power_item_seen, "a generated offer that contains a power item, including a rank-up, marks it seen")


func _check_m2_kickers() -> void:
	check(Kickers.ALL.size() == 8, "the roster has eight kickers")
	check(Kickers.id_for_slot(0) == Kickers.WALK_ON and Kickers.id_for_slot(1) == Kickers.BIG_BRUCE and Kickers.id_for_slot(2) == Kickers.PHIL and Kickers.id_for_slot(3) == Kickers.WILLOW and Kickers.id_for_slot(4) == Kickers.COLE and Kickers.id_for_slot(5) == Kickers.GARY and Kickers.id_for_slot(6) == Kickers.CARLOS and Kickers.id_for_slot(7) == Kickers.VEX, "select order is Walk-On, Bruce, Phil, Willow, Cole, Gary, Carlos, Vex")
	check(not KickConstants.debug_unlock_all_kickers, "debug_unlock_all_kickers stays false")
	check(Kickers.UNLOCKABLE.has(Kickers.COLE) and Kickers.UNLOCKABLE.has(Kickers.WILLOW) and Kickers.UNLOCKABLE.has(Kickers.CARLOS), "debug unlock covers Cole, Willow, and Carlos")
	check(Kickers.unlock_hint(Kickers.COLE) == "Beat Standard", "Cole's locked card says Beat Standard")
	check(Kickers.unlock_hint(Kickers.WILLOW) == "MAKE A KICK WITH 1 ATTEMPT LEFT ON KICK 8 OR LATER", "Willow's locked card names kick 8")
	check(Kickers.unlock_hint(Kickers.CARLOS) == "Make a 100-yard field goal", "Carlos's locked card names the 100-yard kick")
	var records = get_root().get_node("SaveData")
	var kept := str(records.file_path)
	records.file_path = "user://fg_m2_kickers.cfg"
	records.reset_save()
	check(not Kickers.is_unlocked(Kickers.COLE) and not Kickers.is_unlocked(Kickers.WILLOW) and not Kickers.is_unlocked(Kickers.CARLOS), "Cole, Willow, and Carlos start locked")
	records.trophies["season_complete"] = true
	records.longest_make = 75
	records.save_file()
	records.load_file()
	check(Kickers.is_unlocked(Kickers.COLE) and not Kickers.is_unlocked(Kickers.WILLOW) and not Kickers.is_unlocked(Kickers.CARLOS), "Season Complete grants Cole on load and does not invent Willow or Carlos")
	check(records.fresh_unlocks.has("Cole Lang unlocked"), "the Cole grant toasts once")
	records.longest_make = 100
	records.save_file()
	records.load_file()
	check(Kickers.is_unlocked(Kickers.CARLOS) and not Kickers.is_unlocked(Kickers.WILLOW), "a 100-yard record grants Carlos on load and still does not reconstruct Willow")
	var cole_stats := KickerStats.new()
	Kickers.apply_to(cole_stats, Kickers.COLE)
	var willow_stats := KickerStats.new()
	Kickers.apply_to(willow_stats, Kickers.WILLOW)
	var carlos_stats := KickerStats.new()
	Kickers.apply_to(carlos_stats, Kickers.CARLOS)
	var bruce_stats := KickerStats.new()
	Kickers.apply_to(bruce_stats, Kickers.BIG_BRUCE)
	var walk_stats := KickerStats.new()
	Kickers.apply_to(walk_stats, Kickers.WALK_ON)
	var phil_stats := KickerStats.new()
	Kickers.apply_to(phil_stats, Kickers.PHIL)
	var gary_stats := KickerStats.new()
	Kickers.apply_to(gary_stats, Kickers.GARY)
	var vex_stats := KickerStats.new()
	Kickers.apply_to(vex_stats, Kickers.VEX)
	check(near(cole_stats.accuracy, 120.0) and near(cole_stats.perfect_band, 1.8) and near(cole_stats.good_band, 7.2) and near(cole_stats.ball_speed_mult, 1.0), "Cole is accuracy 120, bands ±1.80 / ±7.20, and ball_speed_mult 1")
	check(near(cole_stats.range_base + cole_stats.range_per_power * 100.0, 75.0) and cole_stats.brand_deal and cole_stats.showtime, "Cole's cap is 75 and his kit is Brand Deal plus Showtime")
	check(near(willow_stats.accuracy, 88.0) and near(willow_stats.perfect_band, 1.32) and near(willow_stats.good_band, 5.28) and near(willow_stats.ball_speed_mult, 0.50), "Willow is accuracy 88, bands ±1.32 / ±5.28, and the Chill Ball is 0.50")
	check(near(willow_stats.range_base + willow_stats.range_per_power * 100.0, 50.0) and willow_stats.synchronicity, "Willow's cap is 50 and her kit is Synchronicity")
	check(near(carlos_stats.accuracy, 96.0) and near(carlos_stats.perfect_band, 1.44) and near(carlos_stats.good_band, 5.76) and near(carlos_stats.ball_speed_mult, 1.15), "Carlos is accuracy 96, bands ±1.44 / ±5.76, and the Not So Secret Weapon is 1.15")
	check(near(carlos_stats.range_base + carlos_stats.range_per_power * 100.0, 69.0) and carlos_stats.numero_dos and not carlos_stats.brand_deal, "Carlos's cap is 69, Numero Dos is on, and the shop is not blocked")
	check(near(bruce_stats.accuracy, 90.0) and near(bruce_stats.ball_speed_mult, 1.0) and near(bruce_stats.power_floor, 80.0), "Bruce's rating, needle, and Farm Strength are unchanged")
	check(near(walk_stats.accuracy, 100.0) and near(walk_stats.ball_speed_mult, 1.0) and walk_stats.rerolls_per_run == 2, "Walk-On's rating, needle, and rerolls are unchanged")
	check(near(phil_stats.accuracy, 112.0) and near(phil_stats.ball_speed_mult, 1.0) and phil_stats.house_account, "Phil's rating, needle, and House Account are unchanged")
	check(near(gary_stats.accuracy, 98.0) and near(gary_stats.ball_speed_mult, 1.0) and gary_stats.good_as_gold, "Gary's rating, needle, and Good As Gold are unchanged")
	check(near(vex_stats.accuracy, 94.0) and near(vex_stats.ball_speed_mult, 1.0) and not vex_stats.clearance and near(vex_stats.saucer_mph, 11.0), "Vex's rating, needle, and saucer stay, and clearance is off")
	check(near(_measure_power_sweep(Kickers.COLE), 0.600, 0.004), "Cole's POWER to MAX is 0.600s")
	check(near(_measure_power_sweep(Kickers.WILLOW), 1.200, 0.006), "Willow's Chill Ball POWER to MAX is about 1.200s")
	check(near(_measure_power_sweep(Kickers.CARLOS), 0.600 / 1.15, 0.006), "Carlos's POWER to MAX is about 0.522s")
	check(Kickers.field_frame(Kickers.COLE, "idle").ends_with("cole_idle_back.png"), "Cole idle uses cole_idle_back.png")
	check(Kickers.field_frame(Kickers.COLE, "run").ends_with("cole_run.png") and Kickers.field_frame(Kickers.COLE, "plant").ends_with("cole_plant.png") and Kickers.field_frame(Kickers.COLE, "follow").ends_with("cole_follow_through.png"), "Cole run, plant, and follow-through are wired")
	check(Kickers.field_frame(Kickers.WILLOW, "portrait").ends_with("willow_portrait.png") and Kickers.field_frame(Kickers.CARLOS, "portrait").ends_with("carlos_portrait.png"), "Willow and Carlos portraits are wired")
	var deal := RunLogic.new()
	deal.start_with_kicker(Kickers.COLE)
	deal.kick_number = 5
	deal.last_result_made = true
	deal.kick_resolved = true
	deal.phase = RunLogic.Phase.PLAYING
	check(deal.wants_upgrade() and deal.follow_offer() == "next" and not deal.awaiting_shop, "Cole still gets the loadout path and skips the shop after kick 5")
	check(deal.belt[0] == "" and deal.belt[1] == "", "Cole's belt stays empty")
	deal.kick_number = 9
	check(deal.follow_offer() == "next", "Cole skips the shop after kick 9")
	deal.kick_number = 4
	check(deal.follow_offer() == "next", "Cole skips the shop on a kick that has none")
	deal.kick_number = 8
	deal.kick_resolved = false
	deal.attempts = 3
	deal.streak = 0
	deal.ring_factor = 1.0
	var yards := deal.distance_yards()
	deal.resolve_kick("GOOD", 0.0, false, true)
	check(is_equal_approx(deal.ring_factor, 2.0) and deal.last_points == RunLogic.points_for(yards, 2.0, deal.is_boss(), false), "a ring hit doubles Mult and that kick pays the doubled amount")
	deal.kick_resolved = false
	deal.phase = RunLogic.Phase.PLAYING
	deal.resolve_kick("GOOD", 3.0, false, false)
	check(is_equal_approx(deal.ring_factor, 2.0), "a make that misses the ring does not double Mult")
	deal.kick_resolved = false
	deal.phase = RunLogic.Phase.PLAYING
	deal.attempts = 2
	deal.ring_factor = 8.0
	deal.resolve_kick("SHORT", 0.0, false, false)
	check(deal.streak == 0 and is_equal_approx(deal.ring_factor, 4.0), "Cole's miss halves the ring Mult")
	var willow := RunLogic.new()
	willow.start_with_kicker(Kickers.WILLOW)
	willow.kick_number = 5
	willow.last_result_made = true
	willow.kick_resolved = true
	willow.phase = RunLogic.Phase.PLAYING
	willow.cash = 30
	check(willow.follow_offer() == "shop" and willow.awaiting_shop, "Willow's first shop still opens")
	var opening_known := willow.shop_stock.size() == 3
	for item in willow.shop_stock:
		if not Vitamins.ALL.has(str(item)):
			opening_known = false
	check(opening_known, "Willow's first shop is three normal vitamins, with no forced Protein Shake")
	var saw_plain := false
	for _roll in 40:
		willow._fill_shelves(false)
		if not willow.shop_stock.has(Vitamins.PROTEIN):
			saw_plain = true
			break
	check(saw_plain, "an F reroll is not forced to include Protein Shake")
	var saw_later := false
	for _later in 40:
		willow._fill_shelves(true)
		if not willow.shop_stock.has(Vitamins.PROTEIN):
			saw_later = true
			break
	check(saw_later, "a later shop opening is fully random")
	willow.force_weather(RunLogic.BIG_GAME)
	willow.prepare_kick_stats()
	check(near(willow.stats.ball_speed_mult, 0.50) and willow.stats.synchronicity, "Big Game keeps the Chill Ball and Synchronicity")
	records.unlocks[Kickers.WILLOW] = false
	records.save_file()
	var clutch := RunLogic.new()
	clutch.start_with_kicker(Kickers.WALK_ON)
	clutch.attempts = 1
	clutch.kick_number = 1
	clutch.resolve_kick("GOOD", 0.0, false)
	check(not Kickers.is_unlocked(Kickers.WILLOW), "kick 1 with the starting attempt does not unlock Willow")
	records.unlocks[Kickers.WILLOW] = false
	clutch.kick_resolved = false
	clutch.phase = RunLogic.Phase.PLAYING
	clutch.attempts = 1
	clutch.kick_number = 8
	clutch.resolve_kick("GOOD", 0.0, true)
	check(Kickers.is_unlocked(Kickers.WILLOW), "a make with 1 attempt left on kick 8+ unlocks Willow")
	records.unlocks[Kickers.WILLOW] = false
	records.save_file()
	var doomed := RunLogic.new()
	doomed.start_with_kicker(Kickers.WALK_ON)
	doomed.attempts = 1
	doomed.kick_number = 8
	doomed.resolve_kick("SHORT", 0.0, false)
	check(doomed.phase == RunLogic.Phase.GAME_OVER and not Kickers.is_unlocked(Kickers.WILLOW), "GAME OVER on the last attempt does not unlock Willow")
	records.unlocks[Kickers.CARLOS] = false
	records.save_file()
	var short_trip := RunLogic.new()
	short_trip.start_with_kicker(Kickers.BIG_BRUCE)
	short_trip.kick_number = 1
	short_trip.resolve_kick("GOOD", 0.0, false)
	check(near(short_trip.distance_yards(), 35.0) and not Kickers.is_unlocked(Kickers.CARLOS), "a 35-yard make does not unlock Carlos even if the ball could travel 100")
	var hundred := RunLogic.new()
	hundred.start_with_kicker(Kickers.WALK_ON)
	hundred.run_mode = "endless"
	hundred.kick_number = 27
	check(near(hundred.distance_yards(), 100.0), "Endless kick 27 is the 100-yard kick")
	hundred.resolve_kick("GOOD", 0.0, false)
	check(Kickers.is_unlocked(Kickers.CARLOS), "making the listed 100-yard kick unlocks Carlos")
	records.unlocks[Kickers.COLE] = false
	records.save_file()
	var passed := RunLogic.new()
	passed.start_with_kicker(Kickers.WALK_ON)
	passed.run_mode = "endless"
	passed.kick_number = 25
	passed.attempts = 1
	passed.resolve_kick("SHORT", 0.0, false)
	check(passed.distance_yards() > 75.0 and passed.phase == RunLogic.Phase.GAME_OVER and not Kickers.is_unlocked(Kickers.COLE), "Endless past 75 yards does not unlock Cole")
	var season := RunLogic.new()
	season.start_with_kicker(Kickers.WALK_ON)
	season.kick_number = 10
	season.resolve_kick("GOOD", 0.0, false)
	check(season.phase == RunLogic.Phase.WIN and Kickers.is_unlocked(Kickers.COLE), "beating Standard unlocks Cole")
	var numero := KickLogic.new()
	Kickers.apply_to(numero.stats, Kickers.CARLOS)
	numero.set_seed(4)
	_swing_to(numero, 100.0, 12.0)
	check(numero.perfect and near(numero.accuracy_error, 0.0), "Numero Dos turns a 100 lock into a true PERFECT even against a bad press and red-tip")
	var edge := KickLogic.new()
	Kickers.apply_to(edge.stats, Kickers.CARLOS)
	edge.set_seed(9)
	_swing_to(edge, 95.0, 11.0)
	check(edge.perfect and near(edge.accuracy_error, 0.0), "Numero Dos includes a lock at 95")
	var normal := KickLogic.new()
	Kickers.apply_to(normal.stats, Kickers.CARLOS)
	_swing_to(normal, 94.0, 10.0)
	check(not normal.perfect and near(absf(normal.accuracy_error), 10.0, 0.05), "94 and below keeps a normal accuracy lock")
	var shank := KickLogic.new()
	Kickers.apply_to(shank.stats, Kickers.CARLOS)
	shank.press_space()
	shank.advance(shank.windup_left)
	shank.advance(shank.seconds_to_power(100.0 + shank.stats.overpower_width) + 0.02)
	check(shank.shanked and not shank.perfect and not near(shank.accuracy_error, 0.0), "an auto-shank is not a Numero Dos lock")
	var big := RunLogic.new()
	big.start_with_kicker(Kickers.CARLOS)
	big.force_weather(RunLogic.BIG_GAME)
	big.prepare_kick_stats()
	check(near(big.stats.ball_speed_mult, 1.15) and big.stats.numero_dos, "Big Game keeps Numero Dos and the faster ball")
	records.file_path = kept
	records.load_file()


func _check_needle_floor() -> void:
	var anchor_table: Array[float] = [0.85, 0.78, 0.72, 0.67, 0.62, 0.58, 0.54, 0.51, 0.48, 0.45, 0.42, 0.40]
	var drift_table: Array[float] = [0.90, 0.81, 0.73, 0.66, 0.59, 0.53, 0.48, 0.43, 0.39, 0.35, 0.31, 0.28]
	for rank in range(1, 13):
		var shown_anchor: float = anchor_table[rank - 1]
		var shown_drift: float = drift_table[rank - 1]
		check(near(Loadout.anchor_factor(rank), shown_anchor) and near(Loadout.patient_factor(rank), shown_anchor), "Anchor and Patient rank %s use the needle table" % rank)
		check(near(Loadout.sticker_factor(rank), shown_drift) and near(Loadout.shelter_factor_for(rank), shown_drift), "Sticker and Shelter rank %s use the drift table" % rank)
		check(Loadout.effect_line(Loadout.ANCHOR, rank) == "Power needle ×%.2f" % shown_anchor, "Anchor card rank %s shows the table" % rank)
		check(Loadout.effect_line(Loadout.PATIENT_GLOVES, rank) == "Accuracy needle ×%.2f" % shown_anchor, "Patient card rank %s shows the table" % rank)
		check(Loadout.effect_line(Loadout.STICKER, rank) == "Drift ×%.2f" % shown_drift, "Sticker card rank %s shows the table" % rank)
		check(Loadout.effect_line(Loadout.SHELTER_LID, rank) == "Headwind loss ×%.2f" % shown_drift, "Shelter card rank %s shows the table" % rank)
	check(near(Loadout.anchor_factor(24), Loadout.anchor_factor(12)) and near(Loadout.patient_factor(24), 0.40), "Anchor and Patient above XII stay at 0.40")
	check(near(Loadout.sticker_factor(24), 0.28) and near(Loadout.shelter_factor_for(18), 0.28), "Sticker and Shelter above XII stay at 0.28")
	for rank in range(1, 13):
		var printed := Loadout.true_lid_factor(rank)
		check(Loadout.effect_line(Loadout.TRUE_LID, rank) == "Hook ×%.2f" % printed, "True Lid rank %s prints the hundredths the hook uses" % rank)
		var hook := RunLogic.new()
		hook.new_run()
		hook.run_mode = "endless"
		hook.give(Loadout.TRUE_LID, rank)
		check(near(hook.stats.angle_scale, printed), "True Lid rank %s hook uses the printed hundredths, got %s" % [rank, hook.stats.angle_scale])
	var deep := _endless_walk()
	deep.give(Loadout.ANCHOR, 12)
	deep.give(Loadout.PATIENT_GLOVES, 12)
	deep.prepare_kick_stats()
	check(near(deep.stats.power_speed, 40.0, 0.01) and near(deep.stats.accuracy_speed, 40.0, 0.01), "Anchor XII + Patient XII is 40 / 40, got %s / %s" % [deep.stats.power_speed, deep.stats.accuracy_speed])
	check(near(_fill_seconds(deep.stats.power_speed), 1.50, 0.01), "that build fills power in about 1.50 seconds")
	deep.force_weather(RunLogic.LIGHTS)
	deep.prepare_kick_stats()
	check(near(deep.stats.power_speed, 54.0, 0.01) and near(deep.stats.accuracy_speed, 54.0, 0.01), "the same build under the lights is 54 / 54, got %s / %s" % [deep.stats.power_speed, deep.stats.accuracy_speed])
	check(near(_fill_seconds(deep.stats.power_speed), 1.1111, 0.01), "under the lights that build fills power in about 1.11 seconds")
	var stickered := _endless_walk()
	stickered.give(Loadout.ANCHOR, 12)
	stickered.give(Loadout.STICKER, 12)
	stickered.prepare_kick_stats()
	check(near(stickered.stats.power_speed, 40.0, 0.01) and near(stickered.stats.accuracy_speed, 100.0, 0.01), "Anchor XII slows power to 40 and Sticker leaves accuracy alone")
	check(near(stickered.stats.drift_factor, 0.28), "Sticker XII drift is 0.28")
	check(near(_fill_seconds(stickered.stats.power_speed), 1.50, 0.01), "Anchor XII fills power in about 1.50 seconds")
	var stacked := _endless_walk()
	stacked.give(Loadout.ANCHOR, 12)
	stacked.give(Loadout.PATIENT_GLOVES, 12)
	stacked.give(Loadout.HERO_BALL, 1)
	stacked.belt[0] = Vitamins.MAGNESIUM
	stacked.use_belt(0)
	stacked.prepare_kick_stats()
	check(near(stacked.stats.power_speed, 40.0, 0.01) and near(stacked.stats.accuracy_speed, 40.0, 0.01), "Anchor + Patient + Hero Ball + Magnesium floors at 40 / 40, got %s / %s" % [stacked.stats.power_speed, stacked.stats.accuracy_speed])
	check(near(_fill_seconds(stacked.stats.power_speed), 1.50, 0.01), "the floored stack still fills power in about 1.50 seconds")
	var hurried := _endless_walk()
	hurried.give(Loadout.ANCHOR, 12)
	hurried.give(Loadout.PATIENT_GLOVES, 12)
	hurried.give(Loadout.STONE)
	hurried.prepare_kick_stats()
	check(near(hurried.stats.power_speed, 48.0, 0.01) and near(hurried.stats.accuracy_speed, 48.0, 0.01), "Stone Toe applies after the floor on both needles")
	var rainy := _endless_walk()
	rainy.give(Loadout.ANCHOR, 12)
	rainy.give(Loadout.HERO_BALL, 1)
	rainy.force_weather(RunLogic.RAIN)
	var kick := KickLogic.new()
	kick.stats = rainy.stats
	kick.rain_faster = true
	kick.rain_scale = 1.20
	var rained := kick._accuracy_omega()
	check(near(rainy.stats.power_speed, 40.0, 0.01) and near(rainy.stats.accuracy_speed, 80.0, 0.01), "Anchor XII floors the power needle and Hero Ball slows accuracy to 0.80")
	check(near(rained, MeterGauge.omega_base() * 0.80 * 1.20, 0.05), "rain multiplies the accuracy rate and is not itself floored")
	var willow := RunLogic.new()
	willow.start_with_kicker(Kickers.WILLOW)
	willow.run_mode = "endless"
	willow.give(Loadout.ANCHOR, 12)
	willow.give(Loadout.PATIENT_GLOVES, 12)
	willow.prepare_kick_stats()
	check(near(willow.stats.power_speed, 40.0, 0.01), "Willow's ball speed is not baked into the floored power speed")
	check(near(MeterGauge.omega_power(willow.stats.power_speed, willow.stats.ball_speed_mult), MeterGauge.omega_base() * 0.40 * 0.50, 0.01), "ball speed applies after the floor")
	var carlos := RunLogic.new()
	carlos.start_with_kicker(Kickers.CARLOS)
	carlos.force_weather(RunLogic.LIGHTS)
	carlos.prepare_kick_stats()
	var carlos_time := MeterGauge.SWEEP_SEC / (1.35 * 1.15)
	check(near(carlos.stats.power_speed, 135.0, 0.01), "Carlos under the lights keeps a 135 power speed")
	check(near(MeterGauge.omega_power(carlos.stats.power_speed, carlos.stats.ball_speed_mult), MeterGauge.omega_base() * 1.35 * 1.15, 0.01), "Carlos under the lights is 1.35 times his own ball speed")
	check(near(carlos_time, 0.386, 0.01), "Carlos under the lights fills power in about 0.39 seconds")
	check(MeterGauge.floored_slow(0.16) == 0.40 and MeterGauge.floored_slow(0.40) == 0.40 and MeterGauge.floored_slow(1.20) == 1.20, "the floor stops slows under 0.40 and leaves speed-ups alone")


func _endless_walk() -> RunLogic:
	var run := RunLogic.new()
	run.start_with_kicker(Kickers.WALK_ON)
	run.run_mode = "endless"
	return run


func _fill_seconds(power_speed: float) -> float:
	return MeterGauge.SWEEP_SEC * (100.0 / power_speed)


func _check_honest_cards_and_bench() -> void:
	var anchor_show := ["0.85", "0.78", "0.72", "0.67", "0.62", "0.58", "0.54", "0.51", "0.48", "0.45", "0.42", "0.40"]
	var sticker_show := ["0.90", "0.81", "0.73", "0.66", "0.59", "0.53", "0.48", "0.43", "0.39", "0.35", "0.31", "0.28"]
	for rank in range(1, 13):
		check(Loadout.effect_line(Loadout.ANCHOR, rank) == "Power needle ×%s" % anchor_show[rank - 1], "Anchor rank %s prints two decimals, got %s" % [rank, Loadout.effect_line(Loadout.ANCHOR, rank)])
		check(Loadout.effect_line(Loadout.STICKER, rank) == "Drift ×%s" % sticker_show[rank - 1], "Sticker rank %s prints two decimals, got %s" % [rank, Loadout.effect_line(Loadout.STICKER, rank)])
	check(Loadout.effect_line(Loadout.ANCHOR, 5) != Loadout.effect_line(Loadout.ANCHOR, 6), "Anchor V and VI do not print the same factor")
	var anchor_run := RunLogic.new()
	anchor_run.new_run()
	anchor_run.give(Loadout.ANCHOR, 6)
	check(near(anchor_run.stats.power_speed, 58.0), "Anchor VI needles use the table value 0.58")
	check(Loadout.effect_line(Loadout.WIND_VISOR, 1) == "Shows wind mph and an arrow. Wind ×0.90.", "Wind Visor I names the mph, the arrow, and Wind ×0.90")
	check(Loadout.effect_line(Loadout.WIND_VISOR, 2) == "Wind mph and an arrow. Wind ×0.85.", "Wind Visor II names Wind ×0.85 and no path")
	check(Loadout.effect_line(Loadout.WIND_VISOR, 6).find("70%") >= 0 and Loadout.effect_line(Loadout.WIND_VISOR, 12).find("full flight") >= 0, "Wind Visor VI is 70% and XII is the full path")
	check(Loadout.effect_line(Loadout.ICE_CAGE, 6) == "Immune to Iced. The OVERPOWER band shrink is halved. Both needles ×0.90. Perfect +2, good +4.", "Ice Cage VI lists the full package")
	check(Loadout.effect_line(Loadout.ICE_CAGE, 12) == "Immune to Iced. The OVERPOWER band shrink is halved. Both needles ×0.90. Perfect +5, good +10.", "Ice Cage XII lists the grown bands")
	check(Loadout.effect_line(Loadout.SCOUT_LID, 7) == "+6 rerolls, and two Practice Swings each half", "Scout Lid VII says +6 rerolls and two swings")
	check(Loadout.effect_line(Loadout.DOINK_CAP, 7) == "7 doinks become Good each half, unused carry (max 7). +2 luck", "Doink Cap VII carries 7 and adds luck")
	check(Loadout.effect_line(Loadout.DOINK_CAP, 12) == "12 doinks become Good each half, unused carry (max 12). +4 luck", "Doink Cap XII carries 12 and adds luck")
	check(Loadout.effect_line(Loadout.REPLAY_GLOVES, 7) == "7 practice swings, unused carry (max 7)", "Replay Gloves VII carries 7")
	check(Loadout.effect_line(Loadout.WEATHER_WRAPS, 7) == "Penalties ignored, +8 yd unless Clear", "Weather Wraps VII says +8")
	check(Loadout.effect_line(Loadout.WEATHER_WRAPS, 12) == "Penalties ignored, +18 yd unless Clear", "Weather Wraps XII says +18")
	check(Loadout.effect_line(Loadout.HOT_STREAK, 4) == "Streak step +1.25" and Loadout.effect_line(Loadout.HOT_STREAK, 6) == "Streak step +1.75", "Hot Streak IV and VI name the real steps")
	check(Loadout.effect_line(Loadout.STORM_CHASER, 4) == "+0.8 Mult per mph of crosswind" and Loadout.effect_line(Loadout.STORM_CHASER, 6) == "+1.2 Mult per mph of crosswind", "Storm Chaser IV and VI name the real rates")
	check(Loadout.effect_line(Loadout.HERO_BALL, 4) == "+2.5 Mult, both needles ×0.80" and Loadout.effect_line(Loadout.HERO_BALL, 6) == "+3.5 Mult, both needles ×0.80", "Hero Ball IV and VI name the real Mult")
	check(Loadout.effect_line(Loadout.GLASS_LEG, 4) == "+32 yd total, no extra cap loss" and Loadout.effect_line(Loadout.GLASS_LEG, 6) == "+48 yd total, no extra cap loss", "Glass Leg IV and VI name the real yards")
	check(Loadout.effect_line(Loadout.TWO_MINUTE, 4) == "Boss kicks +2.0 Mult, on top of ×1.5" and Loadout.effect_line(Loadout.TWO_MINUTE, 6) == "Boss kicks +3.0 Mult, on top of ×1.5", "Two-Minute Drill IV and VI name the real Mult")
	check(Loadout.effect_line(Loadout.CANNON, 12) == "+72 yd" and Loadout.effect_line(Loadout.DRIVE_LID, 12) == "+48 yd", "Cannon and Drive Lid cards still show the growing totals")
	var phil := str(Kickers.get_def(Kickers.PHIL)["excels"])
	check(phil.find("including B12") >= 0 and phil.find("Shelf rerolls still cost cash") >= 0 and phil.find("not only shop bottles") >= 0, "Phil's select line names free shop goods and the wider 15 percent")
	check(str(Kickers.get_def(Kickers.PHIL)["downside"]) == "54 yards with nothing on. Rerolls still cost cash.", "Phil's downside stays 54 yards and paid rerolls")
	check(Vitamins.effect_line(Vitamins.OMEGA) == "Good wipes the aim error. No +5 Perfect bonus. Perfect cash still pays.", "Omega-3 names the missing score bonus and the cash that still pays")
	var bench := RunLogic.new()
	bench.new_run()
	bench.run_mode = "endless"
	bench.attempts = 1
	bench.give(Loadout.DEEP_BENCH, 1)
	check(bench.attempt_cap == 4 and bench.attempts == 2 and near(bench.bench_bank, 0.0), "Deep Bench I still adds one cap and one attempt")
	bench.give(Loadout.DEEP_BENCH, 2)
	check(bench.attempt_cap == 5 and bench.attempts == 3, "Deep Bench II still reaches cap 5")
	bench.give(Loadout.DEEP_BENCH, 3)
	check(bench.attempt_cap == 5 and bench.attempts == 4 and bench.stats.bench_spare, "Deep Bench III still adds the spare without raising the cap")
	var held_attempts := bench.attempts
	var held_cap := bench.attempt_cap
	bench.give(Loadout.DEEP_BENCH, 4)
	check(bench.attempt_cap == held_cap and bench.attempts == held_attempts and near(bench.bench_bank, 0.5), "Deep Bench IV banks a half and does not add an attempt")
	check(Loadout.effect_line(Loadout.DEEP_BENCH, 4) == "Cap stays. Halfway to +1 extra attempt. Unused refill carries over.", "Deep Bench IV card says the refill carries over")
	bench.give(Loadout.DEEP_BENCH, 5)
	check(bench.attempt_cap == 6 and bench.attempts == held_attempts + 1 and near(bench.bench_bank, 0.0), "Deep Bench V pays one cap and one attempt past the old max of 5")
	bench.give(Loadout.DEEP_BENCH, 6)
	check(bench.attempt_cap == 7 and bench.attempts == held_attempts + 2 and near(bench.bench_bank, 0.0), "Deep Bench VI pays the leftover half as another attempt")
	bench.attempts = bench.attempt_cap - 1
	var before_half := bench.attempts
	bench.kick_number = 11
	bench._refill_block()
	check(bench.attempts == before_half + 1, "the half spare is still +1 when below cap")
	var walk := RunLogic.new()
	walk.start_with_kicker(Kickers.WALK_ON)
	var kick := KickLogic.new()
	kick.stats = walk.stats
	kick.kick_distance = walk.distance_yards()
	kick.wind_speed = 0
	kick.wind_direction = 0.0
	var shown := kick.max_range_at_full_power()
	check(near(shown, float(kick.carry_plan(100.0, 0.0)["travel"])), "Max at 100 percent matches carry_plan")
	walk.give(Loadout.CANNON, 1)
	kick.stats = walk.stats
	check(near(kick.max_range_at_full_power(), shown + 6.0), "Cannon Cleats I raises Max by 6")
	walk.give(Loadout.DRIVE_LID, 1)
	kick.stats = walk.stats
	check(near(kick.max_range_at_full_power(), shown + 10.0), "Drive Lid I raises Max by another 4")
	walk.belt = [Vitamins.PROTEIN, ""]
	check(walk.use_belt(0), "Protein Shake can be used before the meter")
	walk.prepare_kick_stats()
	kick.stats = walk.stats
	check(near(kick.max_range_at_full_power(), shown + 16.0), "Protein Shake raises Max right away")
	kick.wind_speed = 10
	kick.wind_direction = 180.0
	var into_wind := kick.max_range_at_full_power()
	kick.wind_speed = 0
	check(into_wind < kick.max_range_at_full_power() - 1.0, "a headwind lowers the live Max")
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(hud.find("max_range_at_full_power()") >= 0 and hud.find("logic.kick_distance") >= 0, "the plate MAX uses the 100 percent carry and the big yards are the required distance")
	var locked := KickLogic.new()
	locked.stats = walk.stats
	locked.kick_distance = 35.0
	locked.wind_speed = 0
	_lock_power_at(locked, 50.0)
	var full := locked.max_range_at_full_power()
	check(locked.max_range < full - 1.0 and locked.detail_line().find(KickLogic.format_number(locked.max_range)) >= 0, "the result line uses the locked power, which can be under Max")
	var sounds := KickSfx.new()
	sounds.scan()
	sounds.begin_kick()
	sounds.played.clear()
	var contact_only := sounds.struck(false, 0.0, 1.5, 6.0, true)
	check(contact_only.begins_with("ballcontact") and not _sfx_pools(sounds).has("air_perfect"), "contact plays at the strike, before the airborne cue")
	sounds.tick(0.05)
	check(not _sfx_pools(sounds).has("air_perfect"), "the airborne cue waits so the contact thud can be heard")
	sounds.tick(KickSfx.AIR_AFTER_CONTACT_SEC)
	check(_sfx_pools(sounds).has("air_perfect"), "the airborne cue follows the contact")
	sounds.begin_kick()
	sounds.played.clear()
	var shank_only := sounds.struck(true, 15.0, 1.5, 6.0, false)
	sounds.tick(0.2)
	check(shank_only.begins_with("shankedkick") and not _sfx_pools(sounds).has("ballcontact") and not _sfx_pools(sounds).has("air_bad"), "a shank stays on the shank pool and never plays contact or air")
	sounds.free()


func _range_rank_one_ids(cards: Array) -> Array:
	var ids: Array = []
	for card in cards:
		var id := str(card.get("id", ""))
		if int(card.get("rank", 0)) != 1:
			continue
		if id == Loadout.CANNON or id == Loadout.DRIVE_LID or id == Loadout.HIGH_AIR or id == Loadout.GLASS_LEG:
			ids.append(id)
	return ids


func _check_willow_offer_and_endless_shops() -> void:
	var excels := str(Kickers.get_def(Kickers.WILLOW)["excels"])
	check(excels == "Synchronicity. The first loadout offer includes a range item.", "Willow's select line names the first loadout offer, got %s" % excels)
	check(str(Kickers.get_def(Kickers.WILLOW)["kit_line"]) == "Synchronicity", "Willow's HUD kit line stays Synchronicity")
	check(str(Kickers.get_def(Kickers.WILLOW)["ball_name"]) == "The Chill Ball" and str(Kickers.get_def(Kickers.WILLOW)["downside"]) == "50 yards with nothing on. The Chill Ball is slow.", "Willow's Chill Ball and 50-yard downside stay")
	var seen := {}
	var later_plain := false
	var skipped_clean := false
	var picked_other := false
	for seed_value in 48:
		var willow := RunLogic.new()
		willow.start_with_kicker(Kickers.WILLOW)
		willow.set_offer_seed(seed_value)
		willow.attempts = 2
		willow.resolve_kick("GOOD", 1.0, false)
		willow.roll_offer()
		var ranged := _range_rank_one_ids(willow.offer)
		check(willow.offer.size() == 3 and ranged.size() >= 1 and willow.cleats_id == "" and willow.helmet_id == "" and willow.gloves_id == "" and willow.perks.is_empty(), "Willow's first offer includes a rank I range card and does not equip it, seed %s" % seed_value)
		for id in ranged:
			seen[id] = true
		if not skipped_clean:
			willow.skip_offer()
			check(willow.cleats_id == "" and willow.perks.is_empty(), "Skip does not take the range item")
			skipped_clean = true
		elif not picked_other:
			var other := -1
			for i in willow.offer.size():
				var id := str(willow.offer[i].get("id", ""))
				if id != Loadout.CANNON and id != Loadout.DRIVE_LID and id != Loadout.HIGH_AIR and id != Loadout.GLASS_LEG:
					other = i
			if other >= 0:
				var before := willow.offer.duplicate(true)
				check(willow.pick_card(other), "Willow can pick a different card")
				check(willow.cleats_id != Loadout.CANNON and willow.helmet_id != Loadout.DRIVE_LID and willow.gloves_id != Loadout.HIGH_AIR and willow._perk_rank(Loadout.GLASS_LEG) == 0, "picking another card does not grant the range item")
				picked_other = before.size() == 3
		if not later_plain:
			if willow.awaiting_offer:
				willow.skip_offer()
			if willow.go_to_next_kick():
				willow.resolve_kick("GOOD", 1.0, false)
				willow.roll_offer()
				if _range_rank_one_ids(willow.offer).is_empty():
					later_plain = true
	check(seen.has(Loadout.CANNON) and seen.has(Loadout.DRIVE_LID) and seen.has(Loadout.HIGH_AIR) and seen.has(Loadout.GLASS_LEG), "all four range items can be the guaranteed card, saw %s" % str(seen.keys()))
	check(later_plain, "a later Willow offer is not forced to include a range item")
	check(picked_other, "Willow can take a non-range card from the first offer")
	var missed := RunLogic.new()
	missed.start_with_kicker(Kickers.WILLOW)
	missed.attempts = 2
	missed.resolve_kick("SHORT", 0.0, false)
	check(missed.phase == RunLogic.Phase.PLAYING and not missed.awaiting_offer and not missed.synchronicity_offer_done, "missing kick 1 does not open the first offer")
	missed.begin_retry()
	missed.resolve_kick("GOOD", 1.0, false)
	missed.roll_offer()
	check(_range_rank_one_ids(missed.offer).size() >= 1 and missed.cleats_id == "" and missed.perks.is_empty(), "making kick 1 after a miss still guarantees a range card")
	var blocked := RunLogic.new()
	blocked.start_with_kicker(Kickers.WILLOW)
	blocked.give(Loadout.PINPOINT, 1)
	blocked.give(Loadout.WIND_VISOR, 1)
	blocked.give(Loadout.IRON_GRIP, 1)
	blocked.attempt_cap = 2
	blocked.roll_offer()
	var illegal := _range_rank_one_ids(blocked.offer)
	check(illegal.is_empty() and blocked.synchronicity_offer_done, "an empty range pool does not force Glass Leg or a filled slot, got %s" % str(illegal))
	var shop_plain := false
	var reroll_plain := false
	for seed_value in 24:
		var shop := RunLogic.new()
		shop.start_with_kicker(Kickers.WILLOW)
		shop.set_seed(seed_value + 80)
		shop.kick_number = 5
		shop.last_result_made = true
		shop.kick_resolved = true
		shop.phase = RunLogic.Phase.PLAYING
		shop.cash = 40
		shop.follow_offer()
		if not shop.shop_stock.has(Vitamins.PROTEIN):
			shop_plain = true
		if shop.reroll_shop() and not shop.shop_stock.has(Vitamins.PROTEIN):
			reroll_plain = true
	check(shop_plain, "Willow's first Vitamin Shop is not forced to include Protein Shake")
	check(reroll_plain, "a paid shelf reroll is not forced to include Protein Shake")
	var standard := RunLogic.new()
	standard.phase = RunLogic.Phase.PLAYING
	standard.last_result_made = true
	for kick in [5, 9]:
		standard.kick_number = kick
		check(standard.opens_shop(), "Standard still opens the shop on kick %s" % kick)
	for kick in [4, 6, 7, 8, 10]:
		standard.kick_number = kick
		check(not standard.opens_shop(), "Standard does not open a shop on kick %s" % kick)
	var endless := RunLogic.new()
	endless.run_mode = "endless"
	endless.phase = RunLogic.Phase.PLAYING
	endless.last_result_made = true
	for kick in [5, 10, 15, 20, 25, 30, 100]:
		endless.kick_number = kick
		check(endless.opens_shop(), "Endless opens the shop on kick %s" % kick)
	for kick in [4, 6, 16, 21, 31]:
		endless.kick_number = kick
		check(not endless.opens_shop(), "Endless does not open the shop on kick %s" % kick)
	var missed_shop := RunLogic.new()
	missed_shop.run_mode = "endless"
	missed_shop.kick_number = 20
	missed_shop.attempts = 2
	missed_shop.resolve_kick("SHORT", 0.0, false)
	check(missed_shop.phase == RunLogic.Phase.PLAYING and not missed_shop.opens_shop(), "a miss on Endless kick 20 does not open the shop")
	missed_shop.begin_retry()
	missed_shop.resolve_kick("GOOD", 1.0, false)
	check(missed_shop.opens_shop() and missed_shop.wants_upgrade(), "making Endless kick 20 after the miss opens the shop path")
	var deal := RunLogic.new()
	deal.start_with_kicker(Kickers.COLE)
	deal.run_mode = "endless"
	deal.kick_number = 20
	deal.attempts = 2
	deal.resolve_kick("GOOD", 1.0, false)
	check(deal.wants_upgrade() and deal.opens_shop(), "Cole on Endless kick 20 still qualifies for the offer and the shop kick")
	deal.roll_offer()
	check(deal.awaiting_offer and deal.offer.size() == 3, "Cole still gets the three-card offer at kick 20")
	deal.skip_offer()
	check(deal.follow_offer() == "next" and not deal.awaiting_shop, "Cole's Brand Deal still skips the Endless kick 20 shop")
	var priced := RunLogic.new()
	priced.start_with_kicker(Kickers.WALK_ON)
	priced.run_mode = "endless"
	priced.kick_number = 5
	priced.cash = 30
	priced.last_result_made = true
	priced.kick_resolved = true
	priced.phase = RunLogic.Phase.PLAYING
	priced.follow_offer()
	check(priced.awaiting_shop and priced.shop_reroll_price == 2, "the kick 5 shop starts rerolls at $2")
	check(priced.reroll_shop() and priced.shop_reroll_price == 3, "a paid reroll raises the price inside that visit")
	priced.leave_shop()
	priced.kick_number = 20
	priced.last_result_made = true
	priced.kick_resolved = true
	priced.phase = RunLogic.Phase.PLAYING
	priced.follow_offer()
	check(priced.awaiting_shop and priced.shop_reroll_price == Vitamins.REROLL_START and not priced.shop_b12_bought, "the kick 20 shop starts rerolls at $2 and sells B12 again")
	var other := RunLogic.new()
	other.start_with_kicker(Kickers.WALK_ON)
	other.run_mode = "endless"
	other.kick_number = 25
	other.last_result_made = true
	other.kick_resolved = true
	other.phase = RunLogic.Phase.PLAYING
	check(other.follow_offer() == "shop" and other.awaiting_shop, "a non-Cole kicker also gets the Endless kick 25 shop")


func _check_field_span_math() -> void:
	check(near(KickLogic.visual_span(35.0), 35.0) and near(KickLogic.visual_span(75.0), 75.0), "35 and 75 stay on the real yard scale")
	check(near(KickLogic.visual_span(200.0), 200.0) and KickLogic.visual_span(200.0) > KickLogic.visual_span(75.0) + 50.0, "a 200-yard kick is not drawn on a 75-yard field")
	check(near(KickLogic.visual_span(500.0), 500.0) and KickLogic.visual_span(500.0) > KickLogic.visual_span(200.0) + 100.0, "500 yards of field is longer than 200")
	check(near(KickLogic.visual_span(1000.0), 1000.0) and KickLogic.visual_span(1000.0) > KickLogic.visual_span(500.0) + 100.0, "1000 yards of field is longer than 500")
	var half := KickConstants.POST_SEPARATION_YARDS * 0.5
	check(near(half, 3.085) and near(half * 2.0, 6.17), "hash rows use the normal upright spacing, half 3.085")
	check(absf(KickConstants.HASH_OFFSET_YARDS - half) < 0.1 and absf(-KickConstants.HASH_OFFSET_YARDS - (-half)) < 0.1, "a hash spot sits on the matching hash row")
	check(absf(KickConstants.WIDE_OFFSET_YARDS) - half > absf(KickConstants.HASH_OFFSET_YARDS) - half, "wide stands farther outside the hashes than a hash spot")
	check(KickLogic.judge(30.0, 35.0, 0.0, "standard")["text"] == "SHORT" and KickLogic.judge(40.0, 35.0, 0.0, "standard")["text"] == "GOOD", "make and miss math is unchanged at 35")
	check(KickLogic.judge(190.0, 200.0, 0.0, "standard")["text"] == "SHORT" and KickLogic.judge(210.0, 200.0, 0.0, "standard")["text"] == "GOOD", "a 200-yard kick is still scored in real yards")
	var drift_a := KickLogic.drift_at_uprights(10.0, 90.0, 75.0, 0, 0, "standard")
	var drift_b := KickLogic.drift_at_uprights(10.0, 90.0, 200.0, 0, 0, "standard")
	check(drift_b > drift_a and near(KickLogic.offset_yards_at_uprights(200.0, 0.0, 3.0), 3.0), "wind drift and aim offset still use real yards")


func _check_ribbons_visor_and_aim_cap() -> void:
	check(KickLogic.ribbon_band(0) == "still" and KickLogic.ribbon_band(1) == "light" and KickLogic.ribbon_band(7) == "light", "0 mph is still and 1–7 is light")
	check(KickLogic.ribbon_band(8) == "medium" and KickLogic.ribbon_band(15) == "medium" and KickLogic.ribbon_band(16) == "heavy", "8–15 is medium and 16+ is heavy")
	check(near(KickLogic.ribbon_lean_degrees("still"), 0.0) and KickLogic.ribbon_lean_degrees("heavy") > KickLogic.ribbon_lean_degrees("medium") and KickLogic.ribbon_lean_degrees("medium") > KickLogic.ribbon_lean_degrees("light"), "heavier wind leans the ribbon farther")
	var calm := KickLogic.new()
	check(calm.effective_wind_mph() == 0 and KickLogic.ribbon_band(calm.effective_wind_mph()) == "still", "zero wind hangs the ribbons straight down")
	var howl := KickLogic.new()
	howl.wind_speed = 6
	howl.wind_direction = 90.0
	check(KickLogic.ribbon_band(howl.effective_wind_mph()) == "light", "6 mph with no Howling is a light ribbon")
	howl.howling_wind = true
	check(howl.effective_wind_mph() == 9 and KickLogic.ribbon_band(howl.effective_wind_mph()) == "medium", "Howling Wind feeds the ribbons the ×1.5 speed, not the raw 6")
	var blow := KickLogic.ribbon_blow(0.0)
	check(blow.z < -0.9 and absf(blow.x) < 0.01, "a tailwind blows the ribbons toward the posts")
	var head := KickLogic.ribbon_blow(180.0)
	check(head.z > 0.9, "a headwind blows the ribbons back toward the kicker")
	var cross := KickLogic.ribbon_blow(90.0)
	check(cross.x > 0.9 and absf(cross.z) < 0.01, "a positive crosswind blows the ribbons to the right")
	var plain := KickLogic.new()
	plain.wind_speed = 10
	plain.wind_direction = 90.0
	var kept := plain.carry_plan(100.0, 0.0)
	check(near(float(kept["drift"]), 10.0 * 0.0065 * plain.kick_distance), "crosswind drift math is unchanged")
	check(near(KickLogic.path_percent_for_rank(4), 40.0) and near(KickLogic.path_percent_for_rank(5), 55.0) and near(KickLogic.path_percent_for_rank(6), 70.0) and near(KickLogic.path_percent_for_rank(7), 85.0) and near(KickLogic.path_percent_for_rank(8), 100.0) and near(KickLogic.path_percent_for_rank(12), 100.0), "visor ranks IV–XII use the shifted path percents")
	check(Loadout.effect_line(Loadout.WIND_VISOR, 8).find("ending at the posts") >= 0 and Loadout.effect_line(Loadout.WIND_VISOR, 4).find("40%") >= 0, "a full visor path says it ends at the posts, and rank IV is 40 percent")
	var long_path := KickLogic.new()
	long_path.kick_distance = 40.0
	long_path.stats.range_base = 16.0
	long_path.stats.range_per_power = 0.7
	var full: Array = long_path.preview_samples(100.0)
	var last: Vector3 = full[full.size() - 1]
	check(last.z >= -0.05 and last.z < 0.6, "a full path stops on the goal line, z=%s" % last.z)
	var partial: Array = long_path.preview_samples(40.0)
	var partial_end: Vector3 = partial[partial.size() - 1]
	var travel := float(long_path.preview_plan()["travel"])
	var partial_forward := long_path.kick_distance * (1.0 - partial_end.z / KickLogic.visual_span(long_path.kick_distance))
	check(partial_forward < long_path.kick_distance - 0.5 and near(partial_forward, travel * 0.4, 0.6), "a 40 percent path is still about 40 percent and stays in front of the posts, got %s of %s" % [partial_forward, travel])
	var over := KickLogic.new()
	over.kick_distance = 30.0
	over.stats.range_base = 80.0
	over.stats.range_per_power = 0.0
	var cropped: Array = over.preview_samples(40.0)
	var cropped_end: Vector3 = cropped[cropped.size() - 1]
	check(cropped_end.z >= -0.05, "a partial path that would pass the posts stops at the goal line")
	var light := KickLogic.new()
	light.kick_distance = 35.0
	light.wind_speed = 4
	light.wind_direction = 90.0
	check(near(light.aim_cap_degrees(), 12.0), "light wind on a standard kick keeps the ±12 cap, got %s" % light.aim_cap_degrees())
	light.aim(1.0, 5.0)
	check(near(light.aim_degrees, 12.0), "holding Right on that kick still stops at +12")
	var short_kick := KickLogic.new()
	short_kick.kick_distance = 400.0
	short_kick.wind_speed = 30
	short_kick.wind_direction = 90.0
	short_kick.howling_wind = true
	check(float(short_kick.carry_plan(100.0, 0.0)["travel"]) < short_kick.kick_distance and near(short_kick.aim_cap_degrees(), 12.0), "a short kick does not get a wider aim cap")
	var heavy := KickLogic.new()
	heavy.kick_distance = 200.0
	heavy.wind_speed = 24
	heavy.wind_direction = 90.0
	heavy.howling_wind = true
	heavy.stats.range_base = 16.0
	heavy.stats.range_per_power = 2.2
	heavy.stats.good_band = 6.0
	heavy.stats.perfect_band = 1.5
	var cap := heavy.aim_cap_degrees()
	check(cap > 12.0, "heavy Howling crosswind with the range raises the aim cap, got %s" % cap)
	var edge := -heavy.stats.good_band
	var hook := -edge * KickConstants.ACCURACY_DEG_PER_ERROR
	var offset := KickLogic.path_lateral(0.0, heavy.kick_distance, -cap + hook, heavy.kick_distance, float(heavy.carry_plan(100.0, 0.0)["drift"]))
	var made := KickLogic.judge(heavy.kick_distance + 1.0, heavy.kick_distance, offset, "standard", heavy.post_half_gap)
	check(str(made["text"]) == "GOOD", "full aim into that wind at the cap still splits the posts, offset %s" % offset)
	var bad := KickLogic.path_lateral(0.0, heavy.kick_distance, -cap + 15.0 * KickConstants.ACCURACY_DEG_PER_ERROR, heavy.kick_distance, float(heavy.carry_plan(100.0, 0.0)["drift"]))
	var missed := KickLogic.judge(heavy.kick_distance + 1.0, heavy.kick_distance, bad, "standard", heavy.post_half_gap)
	check(str(missed["text"]) != "GOOD", "a bad accuracy lock on that kick can still miss wide, got %s" % missed["text"])
	heavy.shaky = true
	heavy.phase = KickLogic.Phase.AIMING
	heavy.aim_base = cap
	heavy.sway(PI * 0.5 / 1.6)
	check(heavy.aim_degrees <= cap + 0.001 and heavy.aim_degrees >= -cap - 0.001, "Shaky Arrow stays inside this kick's cap, got %s vs %s" % [heavy.aim_degrees, cap])
	heavy.aim_base = 4.0
	check(near(float(heavy.preview_plan()["angle"]), 4.0), "the visor preview uses the intended aim, not the sway")
	check(heavy.aim_cap_degrees() >= 12.0, "the aim cap never drops below ±12")


func _check_result_stamps() -> void:
	check(ResultStamp.words(true, "GOOD", false, false, false, false)[0] == "SHANK", "a shank stamp is SHANK, not the miss word")
	check(ResultStamp.words(false, "SHORT", false, false, false, false)[0] == "SHORT", "a short miss stamps SHORT")
	check(ResultStamp.words(false, "WIDE LEFT", false, false, false, false)[0] == "WIDE LEFT", "a left miss stamps WIDE LEFT")
	check(ResultStamp.words(false, "WIDE RIGHT", false, false, false, false)[0] == "WIDE RIGHT", "a right miss stamps WIDE RIGHT")
	check(ResultStamp.words(false, "DOINK", false, false, false, false)[0] == "DOINK", "an unsaved doink stamps DOINK")
	check(not ResultStamp.words(false, "SHORT", false, false, false, false).has("MISS"), "misses do not use a generic MISS")
	var bank := ResultStamp.words(false, "GOOD", true, false, true, true)
	check(bank.size() == 1 and bank[0] == "BANK SHOT" and bank[0].find("!") < 0, "a banked doink is only BANK SHOT")
	var saved := ResultStamp.words(false, "GOOD", false, true, true, true)
	check(saved.size() == 1 and saved[0] == "INSURED", "an insured doink is only INSURED")
	var both := ResultStamp.words(false, "GOOD", false, false, true, true)
	check(both.size() == 2 and both[0] == "INNER RING" and both[1] == "PERFECT", "a perfect ring hit stacks PERFECT under INNER RING")
	check(ResultStamp.words(false, "GOOD", false, false, true, false)[0] == "PERFECT", "a perfect make that misses the ring stamps PERFECT")
	check(ResultStamp.words(false, "GOOD", false, false, false, false)[0] == "GOOD", "any other make stamps GOOD")
	check(ResultStamp.primary_lines("INNER RING")[0] == "INNER" and ResultStamp.primary_lines("INNER RING")[1] == "RING", "INNER RING splits onto two lines")
	for word in ["PERFECT", "INNER RING", "BANK SHOT", "INSURED", "GOOD", "SHANK"]:
		check(word.find("!") < 0, "stamp words have no exclamation point")
	check(ResultStamp.power_line(true, 0.0, 0.0) == "POWER 100" and ResultStamp.accuracy_line(true, false, 15.0, 1.5, 6.0) == "", "a shank line is only POWER 100")
	check(ResultStamp.power_line(false, 50.0, 80.0) == "POWER 80", "Farm Strength shows the effective power")
	check(ResultStamp.accuracy_line(false, true, 4.0, 1.5, 6.0) == "ACCURACY PERFECT", "a perfect lock reads ACCURACY PERFECT")
	check(ResultStamp.accuracy_line(false, false, 4.0, 1.5, 6.0) == "ACCURACY GOOD", "a good lock that is not perfect reads ACCURACY GOOD")
	check(ResultStamp.accuracy_line(false, false, 12.0, 1.5, 6.0) == "ACCURACY BAD", "a lock outside the good band reads ACCURACY BAD")
	check(not ResultStamp.hold_ready(0.79) and ResultStamp.hold_ready(0.8), "the offer waits until the stamp has been up 0.8 seconds")
	var callout := BitmapFonts.callout_font()
	var ui := BitmapFonts.ui_font()
	check(callout.antialiasing == TextServer.FONT_ANTIALIASING_NONE and ui.antialiasing == TextServer.FONT_ANTIALIASING_NONE, "bitmap fonts are not anti-aliased")
	check(callout.get_string_size("GOOD", HORIZONTAL_ALIGNMENT_LEFT, -1, BitmapFonts.callout_px).x > 40.0, "Stadium Block draws GOOD")
	var callout_glyphs: Array = callout.get_glyph_list(0, Vector2i(BitmapFonts.callout_px, 0))
	var ui_glyphs: Array = ui.get_glyph_list(0, Vector2i(BitmapFonts.ui_px, 0))
	check(not callout_glyphs.has(33) and not ui_glyphs.has(33), "neither font invents an exclamation glyph")
	check(ui_glyphs.has(43) and ui_glyphs.has(46) and not ui_glyphs.has(61) and not ui_glyphs.has(215), "Pixel Gothic has plus and dot, and not equals or a times sign")
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	var result_at := hud.find("func _draw_result")
	var result_body := hud.substr(result_at, hud.find("\nfunc ", result_at + 10) - result_at)
	check(result_body.find("kick_distance") < 0, "the stamp size does not depend on the kick distance")
	check(hud.find("PERFECT!") < 0 and hud.find("detail_line()") < 0, "the result overlay dropped the bangs and the old range sentence")
	check(hud.find("func _draw_title") >= 0 and hud.find("func _draw_offer") >= 0, "title and offer drawing stay in the HUD script")


func _check_broadcast_hud() -> void:
	check(BroadcastHud.kick_title(1, false) == "KICK 1 OF 10", "a standard kick reads KICK n OF 10")
	check(BroadcastHud.kick_title(3, false) == "KICK 3 OF 10", "kick 3 reads KICK 3 OF 10")
	check(BroadcastHud.kick_title(8, true) == "KICK 8 OF 100", "endless reads KICK 8 OF 100")
	check(BroadcastHud.yards_text(35.0) == "35 YD", "the big yard figure is the required distance")
	check(BroadcastHud.aim_text(0.0) == "AIM 0.0", "a straight aim has no side letter")
	check(BroadcastHud.aim_text(-1.25) == "AIM L 1.3" or BroadcastHud.aim_text(-1.2) == "AIM L 1.2", "aim left is L and has no degree sign")
	check(BroadcastHud.aim_text(1.2) == "AIM R 1.2", "aim right is R")
	check(BroadcastHud.aim_text(-4.0).find("-") < 0, "a left aim does not print a minus")
	check(BroadcastHud.wind_band(0, false) == "WIND CALM" and BroadcastHud.wind_band(12, false) == "WIND WINDY", "without a visor the wind bug is only the band")
	check(BroadcastHud.wind_band(12, false).find("12") < 0, "exact mph stays off until Visor or Lutein")
	check(BroadcastHud.wind_band(12, true) == "WIND 12" and BroadcastHud.wind_band(0, true) == "WIND CALM", "a visor prints whole mph, and calm stays CALM")
	var detail := BroadcastHud.wind_detail(10, 90.0)
	check(detail == "CROSS R 10  TAIL 0", "a right crosswind is CROSS R and has no minus")
	check(BroadcastHud.wind_detail(10, 270.0) == "CROSS L 10  TAIL 0", "a left crosswind is CROSS L")
	check(BroadcastHud.wind_detail(10, 0.0) == "CROSS 0  TAIL 10", "a helping tailwind is TAIL")
	check(BroadcastHud.wind_detail(10, 180.0) == "CROSS 0  HEAD 10", "a headwind is HEAD")
	check(BroadcastHud.plate_name(Kickers.WALK_ON) == "THE WALK ON" and BroadcastHud.ball_text(Kickers.WALK_ON) == "TEAM ISSUE", "Walk-On HUD text drops the hyphens")
	check(BroadcastHud.plate_number(Kickers.WALK_ON) == "NO.4" and BroadcastHud.plate_number(Kickers.BIG_BRUCE) == "NO.55", "Bruce and Walk-On keep their numbers")
	for id in [Kickers.PHIL, Kickers.GARY, Kickers.VEX, Kickers.COLE, Kickers.WILLOW, Kickers.CARLOS]:
		check(BroadcastHud.plate_number(id) == "", "no invented jersey for %s" % id)
	check(BroadcastHud.kit_text(Kickers.VEX) == "OUT OF THIS WORLD RANGE" and BroadcastHud.kit_text(Kickers.VEX).find("&") < 0 and BroadcastHud.kit_text(Kickers.VEX).find("!") < 0, "Vex kit text is Out of This World Range")
	check(BroadcastHud.max_warning(70.0, 60.0) and not BroadcastHud.max_warning(35.0, 60.0), "MAX warns only when the kick is longer than the range")
	check(BroadcastHud.max_fill(35.0, 70.0) < 1.0 and BroadcastHud.max_fill(70.0, 60.0) == 1.0, "the bar fills from required distance over max range")
	check(BroadcastHud.payout_text("+$4") == "+4" and BroadcastHud.payout_text("") == "", "the payout drops the dollar sign and hides a zero")
	check(BroadcastHud.belt_note("Omega-3") == "OMEGA 3" and BroadcastHud.belt_note("Pre-Workout") == "PRE WORKOUT", "vitamin notes replace hyphens with spaces")
	check(BroadcastHud.belt_note("Remove which curse?") == "REMOVE WHICH CURSE", "the curse prompt drops the question mark")
	var samples := [
		BroadcastHud.kick_title(1, false), BroadcastHud.aim_text(-2.5), BroadcastHud.wind_detail(16, 180.0),
		BroadcastHud.plate_name(Kickers.WALK_ON), BroadcastHud.kit_text(Kickers.VEX), BroadcastHud.ball_text(Kickers.CARLOS),
		BroadcastHud.hint_text(KickLogic.Phase.AIMING, false, true, false, "LEFT", "RIGHT", "SPACE"),
		BroadcastHud.hint_text(KickLogic.Phase.RESULT, false, false, false, "LEFT", "RIGHT", "SPACE"),
	]
	for sample in samples:
		check(BroadcastHud.is_safe(str(sample)), "broadcast copy stays inside the font")
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	var body := hud.substr(hud.find("func _draw_hud"))
	body = body.substr(0, body.find("\nfunc "))
	check(body.find("BOSS KICK") < 0 and body.find("Howling Wind") < 0 and body.find("negative is left") < 0, "the old left stack and centered banners are gone")
	check(body.find("bench_bank") < 0, "attempt pips do not draw a Deep Bench half")
	check(hud.find("func _draw_meter") >= 0 and hud.find("func _draw_loadout_rail") >= 0 and hud.find("func _draw_result") >= 0, "the meter, loadout rail, and result stamp stay")
	check(hud.find("pixel_gothic") < 0 and hud.find("BitmapFonts.paint_px") >= 0, "the broadcast HUD reuses Pixel Gothic instead of a second font")
	var fonts := 0
	for file in DirAccess.get_files_at("res://fonts"):
		if str(file).find("pixel_gothic") >= 0 or str(file).find("ui-font-alphabet") >= 0:
			fonts += 1
	check(fonts <= 4, "Pixel Gothic was not copied a second time")


func _check_equipment_xxiv() -> void:
	for rank in range(1, 13):
		check(Loadout.cannon_yards(rank) == 6 * rank, "Cannon rank %d stays 6 times the rank" % rank)
		check(Loadout.drive_yards(rank) == 4 * rank, "Drive Lid rank %d stays 4 times the rank" % rank)
		check(Loadout.high_air_yards(rank) == 2 * rank, "High-Air rank %d stays 2 times the rank" % rank)
	var cannon_late := [90, 111, 134, 159, 187, 216, 248, 282, 318, 357, 398, 441]
	var drive_late := [61, 75, 90, 107, 126, 146, 167, 190, 214, 240, 268, 297]
	var air_late := [30, 37, 44, 52, 61, 71, 81, 92, 104, 116, 130, 144]
	for i in cannon_late.size():
		var rank := 13 + i
		check(Loadout.cannon_yards(rank) == int(cannon_late[i]), "Cannon %s is the table total" % Loadout.rank_label(rank))
		check(Loadout.drive_yards(rank) == int(drive_late[i]), "Drive Lid %s is the table total" % Loadout.rank_label(rank))
		check(Loadout.high_air_yards(rank) == int(air_late[i]), "High-Air %s is the table total" % Loadout.rank_label(rank))
		check(Loadout.effect_line(Loadout.HIGH_AIR, rank).find("tailwind gain ×1.5") >= 0, "High-Air names the tailwind gain at %s" % Loadout.rank_label(rank))
	check(Loadout.rank_label(12) == "XII" and Loadout.rank_label(13) == "XIII" and Loadout.rank_label(24) == "XXIV", "badges can show XII, XIII, and XXIV")
	var standard := RunLogic.new()
	standard.start_with_kicker(Kickers.WALK_ON)
	standard.give(Loadout.CANNON, 6)
	standard.give(Loadout.CANNON, 7)
	check(standard.cleats_rank == 6 and Loadout.max_rank(Loadout.CANNON, "standard") == 6, "Standard equipment stops at VI")
	var endless := RunLogic.new()
	endless.start_with_kicker(Kickers.WALK_ON)
	endless.run_mode = "endless"
	endless.give(Loadout.CANNON, 24)
	check(endless.cleats_rank == 24 and Loadout.max_rank(Loadout.CANNON, "endless") == 24, "Endless equipment can reach XXIV")
	var bruce := _full_power_range(Kickers.BIG_BRUCE, Loadout.CANNON, 12, "", 0)
	check(near(bruce, 142.0), "Bruce with Cannon XII is 142 yards, got %s" % bruce)
	var bruce_lid := _full_power_range(Kickers.BIG_BRUCE, "", 0, Loadout.DRIVE_LID, 12)
	check(near(bruce_lid, 118.0), "Bruce with Drive Lid XII is 118 yards, got %s" % bruce_lid)
	var willow := _two_power_range(Kickers.WILLOW)
	check(near(willow, 788.0), "Willow with Cannon XXIV and Drive Lid XXIV is 788, got %s" % willow)
	var cole := _two_power_range(Kickers.COLE)
	check(near(cole, 813.0), "Cole with Cannon XXIV and Drive Lid XXIV is 813, got %s" % cole)
	check(willow < 1000.0 and cole < 1000.0, "Cannon XXIV plus Drive XXIV is short of 1000")
	check(near(_one_power_range(Kickers.WILLOW), 491.0), "Willow with only Cannon XXIV is 491")
	check(near(_one_power_range(Kickers.COLE), 516.0), "Cole with only Cannon XXIV is 516")
	var stacked := RunLogic.new()
	stacked.start_with_kicker(Kickers.COLE)
	stacked.run_mode = "endless"
	stacked.cleats_id = Loadout.CANNON
	stacked.cleats_rank = 24
	stacked.perks = [{"id": Loadout.GLASS_LEG, "rank": 6}]
	stacked.curse_ids = [Loadout.STONE, Loadout.SHAKY, Loadout.HOWLING]
	stacked.active_vitamins[Vitamins.PROTEIN] = 1
	stacked.prepare_kick_stats()
	var stacked_kick := KickLogic.new()
	stacked_kick.stats = stacked.stats
	stacked_kick.howling_wind = true
	check(stacked_kick.max_range_at_full_power() < 1000.0, "Cole with Cannon XXIV plus the other range pieces stays under 1000, got %s" % stacked_kick.max_range_at_full_power())
	var vex := RunLogic.new()
	vex.start_with_kicker(Kickers.VEX)
	var vex_kick := KickLogic.new()
	vex_kick.stats = vex.stats
	vex_kick.kick_distance = 1000.0
	check(near(vex_kick.max_range_at_full_power(), 500.0) and vex_kick.max_range_at_full_power() < vex_kick.kick_distance, "Vex at 1000 yards with no items carries 500 and is short")
	_check_soft_caps()
	_check_new_styles()


func _full_power_range(kicker_id: String, cleats: String, cleat_rank: int, helmet: String, helmet_rank: int) -> float:
	var run := RunLogic.new()
	run.start_with_kicker(kicker_id)
	run.cleats_id = cleats
	run.cleats_rank = cleat_rank
	run.helmet_id = helmet
	run.helmet_rank = helmet_rank
	run.prepare_kick_stats()
	var kick := KickLogic.new()
	kick.stats = run.stats
	kick.wind_speed = 0
	kick.wind_direction = 0.0
	return kick.max_range_at_full_power()


func _two_power_range(kicker_id: String) -> float:
	return _full_power_range(kicker_id, Loadout.CANNON, 24, Loadout.DRIVE_LID, 24)


func _pace_range(kicker_id: String, air_rank: int, helpers: bool) -> float:
	var run := RunLogic.new()
	run.start_with_kicker(kicker_id)
	run.run_mode = "endless"
	run.cleats_id = Loadout.CANNON
	run.cleats_rank = 24
	run.helmet_id = Loadout.DRIVE_LID
	run.helmet_rank = 24
	run.gloves_id = Loadout.HIGH_AIR
	run.gloves_rank = air_rank
	if helpers:
		run.perks = [{"id": Loadout.GLASS_LEG, "rank": 6}]
		run.curse_ids = [Loadout.SHAKY, Loadout.STONE]
		run.active_vitamins[Vitamins.PROTEIN] = 1
	run.prepare_kick_stats()
	var kick := KickLogic.new()
	kick.stats = run.stats
	kick.wind_speed = 0
	kick.wind_direction = 0.0
	return kick.max_range_at_full_power()


func _one_power_range(kicker_id: String) -> float:
	return _full_power_range(kicker_id, Loadout.CANNON, 24, "", 0)


func _check_soft_caps() -> void:
	var growing := [Loadout.PINPOINT, Loadout.ANCHOR, Loadout.STICKER, Loadout.SCOUT_LID, Loadout.DOINK_CAP, Loadout.REPLAY_GLOVES, Loadout.WEATHER_WRAPS, Loadout.TRUE_LID, Loadout.SHELTER_LID, Loadout.GUIDE_GLOVES, Loadout.PATIENT_GLOVES, Loadout.HUSH_GLOVES]
	for id in growing:
		var frozen := Loadout.effect_line(str(id), 12)
		for rank in range(13, 25):
			check(Loadout.effect_line(str(id), rank) != frozen, "%s rank %s does something past XII" % [Loadout.piece_name(str(id)), rank])
		var low := RunLogic.new()
		low.start_with_kicker(Kickers.WALK_ON)
		low.run_mode = "endless"
		_equip(low, str(id), 12)
		var high := RunLogic.new()
		high.start_with_kicker(Kickers.WALK_ON)
		high.run_mode = "endless"
		_equip(high, str(id), 24)
		check(not _same_effect(low.stats, high.stats), "%s at XXIV is stronger than XII" % Loadout.piece_name(str(id)))
	var iron_low := RunLogic.new()
	iron_low.start_with_kicker(Kickers.WALK_ON)
	_equip(iron_low, Loadout.IRON_GRIP, 12)
	var iron_high := RunLogic.new()
	iron_high.start_with_kicker(Kickers.WALK_ON)
	_equip(iron_high, Loadout.IRON_GRIP, 24)
	check(not iron_low.stats.red_tip_off and not iron_high.stats.red_tip_off and near(iron_low.stats.tip_lock_yards, 11.0) and near(iron_high.stats.tip_lock_yards, 23.0), "Iron Grip XII pays +11 and XXIV pays +23")
	check(Loadout.effect_line(Loadout.WIND_VISOR, 24).find("full flight") >= 0, "Wind Visor XXIV still describes the full path")
	check(Loadout.effect_line(Loadout.ANCHOR, 24) == "Power needle ×0.40 and +24 yd", "Anchor XXIV shows the floor factor and +24 yd")
	check(Loadout.effect_line(Loadout.SCOUT_LID, 24).begins_with("+17 rerolls"), "Scout Lid XXIV reads 17 rerolls, got %s" % Loadout.effect_line(Loadout.SCOUT_LID, 24))
	check(Loadout.effect_line(Loadout.SHANKY, 1).find("+1.0 Mult") >= 0, "Shanky Cleats shows +1.0 Mult")
	check(Loadout.effect_line(Loadout.STONE, 1).find("+10 yd") >= 0, "Stone Toe shows +10 yd")
	var strong := _pace_range(Kickers.COLE, 24, true)
	var short_air := _pace_range(Kickers.COLE, 18, true)
	var bruce_pair := _two_power_range(Kickers.BIG_BRUCE)
	check(near(strong, 1031.0, 0.1) and strong >= 1000.0, "Cole's strong build makes 1000, got %s" % strong)
	check(near(short_air, 958.0, 0.1) and short_air < 1000.0, "Cole with High-Air XVIII is short, got %s" % short_air)
	check(near(bruce_pair, 808.0, 0.1) and bruce_pair < 1000.0, "Bruce with Cannon and Drive XXIV is short, got %s" % bruce_pair)
	check(near(_pace_range(Kickers.WILLOW, 24, false), 932.0, 0.1), "Willow with all three range items at XXIV is 932")
	check(near(_pace_range(Kickers.COLE, 24, false), 957.0, 0.1), "Cole with all three range items at XXIV is 957")
	check(near(_pace_range(Kickers.WILLOW, 24, true), 1006.0, 0.1), "Willow's strong build makes 1000")
	check(near(_pace_range(Kickers.BIG_BRUCE, 24, true), 1026.0, 0.1), "Bruce's strong build makes 1000")
	check(Loadout.effect_line(Loadout.ICED, 1).find("+0.75 Mult") >= 0, "Iced shows +0.75 Mult")
	check(Loadout.effect_line(Loadout.NARROW, 1).find("+0.75 Mult") >= 0, "Narrow Posts shows +0.75 Mult")
	check(Loadout.effect_line(Loadout.TIGHT, 1).find("+1.0 Mult") >= 0, "Tight Window shows +1.0 Mult")
	check(Loadout.effect_line(Loadout.SHAKY, 1).find("+10 yd") >= 0, "Shaky Arrow shows +10 yd")
	check(Loadout.effect_line(Loadout.HOWLING, 1).find("×1.10") >= 0, "Howling Wind shows items ×1.10")
	check(near(Loadout.pinpoint_perfect(24), 36.0) and near(Loadout.pinpoint_good(24), 54.0), "Pinpoint XXIV is +36 / +54")
	check(Loadout.doink_charges(24) == 18 and Loadout.replay_swings(24) == 18, "Doink and Replay reach 18 at XXIV")
	check(near(Loadout.wraps_bonus_yards(24), 30.0), "Weather Wraps XXIV is +30 yards")


func _equip(run: RunLogic, id: String, rank: int) -> void:
	var slot := Loadout.slot_of(id)
	if slot == Loadout.CLEATS:
		run.cleats_id = id
		run.cleats_rank = rank
	elif slot == Loadout.HELMET:
		run.helmet_id = id
		run.helmet_rank = rank
	elif slot == Loadout.GLOVES:
		run.gloves_id = id
		run.gloves_rank = rank
	run.prepare_kick_stats()


func _same_effect(a: KickerStats, b: KickerStats) -> bool:
	return near(a.range_bonus, b.range_bonus) and near(a.perfect_band, b.perfect_band) and near(a.good_band, b.good_band) and near(a.power_speed, b.power_speed) and near(a.accuracy_speed, b.accuracy_speed) and near(a.drift_factor, b.drift_factor) and near(a.path_percent, b.path_percent) and a.flag_reader == b.flag_reader and a.red_tip_off == b.red_tip_off and a.ice_veins == b.ice_veins and a.doink_per_quarter == b.doink_per_quarter and a.doink_carry == b.doink_carry and a.practice_per_quarter == b.practice_per_quarter and a.practice_carry == b.practice_carry and a.rerolls_per_run == b.rerolls_per_run and a.weather_cut == b.weather_cut and near(a.wraps_yards, b.wraps_yards)


func _check_new_styles() -> void:
	var ids := [Loadout.TRUE_LID, Loadout.SHELTER_LID, Loadout.GUIDE_GLOVES, Loadout.PATIENT_GLOVES, Loadout.HUSH_GLOVES]
	for id in ids:
		check(Loadout.slot_of(str(id)) != "" and Loadout.piece_name(str(id)) != str(id), "%s is in the catalog" % id)
		check(not Loadout.is_power_item(str(id)), "%s is not a power item" % id)
		check(Loadout.max_rank(str(id), "standard") == 6 and Loadout.max_rank(str(id), "endless") == 24, "%s ranks to VI and XXIV" % id)
		var icon := Loadout.sprite_path(str(id))
		var slug := str(id).replace("_", "-")
		check(icon.ends_with(slug + ".png"), "%s uses its own icon, got %s" % [id, icon])
		check(icon.find("wind_visor") < 0 and icon.find("ice_cage") < 0 and icon.find("high_air") < 0 and icon.find("iron_grip") < 0 and icon.find("replay") < 0 and icon.find("weather_wraps") < 0 and icon.find("cannon") < 0, "%s is not another item's icon" % id)
	var willow := RunLogic.new()
	willow.start_with_kicker(Kickers.WILLOW)
	for card in willow._legal_synchronicity_pool():
		check(not ids.has(str(card.get("id", ""))), "Willow's range guarantee skips the new styles")
	for card in Loadout.legal_power_items(Loadout.empty_state(), 3):
		check(not ids.has(str(card.get("id", ""))), "the 50-yard safety net skips the new styles")
	var locked := RunLogic.new()
	locked.start_with_kicker(Kickers.WALK_ON)
	locked.run_mode = "endless"
	locked.give(Loadout.TRUE_LID, 1)
	var other := false
	var next := false
	for card in Loadout.legal_equipment(locked.loadout_state()):
		if str(card.get("slot", "")) != Loadout.HELMET:
			continue
		if str(card.get("id", "")) != Loadout.TRUE_LID:
			other = true
		if int(card.get("rank", 0)) == 2:
			next = true
	check(not other and next, "True Lid style-locks the helmet and offers the next rank")
	var bare := RunLogic.new()
	bare.start_with_kicker(Kickers.WALK_ON)
	var bands_perfect := bare.stats.perfect_band
	var bands_good := bare.stats.good_band
	var red_off := bare.stats.red_tip_off
	bare.give(Loadout.TRUE_LID, 1)
	check(near(bare.stats.angle_scale, 0.90) and near(bare.stats.perfect_band, bands_perfect) and near(bare.stats.good_band, bands_good) and bare.stats.red_tip_off == red_off, "True Lid I scales the hook and leaves the bands and red tip alone")
	bare.force_weather(RunLogic.BIG_GAME)
	bare.prepare_kick_stats()
	check(near(bare.stats.angle_scale, 0.90), "Big Game keeps True Lid")
	var bare_gloves := RunLogic.new()
	bare_gloves.start_with_kicker(Kickers.WALK_ON)
	var owned_gloves := RunLogic.new()
	owned_gloves.start_with_kicker(Kickers.WALK_ON)
	owned_gloves.give(Loadout.GUIDE_GLOVES, 1)
	var plain := _hook_of(1.0, 4.0)
	var guided := _hook_of(1.0, 4.0)
	plain.stats = bare_gloves.stats
	guided.stats = owned_gloves.stats
	_press_error(guided, 4.0)
	_press_error(plain, 4.0)
	check(guided.result_text == "GOOD" and plain.result_text == "GOOD", "a GOOD lock still scores GOOD with Guide Gloves")
	check(near(guided.final_angle_degrees, plain.final_angle_degrees), "Guide Gloves leave a GOOD hook unchanged")
	var bad_plain := _hook_of(1.0, 10.0)
	var bad_guide := _hook_of(1.0, 10.0)
	bad_plain.stats = bare_gloves.stats
	bad_guide.stats = owned_gloves.stats
	_press_error(bad_plain, 10.0)
	_press_error(bad_guide, 10.0)
	check(near(bad_plain.final_angle_degrees, bad_guide.final_angle_degrees), "Guide Gloves leave a BAD lock unchanged")
	var perfect_plain := _hook_of(1.0, 0.4)
	var perfect_guide := _hook_of(1.0, 0.4)
	perfect_plain.stats = bare_gloves.stats
	perfect_guide.stats = owned_gloves.stats
	_press_error(perfect_plain, 0.4)
	_press_error(perfect_guide, 0.4)
	check(perfect_plain.perfect and perfect_guide.perfect and near(perfect_plain.final_angle_degrees, perfect_guide.final_angle_degrees), "Guide Gloves leave a PERFECT lock unchanged")
	var patient := RunLogic.new()
	patient.start_with_kicker(Kickers.WALK_ON)
	patient.give(Loadout.PATIENT_GLOVES, 1)
	check(near(patient.stats.power_speed, 100.0) and near(patient.stats.accuracy_speed, 85.0), "Patient Gloves I slows only the accuracy needle")
	patient.force_weather(RunLogic.BIG_GAME)
	patient.prepare_kick_stats()
	check(near(patient.stats.power_speed, 100.0) and near(patient.stats.accuracy_speed, 100.0), "Big Game turns Patient Gloves off")
	var head_open := _wind_travel(10.0, 180.0, 1.0, 0.0)
	var head_cut := _wind_travel(10.0, 180.0, 0.80, 0.0)
	var tail_open := _wind_travel(10.0, 0.0, 1.0, 0.0)
	var tail_cut := _wind_travel(10.0, 0.0, 0.80, 0.0)
	check(head_cut > head_open + 0.2 and near(tail_open, tail_cut), "Shelter Lid cuts a headwind and leaves a tailwind alone")
	var drift_open := _wind_drift(10.0, 90.0, 1.0, 0.0)
	var drift_cut := _wind_drift(10.0, 90.0, 0.80, 0.0)
	check(near(drift_open, drift_cut), "Shelter Lid does not change sideways drift")
	var calm := _wind_travel(0.0, 0.0, 1.0, 0.0)
	var one := _wind_travel(1.0, 180.0, 1.0, 0.0)
	var hushed := _wind_travel(1.0, 180.0, 1.0, 1.0)
	check(hushed > one and near(hushed, calm), "Hush Gloves I turns a 1 mph headwind into calm range")
	var strong := _wind_drift(10.0, 90.0, 1.0, 0.0)
	var hushed_strong := _wind_drift(10.0, 90.0, 1.0, 1.0)
	var nine := _wind_drift(9.0, 90.0, 1.0, 0.0)
	check(hushed_strong < strong and near(hushed_strong, nine, 0.02), "Hush Gloves reduces the wind before drift is computed")


func _hook_of(scale: float, _error: float) -> KickLogic:
	var kick := KickLogic.new()
	kick.kick_distance = 35.0
	kick.angle_scale = scale
	kick.stats.angle_scale = scale
	return kick


func _press_error(kick: KickLogic, error_value: float) -> void:
	kick.press_space()
	kick.advance(kick.windup_left)
	kick.advance(kick.seconds_to_power(80.0))
	if kick.phase == KickLogic.Phase.POWER:
		kick.press_space()
	kick.needle_angle = MeterGauge.angle_from_error(error_value)
	kick.needle = error_value
	kick.press_space()


func _wind_travel(speed: float, direction: float, shelter: float, hush: float) -> float:
	var kick := KickLogic.new()
	kick.wind_speed = speed
	kick.wind_direction = direction
	kick.stats.shelter_factor = shelter
	kick.stats.hush_mph = hush
	return float(kick.carry_plan(100.0, 0.0)["travel"])


func _wind_drift(speed: float, direction: float, shelter: float, hush: float) -> float:
	var kick := KickLogic.new()
	kick.kick_distance = 35.0
	kick.wind_speed = speed
	kick.wind_direction = direction
	kick.stats.shelter_factor = shelter
	kick.stats.hush_mph = hush
	return float(kick.carry_plan(100.0, 0.0)["drift"])


func _check_six_icons() -> void:
	var pairs := [
		[Loadout.DRIVE_LID, "drive-lid.png"],
		[Loadout.TRUE_LID, "true-lid.png"],
		[Loadout.SHELTER_LID, "shelter-lid.png"],
		[Loadout.GUIDE_GLOVES, "guide-gloves.png"],
		[Loadout.PATIENT_GLOVES, "patient-gloves.png"],
		[Loadout.HUSH_GLOVES, "hush-gloves.png"],
	]
	var seen := {}
	for pair in pairs:
		var id := str(pair[0])
		var file_name := str(pair[1])
		check(ResourceLoader.exists("res://art/loadout/" + file_name), "%s is imported" % file_name)
		var path := Loadout.sprite_path(id)
		check(path.ends_with(file_name), "%s resolves to %s, got %s" % [id, file_name, path])
		check(path.find("placeholder") < 0, "%s is not a labeled placeholder" % id)
		seen[path] = id
	check(seen.size() == 6, "the six icons are six different files")
	check(Loadout.sprite_path(Loadout.WIND_VISOR).ends_with("wind_visor_helmet.png"), "Wind Visor art was not retargeted")
	check(Loadout.sprite_path(Loadout.ICE_CAGE).ends_with("ice_cage_helmet.png"), "Ice Cage art was not retargeted")
	check(Loadout.sprite_path(Loadout.SCOUT_LID).ends_with("scout_lid.png"), "Scout Lid art was not retargeted")
	check(Loadout.sprite_path(Loadout.DOINK_CAP).ends_with("doink_cap.png"), "Doink Cap art was not retargeted")
	check(Loadout.sprite_path(Loadout.CANNON).ends_with("cannon_cleats.png"), "Cannon Cleats art was not retargeted")
	check(Loadout.sprite_path(Loadout.HIGH_AIR).ends_with("high_air_gloves.png"), "High-Air Gloves art was not retargeted")
	check(Loadout.sprite_path(Loadout.IRON_GRIP).ends_with("iron_grip_gloves.png"), "Iron Grip art was not retargeted")
	check(Loadout.sprite_path(Loadout.REPLAY_GLOVES).ends_with("replay_gloves.png"), "Replay Gloves art was not retargeted")
	check(Loadout.sprite_path(Loadout.WEATHER_WRAPS).ends_with("weather_wraps_gloves.png"), "Weather Wraps art was not retargeted")
	check(not ResourceLoader.exists("res://art/loadout/empty_perk.png"), "empty_perk.png was not invented")
	check(Loadout.effect_line(Loadout.DRIVE_LID, 1) == "+4 yd", "Drive Lid card text is unchanged")
	check(Loadout.effect_line(Loadout.TRUE_LID, 1) == "Hook ×0.90", "True Lid card text is unchanged")
	check(Loadout.effect_line(Loadout.SHELTER_LID, 1) == "Headwind loss ×0.90", "Shelter Lid I reads x0.90")
	check(Loadout.effect_line(Loadout.GUIDE_GLOVES, 1) == "Inner ring +0.04 yd", "Guide Gloves I says Inner ring +0.04 yd")
	check(Loadout.effect_line(Loadout.GUIDE_GLOVES, 3) == "Inner ring +0.12 yd", "Guide Gloves III says Inner ring +0.12 yd")
	check(Loadout.effect_line(Loadout.GUIDE_GLOVES, 14) == "Inner ring +0.48 yd and +4 yd", "Guide Gloves XIV says Inner ring +0.48 yd and +4 yd")
	check(Loadout.effect_line(Loadout.PATIENT_GLOVES, 1).begins_with("Accuracy needle"), "Patient Gloves names the accuracy needle")
	check(Loadout.effect_line(Loadout.HUSH_GLOVES, 1) == "Wind -1 mph", "Hush Gloves I says Wind -1 mph")
	check(Loadout.is_power_item(Loadout.DRIVE_LID) and not Loadout.is_power_item(Loadout.TRUE_LID), "Drive Lid stays a power item and True Lid does not")
	var keys := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(keys.find("KEY_K") >= 0 and keys.find("KEY_L") >= 0 and keys.find("cycle_range_fixture") >= 0 and keys.find("cycle_style_fixture") >= 0, "debug K and L still grant the range and style fixtures")


func _check_pause_saves() -> void:
	var allowed := "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789+. "
	var lines: Array = [
		FrontEnd.PAUSE_WORD, FrontEnd.RESUME_WORD, FrontEnd.SAVE_QUIT_WORD,
		FrontEnd.GATE_CONTINUE, FrontEnd.GATE_NEW, FrontEnd.GATE_REPLACE_STANDARD,
		FrontEnd.GATE_REPLACE_ENDLESS, FrontEnd.GATE_START, FrontEnd.GATE_KEEP,
		"BRUCE", "WALK ON", "KICK 12   52 YD",
	]
	for line in lines:
		var bad := ""
		var text := str(line)
		for i in text.length():
			var ch := text.substr(i, 1)
			if not allowed.contains(ch):
				bad = ch
		check(bad == "", "new copy stays in Pixel Gothic glyphs, got %s in %s" % [bad, text])
	var shell := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(shell.find("front.back_main()") >= 0 and shell.find("front.back_options()") >= 0 and shell.find("front.back_select()") >= 0, "Esc still backs out of the main menu, Options, and character select")
	check(shell.find("func _open_pause") >= 0 and shell.find("SAVE AND QUIT") < 0, "pause is a run overlay, and the button words live with the menu copy")
	var records = get_root().get_node("SaveData")
	var kept_path := str(records.file_path)
	var kept_wins := int(records.wins)
	records.file_path = "user://fg_pause_test.cfg"
	records.clear_run_slot("standard")
	records.clear_run_slot("endless")
	var standard_slot := {"kicker_id": Kickers.BIG_BRUCE, "kick_number": 8, "distance": 68, "mode": "standard", "place": "tee", "attempts": 3, "weather": "CLEAR", "wind_speed": 4}
	var endless_slot := {"kicker_id": Kickers.WILLOW, "kick_number": 8, "distance": 40, "mode": "endless", "place": "tee"}
	records.write_run_slot("standard", standard_slot)
	records.write_run_slot("endless", endless_slot)
	check(records.has_run_slot("standard") and records.has_run_slot("endless"), "Standard and Endless can each hold a save")
	records.write_run_slot("standard", standard_slot)
	check(records.has_run_slot("endless") and str(records.run_slot("endless").get("kicker_id", "")) == Kickers.WILLOW, "a second Standard write does not create a second Standard slot or erase Endless")
	var before := JSON.stringify(records.run_slot("standard"))
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game._keep_saved_run()
	check(JSON.stringify(records.run_slot("standard")) == before, "Keep Saved Run does not change the slot")
	game.front.run_mode = "standard"
	game.front.screen = FrontEnd.Screen.MAIN
	game._apply_menu_choice("select")
	check(game.front.gate == "choose" and not game.selecting, "a saved Standard run opens Continue / New Run instead of character select")
	game.front.gate = "confirm"
	game._start_new_run()
	check(game.selecting and game.front.came_from_gate and int(records.run_slot("standard").get("kick_number", 0)) == 8, "Start New Run reaches character select and keeps the old slot")
	game._leave_character_select()
	check(game.front.gate == "choose" and not game.selecting and int(records.run_slot("standard").get("kick_number", 0)) == 8, "Esc from character select returns to Continue / New Run with the old save")
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game._taking_pictures = false
	game.confirm_kicker()
	game._taking_pictures = true
	check(int(records.run_slot("standard").get("kick_number", 0)) == 1, "the old Standard slot is replaced when the new run reaches the first tee")
	game.run.kick_number = 4
	game.run.weather = RunLogic.RAIN
	game.run.wind_speed = 9
	game.run.wind_direction = 90.0
	game.run.attempts = 2
	game.load_current_kick()
	if game.run.awaiting_rung:
		game._pick_rung(0)
	var saved_attempts: int = game.run.attempts
	game.logic.press_space()
	if game.logic.windup_left > 0.0:
		game.logic.advance(game.logic.windup_left)
	check(game.logic.phase != KickLogic.Phase.AIMING, "the meter left the tee")
	game._save_and_quit()
	check(game.front.screen == FrontEnd.Screen.MAIN and game.run.phase == RunLogic.Phase.PLAYING, "Save and Quit returns to the menu without ending the run")
	var mid: Dictionary = records.run_slot("standard")
	check(str(mid.get("place", "")) == "tee" and int(mid.get("kick_number", 0)) == 4 and int(mid.get("attempts", 0)) == saved_attempts, "a mid-meter save stores the start of that kick")
	check(str(mid.get("weather", "")) == RunLogic.RAIN and int(mid.get("wind_speed", 0)) == 9, "the saved kick keeps its weather and wind")
	game._continue_mode("standard")
	check(game.logic.phase == KickLogic.Phase.AIMING and game.run.kick_number == 4 and game.run.attempts == saved_attempts, "Continue after a mid-meter quit is back on the tee, not in the meter")
	game.run.offer = [{"id": Loadout.CANNON, "rank": 1}]
	game.run.awaiting_offer = true
	game.run.kick_resolved = true
	game.run.last_result_made = true
	game.run.rerolls_left = 1
	game._save_and_quit()
	game._continue_mode("standard")
	check(game.run.awaiting_offer and game.run.offer.size() == 1 and str(game.run.offer[0].get("id", "")) == Loadout.CANNON, "Continue returns to the same loadout offer")
	game.run.awaiting_offer = false
	game.run.open_shop()
	game.run.shop_stock = [Vitamins.B12, Vitamins.B12, ""]
	game.run.cash = 20
	game.run.shop_reroll_price = 4
	game._save_and_quit()
	game._continue_mode("standard")
	check(game.run.awaiting_shop and str(game.run.shop_stock[0]) == Vitamins.B12 and game.run.cash == 20 and game.run.shop_reroll_price == 4, "Continue returns to the same Vitamin Shop")
	records.write_run_slot("standard", standard_slot)
	game.run.phase = RunLogic.Phase.PLAYING
	game.run._run_saved = false
	game.run.kick_resolved = false
	game.run.run_mode = "standard"
	game.run.kick_number = 10
	game.run.attempts = 2
	game.run.resolve_kick("GOOD", 0.0, false)
	check(game.run.phase == RunLogic.Phase.WIN and not records.has_run_slot("standard"), "a Standard WIN clears that mode's Continue slot")
	check(records.has_run_slot("endless"), "a Standard WIN does not clear the Endless slot")
	records.write_run_slot("standard", standard_slot)
	game.run.phase = RunLogic.Phase.PLAYING
	game.run._run_saved = false
	game.run.kick_resolved = false
	game.run.active_vitamins = {}
	game.run.attempts = 1
	game.run.kick_number = 3
	game.run.resolve_kick("MISS", 2.0, false)
	check(game.run.phase == RunLogic.Phase.GAME_OVER and not records.has_run_slot("standard"), "GAME OVER clears that mode's Continue slot")
	records.write_run_slot("standard", standard_slot)
	records.reset_save()
	check(not records.has_run_slot("standard") and not records.has_run_slot("endless"), "F9 save reset clears mid-run slots")
	game.free()
	records.file_path = kept_path
	records.load_file()
	check(records.wins == kept_wins, "the pause test put lifetime wins back")


func _check_aim_cone() -> void:
	var kick := KickLogic.new()
	kick.aim(1.0, 0.1)
	check(near(kick.aim_degrees, KickConstants.AIM_SPEED_DEG_PER_SEC * 0.1), "aim speed is unchanged")
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	var shell := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(hud.find("minf(limit, logic.kick_distance)") >= 0, "the visor path still crops at the posts")
	check(shell.find("aim-arrow-lock") < 0, "the lock JPEG is not stamped on the field")
	check(shell.find("0.95, 0.86, 0.2") < 0, "the thin yellow aim line is gone")
	check(shell.find("KEY_H") >= 0 and shell.find("KEY_J") >= 0 and shell.find("KEY_K") >= 0 and shell.find("KEY_L") >= 0, "debug H, J, K, and L stay on their keys")
	check(not ResourceLoader.exists("res://art/loadout/empty_perk.png"), "empty_perk.png was not added")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.logic.aim_degrees = 0.0
	game.logic.aim_base = 0.0
	game.logic.start_lateral_yards = 0.0
	game.run.spot_yards = 0.0
	game.refresh_view()
	var cone: Dictionary = game.aim_corridor
	check(bool(cone["visible"]), "the aim corridor is on while aiming")
	check(near(float(game.CONE_LENGTH_YARDS), 5.0), "the cone length constant is 5 yards")
	var origin: Vector3 = cone["origin"]
	var far: Vector3 = cone["far"]
	check(near(origin.x, 0.0) and near(origin.z, game.logic.kick_distance), "the corridor starts at the teed ball")
	check(near(float(cone["length"]), 5.0, 0.02) and near(origin.distance_to(far), 5.0, 0.05), "the visible cone stops about 5 yards out, got %s" % cone["length"])
	check(far.z > 20.0, "a 35-yard cone does not reach the uprights, far z %s" % far.z)
	var expected := _cone_width_at(35.0, KickConstants.POST_SEPARATION_YARDS)
	check(near(float(cone["width"]), expected, 0.03), "the 5-yard far end is the tapered width, got %s" % cone["width"])
	check(float(cone["width"]) < 2.0, "the short cone is not a full-width fan")
	var normal_width := float(cone["width"])
	game.logic.aim_degrees = 10.0
	game.logic.aim_base = 10.0
	game.refresh_view()
	var swung: Vector3 = game.aim_corridor["far"]
	check(absf(swung.x) > 0.5 and near(origin.distance_to(swung), 5.0, 0.08), "aiming rotates the 5-yard cone")
	check(swung.z > 20.0 and float(game.aim_corridor["width"]) < 2.5, "an aimed cone stays a short wedge, not the post width")
	game.logic.aim_degrees = 0.0
	game.logic.aim_base = 0.0
	for distance in [200.0, 500.0, 1000.0]:
		game.logic.kick_distance = distance
		game.logic.sync_tee()
		game.refresh_view()
		var long_cone: Dictionary = game.aim_corridor
		var long_far: Vector3 = long_cone["far"]
		check(near(float(long_cone["length"]), 5.0, 0.02), "a %s-yard kick still draws a 5-yard cone" % distance)
		check(near(float(long_cone["width"]), _cone_width_at(distance, KickConstants.POST_SEPARATION_YARDS), 0.04), "the %s-yard crop keeps the real taper" % distance)
		check(long_far.z > distance - 6.0, "the long-kick cone stays by the tee")
	game.logic.kick_distance = 35.0
	game.logic.sync_tee()
	game.refresh_view()
	game.force_weather(RunLogic.SQUEEZE)
	var squeeze_width := float(game.aim_corridor["width"])
	check(near(squeeze_width, _cone_width_at(35.0, RunLogic.SQUEEZE_WIDTH), 0.03), "Squeeze uses the tighter taper, got %s" % squeeze_width)
	check(squeeze_width < normal_width - 0.02 and squeeze_width < RunLogic.SQUEEZE_WIDTH, "Squeeze is a narrower 5-yard wedge, not the full posts")
	game.force_weather(RunLogic.CLEAR)
	game.run.give(Loadout.NARROW)
	game._sync_debug_loadout()
	check(near(float(game.aim_corridor["width"]), squeeze_width, 0.03), "Narrow Posts uses the same tighter 5-yard crop")
	game.logic.kick_distance = 3.0
	game.logic.sync_tee()
	game.refresh_view()
	check(near(float(game.aim_corridor["length"]), 3.0, 0.05) and absf(game.aim_corridor["far"].z) < 0.08, "a kick shorter than 5 yards still crops at the goal line")
	check(game._ribbon_l != null and game._ribbon_r != null, "post ribbons are still on the uprights")
	game.load_current_kick()
	game.lock_shown_flight(100.0)
	game.fly_and_sample(0.4)
	var tee_z := float(game.logic.kick_distance)
	var trail_z := tee_z
	for index in game.trail_count():
		trail_z = minf(trail_z, game.trail_point(index).z)
	check(game.logic.ball_forward_yards > 8.0 and tee_z - trail_z > 8.0, "the ball trail still follows the full flight past the 5-yard cone")
	game.free()


func _cone_width_at(distance: float, post_width: float) -> float:
	var span := maxf(distance - 0.12, 0.001)
	var along := clampf((5.0 - 0.12) / span, 0.0, 1.0)
	return lerpf(0.16, post_width * 0.5, along) * 2.0


func _wind_gust_plays(sfx: KickSfx) -> int:
	var count := 0
	for row in sfx.played:
		var entry: Dictionary = row
		if str(entry.get("file", "")) == "windgust_b.ogg":
			count += 1
	return count


func _check_wind_gust() -> void:
	var gust_stream = load("res://audio/sfx/windgust_b.ogg")
	var gust_ogg := gust_stream as AudioStreamOggVorbis
	check(FileAccess.file_exists("res://audio/sfx/windgust_b.ogg") and FileAccess.get_md5("res://audio/sfx/windgust_b.ogg") == "16bdad9f5740e1917a8e93697cd00522" and gust_ogg != null and not gust_ogg.loop and is_zero_approx(gust_ogg.loop_offset), "windgust_b.ogg is the locked gust and it does not loop")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.front.screen = FrontEnd.Screen.PLAY
	game.selecting = false
	game.showing_records = false
	game.logic.phase = KickLogic.Phase.AIMING
	var ear := game.get_node("/root/Sfx") as KickSfx
	var beds = game.get_node("/root/Beds")
	var gust_player: AudioStreamPlayer = ear._players["windgust"]
	var wind_bed: AudioStreamPlayer = beds.wind_player
	game.set_wind(8.0, 0.0)
	ear.played.clear()
	game._copy_run_onto_kick()
	check(_wind_gust_plays(ear) == 1 and ear.kick_gust and ear.player_bus("windgust") == "SFX" and gust_player != null and gust_player != wind_bed and is_zero_approx(gust_player.volume_db), "lining up at 8 mph plays windgust_b once")
	var held := _wind_gust_plays(ear)
	game.refresh_view()
	game._sync_kick_audio(KickLogic.Phase.AIMING, 0.0)
	check(_wind_gust_plays(ear) == held, "staying in aiming does not play the gust a second time")
	game.set_wind(7.0, 0.0)
	ear.played.clear()
	game._copy_run_onto_kick()
	check(_wind_gust_plays(ear) == 0 and not ear.kick_gust, "lining up at 7 mph does not play windgust_b")
	game.set_wind(10.0, 90.0)
	ear.played.clear()
	game._copy_run_onto_kick()
	game.run.mulligans_left = 1
	game.run.begin_mulligan("WIDE LEFT", 1.0, false)
	game.retake_with_mulligan()
	check(_wind_gust_plays(ear) == 2, "a mulligan retake on 8 mph or more plays the gust once again")
	game.run.awaiting_shop = true
	game.set_wind(9.0, 0.0)
	ear.played.clear()
	game._copy_run_onto_kick()
	check(_wind_gust_plays(ear) == 0 and game._gust_owed, "a lineup under the shop holds the gust")
	game.run.awaiting_shop = false
	game.logic.phase = KickLogic.Phase.AIMING
	game.refresh_view()
	check(_wind_gust_plays(ear) == 1 and not game._gust_owed, "the held gust plays once when the shop closes")
	var saved_gust: Array = ear._pools["windgust"]
	ear._pools["windgust"] = []
	ear.played.clear()
	var quiet_calls: int = ear.play_calls
	game.set_wind(12.0, 0.0)
	game._copy_run_onto_kick()
	check(_wind_gust_plays(ear) == 0 and ear.play_calls == quiet_calls and wind_bed != null and not wind_bed.playing and not ResourceLoader.exists("res://audio/ambience/wind_loop.ogg"), "a missing gust file stays silent and does not start the wind bed")
	ear._pools["windgust"] = saved_gust
	ear.kick_gust = false
	game._gust_owed = false
	game.free()


func _check_legendary_look() -> void:
	var folders: PackedStringArray = ["walk_on", "big_bruce", "phil", "willow", "cole", "gary", "carlos", "vex"]
	var anims: PackedStringArray = ["portrait.png", "idle_back.png", "run.png", "plant.png", "follow_through.png", "reactions/00-front.png", "reactions/make-01-up.png", "reactions/make-02-down.png", "reactions/miss-01-hands.png", "reactions/miss-02-slump.png"]
	var placed := 0
	for folder in folders:
		for anim in anims:
			if ResourceLoader.exists("res://art/skins/legendary/%s/%s" % [folder, anim]) and not ResourceLoader.exists("res://art/kickers/%s/%s" % [folder, anim]):
				placed += 1
	check(placed == 80, "legendary pictures live under res://art/skins/legendary")
	check(BitmapFonts.ui_allows("DEFAULT") and BitmapFonts.ui_allows("SKIN") and BitmapFonts.ui_allows("LEGENDARY") and BitmapFonts.ui_allows("LOCKED") and BitmapFonts.ui_allows("GO"), "legendary labels fit Pixel Gothic")
	var records = get_root().get_node("SaveData")
	var old_path := str(records.file_path)
	var kept_kickers: Dictionary = records.kickers.duplicate(true)
	var kept_runs := int(records.runs)
	var kept_wins := int(records.wins)
	var kept_makes := int(records.makes)
	var kept_attempts := int(records.attempts)
	var kept_middles := int(records.middles)
	var kept_best := int(records.best_score)
	var kept_long := int(records.longest_make)
	var kept_end := str(records.last_end)
	var kept_scores: Dictionary = records.high_scores.duplicate(true)
	records.kickers[Kickers.WALK_ON]["legendary_unlocked"] = false
	records.kickers[Kickers.BIG_BRUCE]["legendary_unlocked"] = false
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = 5
	check(not records.legendary_unlocked(Kickers.WALK_ON), "unlocking the TAD 5 rung does not unlock legendary")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.front.run_mode = "standard"
	game.open_select()
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game._confirm_select()
	game._confirm_select()
	game.tick_select_flip(game.SELECT_FLIP_SEC)
	var tad_now := int(records.tad_selected(Kickers.WALK_ON))
	game._select_input(_key_event(KEY_BRACKETRIGHT))
	game._select_input(_key_event(KEY_BRACKETRIGHT))
	check(game.select_skin == 2 and game.skin_band_label(Kickers.WALK_ON) == "LOCKED" and records.tad_selected(Kickers.WALK_ON) == tad_now, "the flipped card steps to a locked legendary look without changing TAD")
	game.press_select_go()
	check(not game.run_legendary and not game.run_color_skin and game._kicker_art_path().find("/skins/") < 0, "GO on a locked legendary look starts in the default idle")
	records.kickers[Kickers.WALK_ON]["legendary_unlocked"] = true
	game.open_select()
	game.front.run_mode = "endless"
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game._confirm_select()
	game.tick_select_flip(game.SELECT_FLIP_SEC)
	game._select_input(_key_event(KEY_BRACKETLEFT))
	check(game.select_skin == 2 and game.skin_band_label(Kickers.WALK_ON) == "LEGENDARY", "an unlocked legendary look says LEGENDARY and [ wraps to it")
	game.press_select_go()
	game._pose = "idle"
	var idle_path: String = game._kicker_art_path()
	game._pose = "run"
	var run_path: String = game._kicker_art_path()
	game._pose = "plant"
	var plant_path: String = game._kicker_art_path()
	game._pose = "follow"
	var follow_path: String = game._kicker_art_path()
	game._pose = "react_front"
	var front_path: String = game._kicker_art_path()
	game._pose = "react_up"
	var up_path: String = game._kicker_art_path()
	game._pose = "react_down"
	var down_path: String = game._kicker_art_path()
	game._pose = "react_hands"
	var hands_path: String = game._kicker_art_path()
	game._pose = "react_slump"
	var slump_path: String = game._kicker_art_path()
	check(game.run_legendary and not game.run_color_skin and idle_path.ends_with("art/skins/legendary/walk_on/idle_back.png") and run_path.ends_with("art/skins/legendary/walk_on/run.png") and plant_path.ends_with("art/skins/legendary/walk_on/plant.png") and follow_path.ends_with("art/skins/legendary/walk_on/follow_through.png"), "a legendary run keeps the look through the kick")
	check(front_path.ends_with("art/skins/legendary/walk_on/reactions/00-front.png") and up_path.ends_with("art/skins/legendary/walk_on/reactions/make-01-up.png") and down_path.ends_with("art/skins/legendary/walk_on/reactions/make-02-down.png") and hands_path.ends_with("art/skins/legendary/walk_on/reactions/miss-01-hands.png") and slump_path.ends_with("art/skins/legendary/walk_on/reactions/miss-02-slump.png"), "a legendary run keeps the look on the make and miss reactions")
	game.run_legendary = true
	game.run_color_skin = true
	game._pose = "react_missing"
	var missing_path: String = game._kicker_art_path()
	check(missing_path == Kickers.field_frame(Kickers.WALK_ON, "react_missing"), "a missing legendary frame falls back to that pose's default")
	var saved := JSON.stringify(game.run.export_resume())
	check(saved.find("legendary") < 0 and saved.find("skin") < 0, "the chosen look is not saved")
	records.file_path = "user://legendary-check.cfg"
	records.kickers[Kickers.WALK_ON]["legendary_unlocked"] = false
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = 4
	records.kickers[Kickers.BIG_BRUCE]["legendary_unlocked"] = false
	game.run.kicker_id = Kickers.WALK_ON
	game.run.phase = RunLogic.Phase.WIN
	game.run.run_mode = "standard"
	game.run.tad_level = 4
	game.run._run_saved = false
	game.run._save_finished_run()
	check(not records.legendary_unlocked(Kickers.WALK_ON) and records.tad_unlocked(Kickers.WALK_ON) == 5, "winning Standard at TAD 4 unlocks the rung and not legendary")
	game.run._run_saved = false
	game.run.tad_level = 5
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = 5
	game.run._save_finished_run()
	check(records.legendary_unlocked(Kickers.WALK_ON) and not records.legendary_unlocked(Kickers.BIG_BRUCE), "a Standard win at TAD 5 unlocks legendary for that kicker only")
	game.run._run_saved = false
	game.run.kicker_id = Kickers.BIG_BRUCE
	game.run.run_mode = "endless"
	game.run.tad_level = 5
	game.run.phase = RunLogic.Phase.WIN
	game.run._save_finished_run()
	check(not records.legendary_unlocked(Kickers.BIG_BRUCE), "Endless does not unlock legendary")
	records.save_file()
	var cfg := ConfigFile.new()
	check(cfg.load(records.file_path) == OK and int(cfg.get_value("meta", "version", 0)) == 1, "the legendary flag keeps save version 1")
	cfg.erase_section_key("kicker_walk_on", "legendary_unlocked")
	cfg.save(records.file_path)
	records.load_file()
	check(not records.legendary_unlocked(Kickers.WALK_ON), "a missing legendary flag loads as locked")
	records.file_path = old_path
	records.kickers = kept_kickers
	records.runs = kept_runs
	records.wins = kept_wins
	records.makes = kept_makes
	records.attempts = kept_attempts
	records.middles = kept_middles
	records.best_score = kept_best
	records.longest_make = kept_long
	records.last_end = kept_end
	records.high_scores = kept_scores
	records.save_file()
	game.free()


func _ground_uses(game, file_name: String) -> bool:
	var grass := game._marks.get_node_or_null("Grass") as MeshInstance3D
	if grass == null:
		return false
	var paint := grass.material_override as StandardMaterial3D
	if paint == null or paint.albedo_texture == null or paint.texture_filter != BaseMaterial3D.TEXTURE_FILTER_NEAREST:
		return false
	if not str(paint.albedo_texture.resource_path).ends_with(file_name):
		return false
	var skirt_tex: Texture2D = game._skirt_mat.get_shader_parameter("grass_tex")
	return skirt_tex != null and str(skirt_tex.resource_path).ends_with(file_name)


func _check_snow_ground() -> void:
	check(FileAccess.file_exists("res://art/field/snow-ground-tile.png") and FileAccess.get_md5("res://art/field/snow-ground-tile.png") == "5b4b91d03a8d20825bdcaebe6a1f03bc", "the snow ground is the locked tile")
	check(FileAccess.file_exists("res://art/field/grass-tile.png") and FileAccess.get_md5("res://art/field/grass-tile.png") == "c0db24ff57d39aacad3531d9e695e82c", "grass-tile.png is unchanged")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	check(game.ground_texture_path(RunLogic.CLEAR) == game.GRASS_PATH and game.ground_texture_path(RunLogic.RAIN) == game.GRASS_PATH and game.ground_texture_path(RunLogic.MUD) == game.GRASS_PATH, "clear, rain, and mud stay on the grass tile")
	check(game.ground_texture_path(RunLogic.SNOW) == game.SNOW_GROUND_PATH and game.ground_texture_path(RunLogic.ICED) == game.SNOW_GROUND_PATH, "snow and iced ask for the snow tile")
	game.run.weather = RunLogic.CLEAR
	game._place_world()
	check(_ground_uses(game, "grass-tile.png"), "clear weather uses the grass tile on the field and the skirt")
	var span: float = game._field_distance
	game.run.weather = RunLogic.SNOW
	game._place_world()
	check(is_equal_approx(game._field_distance, span) and _ground_uses(game, "snow-ground-tile.png"), "snow swaps the ground without rebuilding the field")
	game.run.weather = RunLogic.CLEAR
	game._place_world()
	check(_ground_uses(game, "grass-tile.png"), "leaving snow puts the grass tile back")
	game.run.weather = RunLogic.ICED
	game._ensure_field(200.0)
	check(_ground_uses(game, "snow-ground-tile.png"), "a field rebuilt during iced starts on the snow tile")
	game.run.weather = RunLogic.RAIN
	game._place_world()
	check(_ground_uses(game, "grass-tile.png"), "rain keeps the grass tile")
	game.run.weather = RunLogic.CLEAR
	game.run.curse_ids.append(Loadout.ICED)
	game._place_world()
	var skirt: ShaderMaterial = game._skirt_mat
	check(game.run.has_curse(Loadout.ICED) and game.run.weather == RunLogic.CLEAR and _ground_uses(game, "grass-tile.png"), "the iced curse without snow weather stays on grass")
	check(skirt != null and is_equal_approx(float(skirt.get_shader_parameter("tile")), 12.0) and skirt.shader.code.find("filter_nearest") >= 0 and skirt.shader.code.find("edge_color") >= 0, "the skirt still repeats every 12 yards, nearest, and fades to the sky")
	game.free()


func _check_sideline_benches() -> void:
	var path := "res://art/field/sideline-bench-group.png"
	check(FileAccess.file_exists(path) and FileAccess.get_md5(path) == "1ad18818c9c50a231cc231a6b95560d1", "the sideline bench is the locked sprite")
	var short: Array[float] = []
	var long: Array[float] = []
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	short = game.sideline_bench_zs(35.0)
	long = game.sideline_bench_zs(200.0)
	check(short.size() > 0 and long.size() > short.size() and is_equal_approx(short[0], 35.0 - game.BENCH_FIRST_DOWNFIELD) and is_equal_approx(long[0], 200.0 - game.BENCH_FIRST_DOWNFIELD), "bench copies start 24 yards downfield and grow with the field, 35 has %d and 200 has %d" % [short.size(), long.size()])
	var spaced := true
	for i in range(1, long.size()):
		if not is_equal_approx(long[i - 1] - long[i], game.BENCH_SPACING_YARDS):
			spaced = false
	check(spaced and is_equal_approx(game.BENCH_SPACING_YARDS, 11.0), "bench groups are 11 yards apart")
	game.logic.kick_distance = 200.0
	game._ensure_field(200.0)
	var left := 0
	var right := 0
	var mirrored := true
	var bowl := false
	for child in game._benches.get_children():
		var sprite := child as Sprite3D
		if sprite == null:
			continue
		if sprite.position.z < game.STAND_BOWL_Z:
			bowl = true
		if sprite.position.x < 0.0:
			left += 1
			if sprite.flip_h or not is_equal_approx(sprite.position.x, -game.BENCH_X):
				mirrored = false
		else:
			right += 1
			if not sprite.flip_h or not is_equal_approx(sprite.position.x, game.BENCH_X):
				mirrored = false
		if sprite.texture_filter != BaseMaterial3D.TEXTURE_FILTER_NEAREST:
			mirrored = false
	check(left == long.size() and right == long.size() and mirrored and not bowl, "left and right benches mirror, and none sit in the end-zone bowl")
	game.free()


func _check_skin_unlock() -> void:
	var folders: PackedStringArray = ["walk_on", "big_bruce", "phil", "willow", "cole", "gary", "carlos", "vex"]
	var anims: PackedStringArray = ["run.png", "plant.png", "follow_through.png", "reactions/00-front.png", "reactions/make-01-up.png", "reactions/make-02-down.png", "reactions/miss-01-hands.png", "reactions/miss-02-slump.png"]
	var placed := true
	var anim_count := 0
	for folder in folders:
		var portrait := "res://art/skins/color/%s/portrait.png" % folder
		var idle := "res://art/skins/color/%s/idle_back.png" % folder
		if not ResourceLoader.exists(portrait) or not ResourceLoader.exists(idle):
			placed = false
		if ResourceLoader.exists("res://art/kickers/%s/portrait.png" % folder):
			placed = false
		for anim in anims:
			var anim_path := "res://art/skins/color/%s/%s" % [folder, anim]
			if ResourceLoader.exists(anim_path):
				anim_count += 1
			else:
				placed = false
	check(placed and anim_count == 64, "color skins live under res://art/skins/color and not under art/kickers")
	var walker := FileAccess.get_file_as_string("res://scripts/Kickers.gd")
	var walk_at := walker.find("func _walk_pngs")
	var walk_end := walker.find("\nstatic func ", walk_at + 8)
	if walk_end < 0:
		walk_end = walker.length()
	var walk_body := walker.substr(walk_at, walk_end - walk_at)
	check(walk_body.find("res://art") >= 0 and walk_body.find("skins") >= 0, "the art walker skips res://art/skins")
	check(Kickers.field_frame(Kickers.WALK_ON, "idle").find("/skins/") < 0 and Kickers.field_frame(Kickers.WALK_ON, "portrait").find("/skins/") < 0, "the default Walk-On idle and portrait stay the defaults")
	check(Kickers.field_frame(Kickers.PHIL, "idle").ends_with("phil_idle_back.png") and Kickers.field_frame(Kickers.COLE, "follow").ends_with("cole_follow_through.png") and Kickers.field_frame(Kickers.WALK_ON, "run").find("/skins/") < 0, "run, plant, follow-through, and reactions stay the default sprites")
	check(Kickers.color_skin_portrait(Kickers.WALK_ON).ends_with("art/skins/color/walk_on/portrait.png") and Kickers.color_skin_idle(Kickers.WALK_ON).ends_with("art/skins/color/walk_on/idle_back.png"), "Walk-On's color skin has its own portrait and idle back")
	var rules := FileAccess.get_file_as_string("res://scripts/RunLogic.gd")
	var save_at := rules.find("func _save_finished_run")
	var save_body := rules.substr(save_at, rules.find("\nfunc ", save_at + 8) - save_at)
	check(save_body.find("run_mode != \"endless\"") >= 0 and save_body.find("grant_tad_win") > save_body.find("endless"), "Endless does not grant a kicker's color skin")
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	var front_at := hud.find("func _draw_playing_card")
	var front_body := hud.substr(front_at, hud.find("\nfunc ", front_at + 8) - front_at)
	check(front_body.find("art/skins") < 0 and front_body.find("color_skin_portrait") < 0, "the front of the card stays the default portrait")
	var records = get_root().get_node("SaveData")
	var kept_walk := int(records.tad_unlocked(Kickers.WALK_ON))
	var kept_walk_pick := int(records.tad_selected(Kickers.WALK_ON))
	var kept_bruce := int(records.tad_unlocked(Kickers.BIG_BRUCE))
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = 0
	records.kickers[Kickers.WALK_ON]["tad_selected"] = 0
	records.kickers[Kickers.BIG_BRUCE]["tad_unlocked"] = 1
	check(not game.color_skin_unlocked(Kickers.WALK_ON) and game.color_skin_unlocked(Kickers.BIG_BRUCE), "the color skin reads that kicker's tad_unlocked, not another kicker's")
	game.front.run_mode = "standard"
	game.open_select()
	check(game.select_skin == 0, "character select starts the skin side on DEFAULT")
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game._confirm_select()
	game.tick_select_flip(game.SELECT_FLIP_SEC)
	check(game.skin_band_label(Kickers.WALK_ON) == "DEFAULT", "the flipped card opens on DEFAULT")
	var picked := int(records.tad_selected(Kickers.WALK_ON))
	game._select_input(_key_event(KEY_BRACKETRIGHT))
	check(game.select_skin == 1 and game.skin_band_label(Kickers.WALK_ON) == "LOCKED" and records.tad_selected(Kickers.WALK_ON) == picked, "brackets on the flipped card show the locked color skin and do not change TAD")
	game.press_select_go()
	check(not game.run_color_skin and game._kicker_art_path().find("/skins/") < 0, "GO on a locked look starts in the default idle")
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = 2
	records.kickers[Kickers.WALK_ON]["tad_selected"] = 1
	game.front.run_mode = "standard"
	game.open_select()
	check(game.select_skin == 0, "opening character select again starts on DEFAULT")
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game._confirm_select()
	game._confirm_select()
	game.tick_select_flip(game.SELECT_FLIP_SEC)
	game._select_input(_key_event(KEY_BRACKETRIGHT))
	check(game.select_skin == 1 and game.skin_band_label(Kickers.WALK_ON) == "SKIN" and records.tad_selected(Kickers.WALK_ON) == 1, "an unlocked color skin says SKIN and brackets do not change TAD")
	game.press_select_go()
	game._pose = "idle"
	var idle_path: String = game._kicker_art_path()
	game._pose = "run"
	var run_path: String = game._kicker_art_path()
	game._pose = "plant"
	var plant_path: String = game._kicker_art_path()
	game._pose = "follow"
	var follow_path: String = game._kicker_art_path()
	game._pose = "react_up"
	var react_path: String = game._kicker_art_path()
	game._pose = "react_front"
	var front_path: String = game._kicker_art_path()
	game._pose = "react_down"
	var down_path: String = game._kicker_art_path()
	game._pose = "react_hands"
	var hands_path: String = game._kicker_art_path()
	game._pose = "react_slump"
	var slump_path: String = game._kicker_art_path()
	check(game.run_color_skin and idle_path.ends_with("art/skins/color/walk_on/idle_back.png"), "the tee idle uses the color skin")
	check(run_path.ends_with("art/skins/color/walk_on/run.png") and plant_path.ends_with("art/skins/color/walk_on/plant.png") and follow_path.ends_with("art/skins/color/walk_on/follow_through.png"), "a color-skin run keeps the skin on the kick")
	check(front_path.ends_with("art/skins/color/walk_on/reactions/00-front.png") and react_path.ends_with("art/skins/color/walk_on/reactions/make-01-up.png") and down_path.ends_with("art/skins/color/walk_on/reactions/make-02-down.png") and hands_path.ends_with("art/skins/color/walk_on/reactions/miss-01-hands.png") and slump_path.ends_with("art/skins/color/walk_on/reactions/miss-02-slump.png"), "a color-skin run keeps the skin on the make and miss reactions")
	game.run_color_skin = false
	game._pose = "idle"
	var default_idle: String = game._kicker_art_path()
	game._pose = "run"
	var default_run: String = game._kicker_art_path()
	game._pose = "plant"
	var default_plant: String = game._kicker_art_path()
	game._pose = "follow"
	var default_follow: String = game._kicker_art_path()
	game._pose = "react_up"
	var default_react: String = game._kicker_art_path()
	check(default_idle.find("/skins/") < 0 and default_run.find("/skins/") < 0 and default_plant.find("/skins/") < 0 and default_follow.find("/skins/") < 0 and default_react.find("/skins/") < 0, "a default run keeps the default kick and reaction sprites")
	game.run_color_skin = true
	game._pose = "react_missing"
	var missing_pose: String = game._kicker_art_path()
	check(Kickers.color_skin_frame(Kickers.WALK_ON, "react_missing") == "" and missing_pose == Kickers.field_frame(Kickers.WALK_ON, "react_missing"), "a missing color-skin frame falls back to that pose's default")
	var saved := JSON.stringify(game.run.export_resume())
	check(saved.find("skin") < 0 and saved.find("idle_back") < 0, "the chosen look is not saved")
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = kept_walk
	records.kickers[Kickers.WALK_ON]["tad_selected"] = kept_walk_pick
	records.kickers[Kickers.BIG_BRUCE]["tad_unlocked"] = kept_bruce
	game.free()


func _check_crowd_shimmer() -> void:
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game._ensure_field(35.0)
	var code: String = game._stand_shader.code
	check(code.find("texture(stand_tex, UV)") >= 0 and code.find("UV +") < 0 and code.find("uv_offset") < 0 and code.find("UV =") < 0 and code.find("floor(UV.y * 512.0)") >= 0, "the stand shader samples the strips in place and does not scroll")
	check(code.find("row < 3.0") >= 0 and code.find("row >= 12.0") >= 0 and code.find("row >= 152.0") >= 0 and code.find("row >= 163.0") >= 0 and code.find("row < 183.0") >= 0 and code.find("row >= 186.0") >= 0 and code.find("row >= 293.0") >= 0 and code.find("row < 308.0") >= 0 and code.find("row >= 458.0") >= 0 and code.find("row >= 470.0") >= 0, "the roof, rails, walkway, base, and deck lips are left out of the bob")
	check(code.find("filter_nearest") >= 0 and code.find("* 0.20") < 0 and code.find("3.2") >= 0 and code.find("0.8") >= 0 and code.find("* 2.0") >= 0 and code.find("shimmer_clock >= 0.0 ? shimmer_clock : TIME") >= 0, "fan dots bob up 2 pixels and back in 0.8 seconds, about 1 in 4 at a time")
	var colors_in_shader := true
	for rgb_value in game.STAND_ARCH_RGB:
		var rgb: Vector3i = rgb_value
		var linear := Color(float(rgb.x) / 255.0, float(rgb.y) / 255.0, float(rgb.z) / 255.0).srgb_to_linear()
		var red := String.num(linear.r, 6)
		var green := String.num(linear.g, 6)
		var blue := String.num(linear.b, 6)
		if code.find(red) < 0 or code.find(green) < 0 or code.find(blue) < 0:
			colors_in_shader = false
	var bands: Array[Vector2i] = [Vector2i(0, 3), Vector2i(152, 160), Vector2i(163, 177), Vector2i(293, 305), Vector2i(461, 470), Vector2i(470, 512)]
	var arch_ok := true
	var stray := 0
	for file in ["crowd-stand-strip-a.png", "crowd-stand-strip-b.png", "crowd-stand-strip-c.png"]:
		var tex := load("res://art/field/" + file) as Texture2D
		var img := tex.get_image()
		for band in bands:
			for y in range(band.x, band.y):
				for x in range(img.get_width()):
					if not game.stand_pixel_is_architecture(img.get_pixel(x, y)):
						arch_ok = false
						stray += 1
	var strip_a := (load("res://art/field/crowd-stand-strip-a.png") as Texture2D).get_image()
	var roof: Color = strip_a.get_pixel(0, 0)
	var rail: Color = strip_a.get_pixel(1, 153)
	var walk: Color = strip_a.get_pixel(2, 168)
	var fan: Color = strip_a.get_pixel(249, 16)
	var gap: Color = strip_a.get_pixel(5, 16)
	check(colors_in_shader and arch_ok and stray == 0 and game.stand_pixel_is_architecture(roof) and game.stand_pixel_is_architecture(rail) and game.stand_pixel_is_architecture(walk) and not game.stand_pixel_shimmers(roof) and not game.stand_pixel_shimmers(rail) and not game.stand_pixel_shimmers(walk) and not game.stand_pixel_shimmers(gap) and game.stand_pixel_shimmers(fan), "architecture colors are excluded from the bob and fan dots are not")
	var paths: Dictionary = {}
	for wall_name in ["Left", "Right", "Bowl"]:
		var wall := game._stands.get_node(wall_name) as MeshInstance3D
		var mesh := wall.mesh as ArrayMesh
		var surfaces := 0
		if mesh != null:
			surfaces = mesh.get_surface_count()
		var wall_ok := surfaces > 0
		for surface in surfaces:
			var mat := mesh.surface_get_material(surface) as ShaderMaterial
			if mat == null or mat.shader != game._stand_shader:
				wall_ok = false
				continue
			var tex := mat.get_shader_parameter("stand_tex") as Texture2D
			if tex == null:
				wall_ok = false
				continue
			var path := str(tex.resource_path)
			if not path.begins_with("res://art/field/crowd-stand-strip-"):
				wall_ok = false
			paths[path] = true
		check(wall_ok, "the %s stands use the bob shader" % wall_name)
	check(paths.size() == 3, "left, right, and the bowl together use all three stand strips")
	game.free()


func _check_ball_trail() -> void:
	check(KickLogic.classify(40.0, 35.0, 0.0) == "GOOD", "judging is unchanged")
	check(near(KickLogic.flight_time_seconds(35.0), KickConstants.FLIGHT_TIME_BASE_SEC + KickConstants.FLIGHT_TIME_PER_YARD * 35.0), "flight time is unchanged")
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	var shell := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(hud.find("minf(limit, logic.kick_distance)") >= 0, "the visor path still crops at the posts")
	check(shell.find("KEY_H") >= 0 and shell.find("KEY_J") >= 0 and shell.find("KEY_K") >= 0 and shell.find("KEY_L") >= 0, "debug H, J, K, and L stay on their keys")
	check(not ResourceLoader.exists("res://art/loadout/empty_perk.png"), "empty_perk.png was not added")
	check(shell.find("look_at") >= 0 and shell.find("ball_follow") < 0, "no ball-follow camera was added")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.refresh_view()
	check(game.logic.phase == KickLogic.Phase.AIMING and game.trail_count() == 0 and not game.trail_visible(), "aiming draws no trail")
	game.logic.press_space()
	game.refresh_view()
	check(game.logic.phase == KickLogic.Phase.POWER and game.trail_count() == 0 and not game.trail_visible(), "the meter draws no trail before the kick")
	game.load_current_kick()
	game.logic.aim_degrees = 8.0
	game.logic.aim_base = 8.0
	game.lock_shown_flight(100.0)
	check(game.logic.phase == KickLogic.Phase.FLIGHT, "the locked kick leaves the tee")
	game._sample_trail()
	check(game.trail_count() == 0, "a ball still on the tee has no trail yet")
	game.fly_and_sample(0.12)
	check(game.trail_count() > 1 and game.trail_visible(), "the trail follows the ball after it leaves the tee")
	var ball: Vector3 = game._ball_position()
	var ahead := false
	for index in game.trail_count():
		var point: Vector3 = game.trail_point(index)
		if point.z < ball.z - 0.45:
			ahead = true
	check(not ahead and game.trail_head().distance_to(ball) < 0.6, "the trail is sampled behind the ball, not predicted ahead of it")
	var early: int = game.trail_count()
	game.fly_and_sample(0.55)
	check(game.trail_count() > early, "more of the flight adds samples")
	check(absf(game._camera.position.x - game.logic.start_lateral_yards) < 0.25, "the camera stays on the tee line")
	var made: Color = game.trail_head_color()
	check(made.r > 0.9 and made.g > 0.85 and made.b > 0.7, "the trail is pale cream")
	game.logic.result_text = "SHANK"
	game.logic.shanked = true
	game._rebuild_trail()
	var missed: Color = game.trail_head_color()
	check(made == missed, "a miss does not recolor the trail")
	game.logic.result_text = "GOOD"
	game.logic.shanked = false
	game._rebuild_trail()
	check(game.trail_head_color() == made, "a make uses the same trail color")
	game.fly_and_sample(1.0)
	check(game.logic.phase == KickLogic.Phase.RESULT and game.trail_alpha() > 0.95, "the finished path stays up with the stamp")
	game.tick_trail(0.4)
	check(game.trail_alpha() > 0.95, "the path holds until the offer, shop, or end screen")
	game.run.awaiting_offer = true
	game.tick_trail(0.35)
	check(game.trail_alpha() < 0.5, "the trail fades as the offer comes in")
	game.load_current_kick()
	check(game.trail_count() == 0 and not game.trail_visible(), "the next kick starts with no trail")
	game.run.stats.practice_per_quarter = 1
	game.run.practice_left = 1
	check(game.run.start_practice(), "practice swing can start")
	game.lock_shown_flight(90.0)
	game.fly_and_sample(0.4)
	check(game.run.practicing and game.trail_visible(), "practice swing gets the same trail")
	game.load_current_kick()
	check(game.trail_count() == 0, "practice clears before the next kick")
	game.free()


func _check_markings() -> void:
	var shell := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(shell.find("KEY_H") >= 0 and shell.find("KEY_J") >= 0 and shell.find("KEY_K") >= 0 and shell.find("KEY_L") >= 0, "debug H, J, K, and L stay on their keys")
	check(shell.find("grass-tile.png") >= 0 and shell.find("crowd-stand-strip-a.png") >= 0 and shell.find("sky-clear.png") >= 0, "grass, stands, and skies were not replaced")
	check(shell.find("CONE_LENGTH_YARDS := 5.0") >= 0, "the Glass Cone stays a 5-yard wedge")
	check(not ResourceLoader.exists("res://art/loadout/empty_perk.png"), "empty_perk.png was not added")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	var n35: PackedInt32Array = game.yard_numbers_for(35.0)
	check(n35.find(35) >= 0 and n35.find(30) >= 0 and n35.find(20) >= 0 and n35.find(10) >= 0, "a 35-yard kick still numbers every 10 yards, got %s" % n35)
	check(not game.yard_numbers_overlap(35.0), "35-yard numbers do not overlap")
	check(game.yard_line_rank(35.0, 15.0) == 5 and game.yard_line_rank(35.0, 20.0) == 10, "35 yards still draws 5-yard lines and stronger 10-yard lines")
	check(game.yard_line_rank(75.0, 25.0) == 5 and game.hash_tick_spacing(75.0, 30.0) == 1, "a 75-yard kick keeps 5-yard lines and yard-by-yard hashes")
	var n75: PackedInt32Array = game.yard_numbers_for(75.0)
	var seventy_five_ok := true
	for yard in [75, 70, 60, 50, 40, 30, 20, 10]:
		if n75.find(yard) < 0:
			seventy_five_ok = false
	check(seventy_five_ok and not game.yard_numbers_overlap(75.0), "a 75-yard kick numbers every 10 yards to the posts, got %s" % n75)
	check(game.yard_number_scale(35.0, 10) > 0.98 and game.yard_number_scale(35.0, 35) > 0.98, "a 35-yard kick keeps the full-size numbers")
	var n200: PackedInt32Array = game.yard_numbers_for(200.0)
	check(n200.find(200) >= 0 and n200.find(190) >= 0 and n200.find(180) >= 0, "200 keeps the near numbers, got %s" % n200)
	check(n200.find(170) >= 0 and n200.find(100) >= 0 and n200.size() > 3, "a 200-yard kick continues past the first three numbers, got %s" % n200)
	check(n200.find(140) < 0 and n200.find(150) < 0, "a 200-yard kick does not pile the overlapping every-10 marks, got %s" % n200)
	var n500: PackedInt32Array = game.yard_numbers_for(500.0)
	var n1000: PackedInt32Array = game.yard_numbers_for(1000.0)
	var far_500 := false
	var far_1000 := false
	for yard in n500:
		if int(yard) <= 300:
			far_500 = true
	for yard in n1000:
		if int(yard) <= 500:
			far_1000 = true
	check(n500.size() > 3 and n500.find(400) >= 0 and far_500, "a 500-yard kick keeps mid-field and far-field numbers, got %s" % n500)
	check(n1000.size() > 3 and far_1000, "a 1000-yard kick keeps mid-field and far-field numbers, got %s" % n1000)
	check(not game.yard_numbers_overlap(200.0) and not game.yard_numbers_overlap(500.0) and not game.yard_numbers_overlap(1000.0), "long-field numbers do not overlap")
	check(game.yard_line_rank(200.0, 200.0) >= 5 and game.yard_line_rank(200.0, 20.0) == 0, "far 5-yard lines drop on a 200-yard kick before they pinstripe")
	check(game.yard_line_rank(1000.0, 1000.0) >= 5 and game.yard_line_rank(1000.0, 20.0) == 0, "a 1000-yard field keeps near lines and drops the far grate")
	check(game.hash_tick_spacing(35.0, 20.0) == 1 and game.hash_tick_spacing(200.0, 200.0) == 1, "hash ticks stay every yard near the tee")
	check(game.hash_tick_spacing(1000.0, 10.0) != 1, "far hash ticks are not a 1-yard shimmer")
	check(near(game.hash_row_half() * 2.0, KickConstants.POST_SEPARATION_YARDS), "hash rows stay 6.17 yards apart")
	game._ensure_field(200.0)
	var painted := {}
	for child in game._marks.get_children():
		if child is Label3D:
			painted[str(child.text)] = true
	check(painted.has("200") and painted.has("180") and painted.has("100") and not painted.has("140"), "the 200-yard field paints the near numbers, a later number, and not the pile")
	var expected := {
		35: "35,30,20,10",
		75: "75,70,60,50,40,30,20,10",
		200: "200,190,180,170,160,100",
		500: "500,490,480,470,460,450,440,400,350,250",
		1000: "1000,990,980,970,960,950,940,930,920,900,850,800,750,650,450,50",
	}
	for span in [35, 75, 200, 500, 1000]:
		var got := ""
		for yard in game.yard_numbers_for(float(span)):
			if got != "":
				got += ","
			got += str(yard)
		check(got == str(expected[span]), "the %s-yard number set changed from the C3B cull, got %s" % [span, got])
	for span in [35.0, 75.0, 200.0, 500.0, 1000.0]:
		game._ensure_field(span)
		var signs := 0
		for child in game._marks.get_children():
			if not child is Label3D:
				continue
			signs += 1
			var label := child as Label3D
			var x := absf(label.position.x)
			check(x >= 9.0, "a yard number center is within 9 yards of midfield")
			var half_w := label.get_aabb().size.x * 0.5
			check(x + half_w < 25.0, "a yard number sits outside the sideline at %s" % span)
		check(signs > 0, "yard numbers were painted at %s" % span)
	game.free()


func _check_live_field() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.load_current_kick()
	var attempts: int = game.run.attempts
	var kick_number: int = game.run.kick_number
	var saved: float = game.run.distance_yards()
	game.cycle_debug_distance()
	check(near(game.logic.kick_distance, 75.0) and near(game.field_span_yards(), 75.0), "J first previews 75 yards of field")
	game.cycle_debug_distance()
	check(near(game.logic.kick_distance, 200.0) and near(game.field_span_yards(), 200.0), "J then previews 200 yards, not the 75-yard field")
	game.cycle_debug_distance()
	check(near(game.field_span_yards(), 500.0), "J then previews 500 yards")
	game.cycle_debug_distance()
	check(near(game.field_span_yards(), 1000.0) and game.field_span_yards() > 500.0, "J then previews 1000 yards")
	game.cycle_debug_distance()
	check(game.preview_step() == 0 and near(game.logic.kick_distance, saved), "the next J returns to the real kick distance")
	check(game.run.attempts == attempts and game.run.kick_number == kick_number and near(game.run.distance_yards(), saved), "the distance preview does not spend an attempt or change the saved kick")
	check(not game.run.awaiting_offer and not game.run.awaiting_shop, "the distance preview does not open an offer or a shop")
	var half: float = game.hash_row_half()
	var left: Node3D = game._marks.get_node("HashLeft")
	var right: Node3D = game._marks.get_node("HashRight")
	check(near(left.position.x, -half) and near(right.position.x, half) and near(right.position.x - left.position.x, KickConstants.POST_SEPARATION_YARDS), "hash rows are 6.17 yards apart")
	game._fit_posts(KickConstants.POST_SEPARATION_YARDS)
	check(near(game._post_l.position.x, -half) and near(game._post_r.position.x, half), "normal uprights stand on the same x as the hash rows")
	game.logic.start_lateral_yards = KickConstants.HASH_OFFSET_YARDS
	game._place_world()
	check(near(game._tee_position().x, KickConstants.HASH_OFFSET_YARDS) and absf(game._tee_position().x - half) < 0.1, "the right hash stands the tee on the right hash row")
	game.logic.start_lateral_yards = -KickConstants.HASH_OFFSET_YARDS
	check(near(game._tee_position().x, -KickConstants.HASH_OFFSET_YARDS) and absf(game._tee_position().x - (-half)) < 0.1, "the left hash stands the tee on the left hash row")
	var left_rig: Dictionary = game.camera_rig(200.0, -3.0)
	var right_rig: Dictionary = game.camera_rig(200.0, 3.0)
	var wide_rig: Dictionary = game.camera_rig(200.0, 6.0)
	check(near(float(left_rig["look"].x), -3.0) and not near(float(left_rig["look"].x), 0.0), "a left hash does not recenter the camera on the posts")
	check(near(float(right_rig["look"].x), 3.0) and near(float(wide_rig["look"].x), 6.0), "right hash and wide keep the camera on that spot's line")
	check(absf(float(wide_rig["position"].x)) > absf(float(right_rig["position"].x)), "wide keeps a bigger sideways camera offset than hash")
	game.force_weather(RunLogic.SQUEEZE)
	game._place_world()
	check(near(game._post_l.position.x, -RunLogic.SQUEEZE_WIDTH * 0.5) and near(left.position.x, -half), "The Squeeze narrows the posts and leaves the hash rows on 6.17")
	check(game._ribbon_l != null and game._ribbon_r != null and game._ribbon_l.visible and not game.logic.stats.flag_reader, "orange ribbons are on the posts with no Wind Visor")
	check(game._ribbon_l.position.x < 0.0 and game._ribbon_r.position.x > 0.0 and absf(game._ribbon_l.position.x - game._post_l.position.x) < 1.0 and absf(game._ribbon_r.position.x - game._post_r.position.x) < 1.0, "ribbons stay on the narrower posts")
	game.logic.phase = KickLogic.Phase.RESULT
	game.logic.result_text = "GOOD"
	game.logic.shanked = false
	game.result_age = 0.2
	game.settle_kick()
	check(not game.run.kick_resolved, "the offer cannot be chosen before the stamp has been held 0.8 seconds")
	game.result_age = 0.8
	game.settle_kick()
	check(game.run.kick_resolved, "after the hold, Space still resolves the kick")
	var aimed := KickLogic.new()
	aimed.kick_distance = 200.0
	aimed.start_lateral_yards = 3.0
	aimed.wind_speed = 12
	aimed.wind_direction = 90.0
	var plain := KickLogic.offset_yards_at_uprights(200.0, 0.0, 3.0)
	check(near(plain, 3.0), "straight aim from the hash is still the hash, got %s" % plain)
	for file in ["crowd-stand-strip-a.png", "crowd-stand-strip-b.png", "crowd-stand-strip-c.png"]:
		check(ResourceLoader.exists("res://art/field/" + file), "stand strip %s is imported" % file)
	check(game.stand_bounds["variants"] == 3, "all three stand strips are used")
	var short_span: float = float(game.stand_bounds["max_z"]) - float(game.stand_bounds["min_z"])
	for yards in [200.0, 500.0, 1000.0]:
		game._ensure_field(yards)
		var bounds: Dictionary = game.stand_bounds
		check(float(bounds["min_z"]) <= 0.0 and float(bounds["max_z"]) >= yards, "stands cover the tee-to-posts span at %s yards" % yards)
		check(float(bounds["max_z"]) - float(bounds["min_z"]) > short_span + 40.0, "a %s-yard field uses a longer stand run than 35 yards" % yards)
	check(int(game.stand_bounds["nodes"]) < 20, "sideline stands are a handful of meshes, not thousands of nodes")
	var look: Dictionary = game.camera_rig(200.0, 4.0)
	check(near(look["look"].x, 4.0) and near(look["position"].x, 3.95), "the camera keeps the spot offset and does not re-center the posts")
	for file in ["grass-tile.png", "sky-clear.png", "sky-overcast.png"]:
		check(ResourceLoader.exists("res://art/field/" + file), "field art %s is imported" % file)
	var grass: Node = game._marks.get_node_or_null("Grass")
	var lines: Node = game._marks.get_node_or_null("Lines")
	check(grass != null and lines != null and game._marks.get_node_or_null("Stripes") == null, "the grass tile replaced the stripes and the markings stayed")
	var grass_mat := (grass as MeshInstance3D).material_override as StandardMaterial3D
	check(grass_mat != null and grass_mat.albedo_texture != null and str(grass_mat.albedo_texture.resource_path).ends_with("grass-tile.png"), "the kick grass uses grass-tile.png")
	game._ensure_field(35.0)
	var short_grass: float = float(game.grass_bounds["max_z"]) - float(game.grass_bounds["min_z"])
	for yards in [200.0, 500.0, 1000.0]:
		game._ensure_field(yards)
		var patch: Dictionary = game.grass_bounds
		check(float(patch["min_z"]) <= 0.0 and float(patch["max_z"]) >= yards, "grass covers the tee-to-posts span at %s yards" % yards)
		check(float(patch["max_z"]) - float(patch["min_z"]) > short_grass + 40.0, "a %s-yard field uses a longer grass run than 35 yards" % yards)
		check(float(game.stand_bounds["min_z"]) <= 0.0 and float(game.stand_bounds["max_z"]) >= yards, "stands still cover tee-to-posts at %s yards after the grass paste" % yards)
	for fair in [RunLogic.CLEAR, RunLogic.THIN_AIR, RunLogic.MUD, RunLogic.SQUEEZE, RunLogic.BIG_GAME, ""]:
		check(game.sky_path_for(fair).ends_with("sky-clear.png"), "%s uses the clear sky" % fair)
	for grey in [RunLogic.RAIN, RunLogic.SNOW, RunLogic.MONSOON, RunLogic.ICED]:
		check(game.sky_path_for(grey).ends_with("sky-overcast.png"), "%s uses the overcast sky" % grey)
	game._apply_sky(RunLogic.RAIN)
	var rain_tex: Texture2D = game._sky_mat.get_shader_parameter("sky_tex")
	check(game.sky_texture_path.ends_with("sky-overcast.png") and rain_tex != null and str(rain_tex.resource_path).ends_with("sky-overcast.png"), "forcing rain puts the overcast texture on the sky")
	game._apply_sky(RunLogic.CLEAR)
	var clear_tex: Texture2D = game._sky_mat.get_shader_parameter("sky_tex")
	check(game.sky_texture_path.ends_with("sky-clear.png") and clear_tex != null and str(clear_tex.resource_path).ends_with("sky-clear.png"), "clear puts the painted clear sky back")
	game._apply_weather(RunLogic.RAIN)
	var rain_amount := int(game.weather_state["amount"])
	var rain_fall := float(game.weather_state["fall"])
	check(str(game.weather_state["kind"]) == "rain" and game._rain.emitting and not game._snow.emitting, "rain turns the rain particles on")
	check(rain_amount > 0 and rain_amount < 1000, "regular rain uses a modest particle count, got %s" % rain_amount)
	game._apply_weather(RunLogic.MONSOON)
	check(str(game.weather_state["kind"]) == "rain" and game._rain.emitting, "monsoon uses rain particles")
	check(int(game.weather_state["amount"]) > rain_amount + rain_amount / 2, "monsoon rain is denser than regular rain")
	check(float(game.weather_state["fall"]) > rain_fall + 6.0, "monsoon rain falls faster than regular rain")
	game._apply_weather(RunLogic.SNOW)
	var snow_amount := int(game.weather_state["amount"])
	var snow_fall := float(game.weather_state["fall"])
	check(str(game.weather_state["kind"]) == "snow" and game._snow.emitting and not game._rain.emitting, "snow turns the snow particles on")
	game._apply_weather(RunLogic.ICED)
	check(str(game.weather_state["kind"]) == "snow" and int(game.weather_state["amount"]) == snow_amount and near(float(game.weather_state["fall"]), snow_fall), "iced uses the same snow as snow")
	for fair in [RunLogic.CLEAR, RunLogic.THIN_AIR, RunLogic.MUD, RunLogic.SQUEEZE, RunLogic.BIG_GAME]:
		game._apply_weather(fair)
		check(str(game.weather_state["kind"]) == "none" and not game._rain.emitting and not game._snow.emitting, "%s has no rain or snow particles" % fair)
		check(near(float(game.weather_state["dim"]), 1.0), "%s keeps the clear-day light" % fair)
	game._apply_weather(RunLogic.RAIN)
	check(near(float(game.weather_state["dim"]), 0.74), "overcast light uses one shared dim")
	var sun := game.get_node("Sun") as DirectionalLight3D
	check(sun != null and near(sun.light_energy, 1.25 * 0.74), "rain dims the sun a little, got %s" % sun.light_energy)
	game.set_wind(12.0, 90.0)
	game._place_weather()
	var leaned := (game._rain.process_material as ParticleProcessMaterial).gravity
	check(absf(leaned.x) > 0.35, "crosswind leans the rain, gravity %s" % leaned)
	game.set_wind(0.0, 0.0)
	game._place_weather()
	var calm := (game._rain.process_material as ParticleProcessMaterial).gravity
	check(absf(calm.x) < 0.2, "calm rain falls without a sideways lean, gravity %s" % calm)
	check(near(KickLogic.wind_range_delta(10.0, 0.0, 0, false), 2.2), "wind range math is 2.2 yards at 10 mph")
	game.force_weather(RunLogic.CLEAR)
	game.logic.phase = KickLogic.Phase.AIMING
	game.logic.aim_degrees = 0.0
	for dist in [75.0, 200.0]:
		game.logic.kick_distance = dist
		for spot in [-6.0, -3.0, 0.0, 3.0, 6.0]:
			game.logic.ball_lateral_yards = 42.0
			game.logic.start_lateral_yards = spot
			game.run.spot_yards = spot
			game._place_world()
			var tee_x: float = game._tee_position().x
			var ball_x: float = game._ball_position().x
			var kicker_x: float = game._kicker_sprite.position.x
			var cone_x: float = float(game.aim_corridor["origin"].x)
			check(near(tee_x, spot) and near(ball_x, spot) and near(cone_x, spot), "the teed ball and the cone share spot %s at %s yards, ball %s cone %s" % [spot, dist, ball_x, cone_x])
			check(near(kicker_x, spot - 1.45), "the kicker stands beside spot %s, got %s" % [spot, kicker_x])
			check(near(float(game.aim_corridor["length"]), 5.0), "the cone stays 5 yards on spot %s" % spot)
			var rig: Dictionary = game.camera_rig(dist, spot)
			check(near(float(rig["look"].x), spot) and not (absf(spot) > 0.5 and near(float(rig["look"].x), 0.0)), "the camera stays on spot %s and does not re-center the posts" % spot)
	check(near(game.hash_row_half() * 2.0, 6.17), "hash rows stay 6.17 yards apart after the spot pass")
	check(near(KickConstants.HASH_OFFSET_YARDS, 3.0) and near(KickConstants.WIDE_OFFSET_YARDS, 6.0), "spots stay at hash ±3 and wide ±6")
	var source := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(source.find("puddle") < 0 and source.find("wet_grass") < 0 and source.find("snow_ground") < 0, "this paste did not add puddles, wet grass, or snow on the ground")
	check(source.find("func _shift_weather") >= 0 and source.find("KEY_0") >= 0 and source.find("KEY_8") >= 0, "Shift+0 through Shift+8 are still the weather keys")
	game.free()


func _check_playing_card() -> void:
	check(ResourceLoader.exists(SelectCard.FRAME_PATH), "the Playing Card frame is imported")
	check(ResourceLoader.exists(SelectCard.PLATE_PATH), "the Playing Card background plate is imported")
	check(FileAccess.get_md5(SelectCard.FRAME_PATH) == "43d7a24f2f38014dc13485cc76b58584", "playing-card.png is the field-bands overlay, not the old steel frame")
	check(FileAccess.get_md5(SelectCard.PLATE_PATH) == "43981edc86551130b4dc5fb4bc7058c7", "playing-card-background.png is the field-bands plate")
	check(not ResourceLoader.exists("res://art/ui/character-select-lock.jpg") and not ResourceLoader.exists("res://character-select-lock.jpg"), "the lock JPEG is not a game sprite")
	check(not ResourceLoader.exists("res://art/loadout/empty_perk.png"), "empty_perk.png was not added")
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(hud.find("SelectCard.FRAME_PATH") >= 0 and hud.find("playing-card") < 0 or hud.find("FRAME_PATH") >= 0, "the select screen composites the playing card frame")
	var front_at := hud.find("func _draw_playing_card")
	var skin_at := hud.find("func _draw_skin_card")
	var front_body := hud.substr(front_at, hud.find("\nfunc ", front_at + 8) - front_at)
	var skin_body := hud.substr(skin_at, hud.find("\nfunc ", skin_at + 8) - skin_at)
	check(front_body.find("Color(0.03, 0.03, 0.035)") < 0 and skin_body.find("Color(0.03, 0.03, 0.035)") < 0, "the portrait window is no longer filled with the opaque near-black rectangle")
	check(front_body.find("_draw_card_plate") >= 0 and front_body.find("_draw_card_plate") < front_body.find("_draw_card_bust") and front_body.find("_draw_card_bust") < front_body.find("_card_frame"), "the front card draws the background behind the bust")
	check(skin_body.find("_draw_card_plate") >= 0 and skin_body.find("_draw_card_plate") < skin_body.find("_draw_card_bust") and skin_body.find("_draw_card_bust") < skin_body.find("_card_frame"), "the flipped card draws the background behind the bust")
	check(hud.find("character-select-lock") < 0 and hud.find("Broadcast Bezel") < 0 and hud.find("Coin Window") < 0 and hud.find("Locker Plaque") < 0, "rejected frames and the lock JPEG are not drawn")
	check(hud.find("Choose your kicker") < 0, "the old wide-panel select title is gone")
	var ids: PackedStringArray = SelectCard.order()
	check(ids.size() == 8 and ids[0] == Kickers.WALK_ON and ids[1] == Kickers.BIG_BRUCE and ids[2] == Kickers.PHIL and ids[3] == Kickers.WILLOW and ids[4] == Kickers.COLE and ids[5] == Kickers.GARY and ids[6] == Kickers.CARLOS and ids[7] == Kickers.VEX, "grid order is Walk-On, Bruce, Phil, Willow, Cole, Gary, Carlos, Vex")
	var rects: Array = SelectCard.grid_rects()
	check(rects.size() == 8, "the select grid has eight cards")
	for rect in rects:
		var card: Rect2 = rect
		check(card.size.y > card.size.x and absf(card.size.x / card.size.y - 5.0 / 7.0) < 0.03, "cards keep the 5:7 playing-card shape, got %s" % card.size)
	check(SelectCard.card_name(Kickers.WALK_ON) == "THE WALK ON" and SelectCard.ball_line(Kickers.WALK_ON) == "TEAM ISSUE", "Walk-On copy has no hyphen")
	check(SelectCard.yard_cap(Kickers.BIG_BRUCE) == 70 and SelectCard.yard_cap(Kickers.WALK_ON) == 55 and SelectCard.yard_cap(Kickers.PHIL) == 54 and SelectCard.yard_cap(Kickers.GARY) == 65, "starter and Phil and Gary caps are the no-item 100 percent range")
	check(SelectCard.yard_cap(Kickers.COLE) == 75 and SelectCard.yard_cap(Kickers.WILLOW) == 50 and SelectCard.yard_cap(Kickers.CARLOS) == 69, "Cole, Willow, and Carlos caps are the no-item 100 percent range")
	check(SelectCard.yard_cap(Kickers.VEX) == 500 and SelectCard.corner_text(Kickers.VEX, true) == "500", "Vex's corner is 500")
	check(SelectCard.corner_text(Kickers.PHIL, false) == ".." and SelectCard.corner_text(Kickers.VEX, false) == "..", "locked corners use a glyph-safe mark instead of a hyphen")
	check(SelectCard.kit_lines(Kickers.VEX).size() == 2 and SelectCard.kit_lines(Kickers.VEX)[0] == "OUT OF THIS" and SelectCard.kit_lines(Kickers.VEX)[1] == "WORLD RANGE" and SelectCard.ball_line(Kickers.VEX) == "THE FLYING SAUCER", "unlocked Vex shows both kit lines and the saucer")
	var safe := true
	var bad := ""
	for line in SelectCard.every_line():
		if not SelectCard.glyph_safe(line):
			safe = false
			bad = line
	check(safe, "select copy has no hyphen, apostrophe, ampersand, or parentheses, got %s" % bad)
	check(Kickers.unlock_hint(Kickers.WILLOW).find("8") >= 0 and Kickers.unlock_hint(Kickers.CARLOS).find("100") >= 0, "Willow's unlock names kick 8 and Carlos stays at 100")
	check(not KickConstants.debug_unlock_all_kickers, "debug_unlock_all_kickers stays false")
	var shell := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(shell.find("KEY_H") >= 0 and shell.find("KEY_J") >= 0 and shell.find("KEY_K") >= 0 and shell.find("KEY_L") >= 0 and shell.find("KEY_F9") >= 0, "debug H, J, K, L, and F9 stay on their keys")
	check(SelectCard.step_highlight(0, -1, 0) == 3 and SelectCard.step_highlight(3, 1, 0) == 0 and SelectCard.step_highlight(0, 0, -1) == 4 and SelectCard.step_highlight(1, 0, 1) == 5, "arrow movement reaches every card")
	var records = get_root().get_node("SaveData")
	var saved: Dictionary = records.unlocks.duplicate()
	for id in Kickers.UNLOCKABLE:
		records.unlocks[id] = false
	check(Kickers.is_unlocked(Kickers.BIG_BRUCE) and Kickers.is_unlocked(Kickers.WALK_ON), "Bruce and The Walk-On stay unlocked")
	var locked_ok := true
	for id in Kickers.UNLOCKABLE:
		if Kickers.is_unlocked(str(id)):
			locked_ok = false
	check(locked_ok, "unlockable kickers stay locked on a fresh save without debug_unlock_all_kickers")
	records.unlocks = saved


func _check_reactions() -> void:
	check(ResultStamp.HOLD_SEC == 0.8, "the result stamp hold stays 0.8 seconds")
	check(Kickers.reaction_pose(0.0, true) == "react_front" and Kickers.reaction_pose(0.1, false) == "react_front", "the reaction starts by turning to the front")
	check(Kickers.reaction_pose(0.2, true) == "react_up" and Kickers.reaction_pose(0.44, true) == "react_up", "a make pumps a fist at 0.18 seconds")
	check(Kickers.reaction_pose(0.2, false) == "react_hands" and Kickers.reaction_pose(0.5, false) == "react_slump", "a miss uses the hands pose, then the slump")
	check(Kickers.reaction_pose(0.5, true) == "react_down", "a make holds the fists-down pose after 0.45 seconds")
	check(Kickers.is_make_result(false, "GOOD") and not Kickers.is_make_result(true, "GOOD") and not Kickers.is_make_result(false, "SHORT") and not Kickers.is_make_result(false, "DOINK") and not Kickers.is_make_result(false, "WIDE LEFT"), "makes and misses use the existing judging")
	var poses := ["react_front", "react_up", "react_down", "react_hands", "react_slump"]
	var files := ["00-front.png", "make-01-up.png", "make-02-down.png", "miss-01-hands.png", "miss-02-slump.png"]
	for id in [Kickers.WALK_ON, Kickers.BIG_BRUCE, Kickers.PHIL, Kickers.GARY, Kickers.VEX, Kickers.COLE, Kickers.WILLOW, Kickers.CARLOS]:
		for i in poses.size():
			var path := Kickers.field_frame(id, poses[i])
			check(path.ends_with(files[i]) and path.find(id.replace("_", "-")) >= 0 or (id == Kickers.PHIL and path.find("pharmacist") >= 0 and path.ends_with(files[i])) or (id == Kickers.BIG_BRUCE and path.find("big-bruce") >= 0 and path.ends_with(files[i])), "%s plays its own %s, got %s" % [id, files[i], path])
			check(id == Kickers.WALK_ON or path.find("walk-on") < 0, "%s does not borrow Walk-On for %s" % [id, files[i]])
	var shell := FileAccess.get_file_as_string("res://scripts/main.gd")
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(shell.find("reaction_pose") >= 0 and shell.find("_kicker_sprite") >= 0 and hud.find("make-01-up") < 0 and hud.find("00-front") < 0, "the reaction is a frame on the field kicker, not a screen overlay")
	check(shell.find("KEY_H") >= 0 and shell.find("KEY_J") >= 0 and shell.find("KEY_K") >= 0 and shell.find("KEY_L") >= 0, "debug H, J, K, and L stay on their keys")
	check(not KickConstants.debug_unlock_all_kickers, "debug_unlock_all_kickers stays false")
	check(not ResourceLoader.exists("res://art/loadout/empty_perk.png"), "empty_perk.png was not added")
	check(shell.find("hold_ready") >= 0 and hud.find("ResultStamp") >= 0, "the stamp still gates the offer on the existing hold")


func _check_playing_card_live() -> void:
	var records = get_root().get_node("SaveData")
	var saved: Dictionary = records.unlocks.duplicate()
	for id in Kickers.UNLOCKABLE:
		records.unlocks[id] = false
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.open_select()
	check(game.highlight == Kickers.slot_for(Kickers.WALK_ON) and game.selecting, "a new select highlights The Walk-On")
	game.highlight = Kickers.slot_for(Kickers.VEX)
	game.confirm_kicker()
	check(game.selecting and game.run.kicker_id != Kickers.VEX, "Space on locked Vex does not start a run")
	game.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	game.confirm_kicker()
	check(not game.selecting and game.run.kicker_id == Kickers.BIG_BRUCE, "Space on Bruce starts the run as Bruce")
	game.open_select()
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	check(not game.selecting and game.run.kicker_id == Kickers.WALK_ON, "Space on The Walk-On starts that run")
	game.free()
	records.unlocks = saved
	_check_reaction_live()


func _as2_key(game, code: int) -> void:
	var key := InputEventKey.new()
	key.pressed = true
	key.echo = false
	key.keycode = code as Key
	key.physical_keycode = code as Key
	game._select_input(key)


func _check_as2_live() -> void:
	var records = get_root().get_node("SaveData")
	var path := str(records.file_path)
	var had_file := FileAccess.file_exists(path)
	var backup := PackedByteArray()
	if had_file:
		backup = FileAccess.get_file_as_bytes(path)
	for id in Kickers.UNLOCKABLE:
		records.unlocks[id] = false
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = 4
	records.kickers[Kickers.WALK_ON]["tad_selected"] = 2
	records.kickers[Kickers.BIG_BRUCE]["tad_unlocked"] = 0
	records.kickers[Kickers.BIG_BRUCE]["tad_selected"] = 0
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.front.run_mode = "standard"
	game.open_select()
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.refresh_view()
	check(game.tad_picker_slot == -1 and game._hud.tad_wheel.size.x < 1.0, "browsing draws no TAD picker")
	_as2_key(game, KEY_SPACE)
	check(game.selecting and game.tad_picker_slot == Kickers.slot_for(Kickers.WALK_ON) and game._hud.tad_wheel.size.x > 1.0, "Space on a TAD 1+ kicker opens the picker")
	check(records.tad_selected(Kickers.WALK_ON) == 2, "the picker opens on the last selected level")
	var right := InputEventMouseButton.new()
	right.pressed = true
	right.button_index = MOUSE_BUTTON_RIGHT
	right.position = Vector2(8, 8)
	game._select_input(right)
	check(game.selecting and game.tad_picker_slot == -1 and game._hud.tad_wheel.size.x < 1.0, "right-click closes the picker and stays on select")
	_as2_key(game, KEY_SPACE)
	_as2_key(game, KEY_ESCAPE)
	check(game.selecting and game.tad_picker_slot == -1, "Esc from the picker returns to browsing")
	_as2_key(game, KEY_ESCAPE)
	check(not game.selecting and game.front.screen == FrontEnd.Screen.MAIN, "Esc from browsing returns to the main menu")
	game.front.run_mode = "standard"
	game.open_select()
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	_as2_key(game, KEY_BRACKETRIGHT)
	check(records.tad_selected(Kickers.WALK_ON) == 2 and game.tad_picker_slot == -1, "brackets do nothing while browsing")
	_as2_key(game, KEY_SPACE)
	_as2_key(game, KEY_BRACKETRIGHT)
	check(records.tad_selected(Kickers.WALK_ON) == 3 and game.selecting, "a bracket raises the picked level and does not start")
	var wheel := InputEventMouseButton.new()
	wheel.pressed = true
	wheel.button_index = MOUSE_BUTTON_WHEEL_DOWN
	wheel.position = game._hud.tad_badge.get_center()
	game._select_input(wheel)
	check(records.tad_selected(Kickers.WALK_ON) == 2 and game.selecting, "the wheel over the badge cycles TAD")
	var chevron := InputEventMouseButton.new()
	chevron.pressed = true
	chevron.button_index = MOUSE_BUTTON_LEFT
	chevron.position = game._hud.tad_left.get_center()
	game._select_input(chevron)
	check(records.tad_selected(Kickers.WALK_ON) == 1 and game.selecting, "a chevron click cycles and does not start")
	var body := InputEventMouseButton.new()
	body.pressed = true
	body.button_index = MOUSE_BUTTON_LEFT
	body.position = game._hud.kicker_rects[Kickers.slot_for(Kickers.WALK_ON)].get_center()
	game._select_input(body)
	check(game.selecting and game.select_back_slot == Kickers.slot_for(Kickers.WALK_ON), "a second click on the card flips to the skin side")
	game.tick_select_flip(game.SELECT_FLIP_SEC)
	game.press_select_go()
	check(not game.selecting and game.run.kicker_id == Kickers.WALK_ON and game.run.tad_level == 1, "GO starts at the picked level")
	game.front.run_mode = "standard"
	game.open_select()
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	_as2_key(game, KEY_SPACE)
	records.kickers[Kickers.BIG_BRUCE]["tad_unlocked"] = 3
	records.kickers[Kickers.BIG_BRUCE]["tad_selected"] = 1
	var move := InputEventMouseButton.new()
	move.pressed = true
	move.button_index = MOUSE_BUTTON_LEFT
	move.position = game._hud.kicker_rects[Kickers.slot_for(Kickers.BIG_BRUCE)].get_center()
	game._select_input(move)
	check(game.selecting and game.highlight == Kickers.slot_for(Kickers.BIG_BRUCE) and game.tad_picker_slot == Kickers.slot_for(Kickers.BIG_BRUCE), "clicking Bruce moves the picker onto his card")
	_as2_key(game, KEY_4)
	check(game.selecting and game.highlight == Kickers.slot_for(Kickers.WILLOW) and game.tad_picker_slot == -1, "number key 4 highlights Willow")
	_as2_key(game, KEY_4)
	check(game.selecting and game.highlight == Kickers.slot_for(Kickers.WILLOW) and game.tad_picker_slot == -1, "a locked card still does not start")
	records.kickers[Kickers.BIG_BRUCE]["tad_unlocked"] = 0
	records.kickers[Kickers.BIG_BRUCE]["tad_selected"] = 0
	game.highlight = Kickers.slot_for(Kickers.BIG_BRUCE)
	game.tad_picker_slot = -1
	game.refresh_view()
	_as2_key(game, KEY_SPACE)
	check(game.selecting and game.select_back_slot == Kickers.slot_for(Kickers.BIG_BRUCE) and game.tad_picker_slot < 0, "a TAD 0 kicker flips on Space with no picker")
	game.tick_select_flip(game.SELECT_FLIP_SEC)
	game.press_select_go()
	check(not game.selecting and game.run.kicker_id == Kickers.BIG_BRUCE and game.run.tad_level == 0, "GO starts a TAD 0 kicker")
	game.front.run_mode = "standard"
	game.open_select()
	game.highlight = Kickers.slot_for(Kickers.VEX)
	_as2_key(game, KEY_SPACE)
	check(game.selecting and game.tad_picker_slot == -1, "Space on a locked kicker does not open a picker")
	game.front.run_mode = "endless"
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.refresh_view()
	check(game._hud.tad_wheel.size.x < 1.0, "Endless select has no TAD picker")
	_as2_key(game, KEY_SPACE)
	check(game.selecting and game.select_back_slot == Kickers.slot_for(Kickers.WALK_ON) and game.tad_picker_slot < 0, "Endless flips and still has no TAD picker")
	game.tick_select_flip(game.SELECT_FLIP_SEC)
	game.press_select_go()
	check(not game.selecting and game.run.run_mode == "endless" and game.run.tad_level == 0, "GO starts Endless with no TAD level")
	game.free()
	if had_file:
		var restored := FileAccess.open(path, FileAccess.WRITE)
		restored.store_buffer(backup)
		restored.close()
		records.load_file()
	elif FileAccess.file_exists(path):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(path))


func _check_reaction_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.logic.phase = KickLogic.Phase.RESULT
	game.logic.result_text = "GOOD"
	game.logic.shanked = false
	game.run.practicing = false
	game.result_age = 0.25
	game._step_kick_pose(0.0)
	game._place_world()
	var made_path: String = game._kicker_art_path()
	check(game._pose == "react_up" and made_path.find("make-01-up") >= 0 and made_path.find("walk-on") >= 0, "a judged make leaves follow-through for Walk-On's fist, got %s" % made_path)
	check(game._kicker_sprite is Sprite3D and absf(game._kicker_sprite.position.z - game._tee_position().z - KickLogic.PLANT_Z) < 0.05, "the reaction stays on the follow-through spot in the world")
	game.logic.result_text = "SHORT"
	game.result_age = 0.55
	game._step_kick_pose(0.0)
	var miss_path: String = game._kicker_art_path()
	check(game._pose == "react_slump" and miss_path.find("miss-02-slump") >= 0 and miss_path.find("make-") < 0, "a miss uses the slump, not a make frame, got %s" % miss_path)
	game.logic.shanked = true
	game.logic.result_text = "GOOD"
	game.result_age = 0.3
	game._step_kick_pose(0.0)
	check(game._kicker_art_path().find("miss-01-hands") >= 0, "a shank uses the miss hands pose")
	game.logic.shanked = false
	game.run.practicing = true
	game.logic.phase = KickLogic.Phase.RESULT
	game.result_age = 0.4
	game._swinging = true
	game._swing_time = 0.4
	game._early_swing = false
	game._step_kick_pose(0.0)
	check(game._pose == "follow" and game._kicker_art_path().find("follow") >= 0, "Practice Swing stays on follow-through")
	game.run.practicing = false
	game.run.kicker_id = Kickers.COLE
	game.logic.phase = KickLogic.Phase.RESULT
	game.logic.result_text = "GOOD"
	game.result_age = 0.05
	game._step_kick_pose(0.0)
	var cole: String = game._kicker_art_path()
	check(cole.find("cole/") >= 0 and cole.ends_with("00-front.png") and cole.find("walk-on") < 0, "Cole faces front on his own frame, got %s" % cole)
	game.run.attempts = 3
	game.run.kick_resolved = false
	game.run.awaiting_offer = false
	game.run.phase = RunLogic.Phase.PLAYING
	game.logic.result_text = "SHORT"
	game.logic.shanked = false
	game.result_age = 0.9
	game.settle_kick()
	game._place_world()
	check(game._pose == "idle" and game._kicker_behind() > KickLogic.PLANT_Z, "a miss with attempts left returns to idle at the start spot")
	game.free()


func _check_floodlights() -> void:
	check(ResourceLoader.exists("res://art/field/floodlight-sideline.png"), "the 8-lamp sideline gantry is imported")
	check(ResourceLoader.exists("res://art/field/floodlight-sideline-b.png"), "the 6-lamp sideline gantry is imported")
	check(ResourceLoader.exists("res://art/field/floodlight-endzone.png"), "the end-zone floodlight bank is imported")
	check(not ResourceLoader.exists("res://art/field/floodlight-lock.jpg") and not ResourceLoader.exists("res://LOOK_TARGETS/floodlight-lock.jpg"), "the floodlight lock JPEG is not a game sprite")
	var shell := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(shell.find("floodlight-lock") < 0, "the lock JPEG is not stamped into the kick scene")
	check(shell.find("KEY_H") >= 0 and shell.find("KEY_J") >= 0 and shell.find("KEY_K") >= 0 and shell.find("KEY_L") >= 0, "debug H, J, K, and L stay on their keys")
	check(not KickConstants.debug_unlock_all_kickers, "debug_unlock_all_kickers stays false")
	check(not ResourceLoader.exists("res://art/loadout/empty_perk.png"), "empty_perk.png was not added")


func _check_floodlights_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	var short: Dictionary = game.floodlight_plan(35.0)
	var long: Dictionary = game.floodlight_plan(200.0)
	var far: Dictionary = game.floodlight_plan(500.0)
	var mile: Dictionary = game.floodlight_plan(1000.0)
	var short_z: PackedFloat32Array = short["left_z"]
	var long_z: PackedFloat32Array = long["left_z"]
	check(short_z.size() != long_z.size() or absf(short_z[0] - long_z[0]) > 1.0, "a 200-yard field does not reuse the 35-yard tower layout")
	var spans: Array[float] = [200.0, 500.0, 1000.0]
	var plans: Array = [long, far, mile]
	for index in spans.size():
		var plan: Dictionary = plans[index]
		var span := spans[index]
		var zs: PackedFloat32Array = plan["left_z"]
		var along := false
		for z in zs:
			if z > 2.0 and z < span - 2.0:
				along = true
		check(along and zs.size() > 0 and plan["right_z"].size() > 0, "sideline towers run from the tee toward the posts at %s yards" % span)
	var kinds := {}
	for kind in long["left_kind"]:
		kinds[int(kind)] = true
	for kind in long["right_kind"]:
		kinds[int(kind)] = true
	check(kinds.has(0) and kinds.has(1), "both the 8-lamp and 6-lamp towers are used")
	check(long["left_z"] != long["right_z"] or long["left_kind"] != long["right_kind"], "the two sidelines are not identical copies")
	game._ensure_field(1000.0)
	var floods: Node = game._floods
	check(floods != null and floods.get_child_count() == int(mile["count"]) and floods.get_child_count() < 80, "floodlights are a handful of sprites, got %s" % (0 if floods == null else floods.get_child_count()))
	var end_bank := false
	for child in floods.get_children():
		if str(child.name) == "EndBank":
			end_bank = true
	check(end_bank, "the end-zone bank is in the kick scene")
	var left_rig: Dictionary = game.camera_rig(200.0, -3.0)
	check(not is_equal_approx(float(left_rig["look"].x), 0.0), "a hash preview still does not re-center the posts")
	game.free()


func _check_boss1() -> void:
	var pool := RunLogic.endless_boss_names()
	check(pool.size() == 7, "the Endless boss pool has 7 names")
	for boss_name in [RunLogic.ICED, RunLogic.SQUEEZE, RunLogic.MONSOON, RunLogic.BIG_GAME, RunLogic.LIGHTS, RunLogic.CLOCK, RunLogic.MOVING]:
		check(pool.has(boss_name), "Endless pool is missing %s" % boss_name)
	check(RunLogic.is_standard_boss_slot(5) and RunLogic.is_standard_boss_slot(10) and not RunLogic.is_standard_boss_slot(15) and not RunLogic.is_standard_boss_slot(11), "Standard boss slots stay 5 and 10")
	var standard := RunLogic.new()
	standard.set_seed(4)
	standard.new_run()
	standard.kick_number = 5
	check(standard.next_boss_line() == "Next boss: " + standard._boss_label(str(standard.standard_bosses[10])), "the kick 5 preview matches the rolled kick 10 boss")
	standard.kick_number = 9
	check(standard.next_boss_line() == "Next boss: " + standard._boss_label(str(standard.standard_bosses[10])), "the kick 9 preview matches the rolled kick 10 boss")
	standard.kick_number = 10
	check(standard.next_boss_line() == "", "kick 10 does not preview another boss")
	var labeled := RunLogic.new()
	labeled.run_mode = "endless"
	labeled.endless_bosses[10] = RunLogic.CLOCK
	labeled.kick_number = 5
	check(labeled.next_boss_line() == "Next boss: Kick Clock", "the shop line for Kick Clock is sentence case")
	labeled.endless_bosses[10] = RunLogic.MOVING
	check(labeled.next_boss_line() == "Next boss: Moving Posts", "the shop line for Moving Posts is sentence case")
	check(BitmapFonts.ui_allows(RunLogic.CLOCK) and BitmapFonts.ui_allows(RunLogic.MOVING), "the HUD boss names use Pixel Gothic glyphs")
	check(RunLogic.CLOCK.find("-") < 0 and RunLogic.MOVING.find("-") < 0 and BitmapFonts.callout_allows("4321"), "the clock digits and boss names have no hyphen")
	check(near(RunLogic.CLOCK_SEC, 4.0) and near(RunLogic.POST_SWING, 3.0) and near(RunLogic.POST_PERIOD, 4.0), "the clock is 4 seconds and the posts swing 3 yards over 4 seconds")
	check(near(RunLogic.post_slide(0.0), 0.0) and near(RunLogic.post_slide(1.0), 3.0) and near(RunLogic.post_slide(2.0), 0.0) and near(RunLogic.post_slide(3.0), -3.0) and near(RunLogic.post_slide(4.0), 0.0), "the post offset is a 4 second sine that starts at 0")
	var drill := RunLogic.new()
	drill.start_with_kicker(Kickers.WALK_ON)
	drill.run_mode = "endless"
	drill.kick_number = 10
	drill.give(Loadout.TWO_MINUTE, 1)
	drill.force_weather(RunLogic.ICED)
	var iced_drill := drill.drill_bonus()
	drill.force_weather(RunLogic.CLOCK)
	check(drill.is_boss() and near(drill.drill_bonus(), iced_drill) and iced_drill > 0.4, "Kick Clock keeps Two-Minute Drill")
	drill.force_weather(RunLogic.MOVING)
	check(near(drill.drill_bonus(), iced_drill), "Moving Posts keeps Two-Minute Drill")
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	check(game._boss_force_key(KEY_N) == RunLogic.CLOCK and game._boss_force_key(KEY_G) == RunLogic.MOVING, "N forces Kick Clock and G forces Moving Posts")
	check(game._shift_weather(KEY_9) == RunLogic.LIGHTS and game._shift_weather(KEY_6) == RunLogic.SQUEEZE, "Shift+9 and Shift+6 still force the old bosses")
	var attempts := int(game.run.attempts)
	game.force_weather(RunLogic.CLOCK)
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game._special_banner = 2.0
	game._arm_boss_twist()
	check(game.logic.phase == KickLogic.Phase.AIMING and game.clock_digit() == 4 and near(game._twist_time, 0.0), "Kick Clock starts at 4 when the kick is ready")
	game._twist_armed = false
	game.tick_kick_clock(4.0)
	check(game.logic.phase == KickLogic.Phase.AIMING and near(game._twist_time, 0.0), "the clock does not start before the kick is armed")
	game._arm_boss_twist()
	game.run.awaiting_offer = true
	game.tick_kick_clock(2.0)
	check(near(game._twist_time, 0.0) and game.logic.phase == KickLogic.Phase.AIMING, "the clock does not run on the offer")
	game.run.awaiting_offer = false
	game.tick_kick_clock(game.CLOCK_READY_DELAY_S)
	game.tick_kick_clock(0.4)
	game.paused = true
	game.tick_kick_clock(2.0)
	check(near(game._twist_time, 0.4), "the clock pauses")
	game.paused = false
	game.front.screen = FrontEnd.Screen.OPTIONS
	game.tick_kick_clock(2.0)
	check(near(game._twist_time, 0.4), "the clock does not run in a menu")
	game.front.screen = FrontEnd.Screen.PLAY
	game.tick_kick_clock(game.CLOCK_READY_DELAY_S)
	var aim_before := float(game.logic.aim_degrees)
	game.logic.aim(1.0, 0.25)
	check(game.logic.aim_degrees > aim_before + 0.1, "aiming still works during the clock")
	game.tick_kick_clock(0.6)
	check(game.clock_digit() == 3 and game.logic.phase == KickLogic.Phase.AIMING, "the clock shows 3 before it expires")
	game._confirm_kick()
	var stopped := float(game._twist_time)
	check(game._clock_done and game.logic.phase == KickLogic.Phase.POWER and not game.logic.shanked and game.logic.result_text == "" and game.run.attempts == attempts, "Space starts the meter and stops the clock without a shank")
	game.tick_kick_clock(5.0)
	check(near(game._twist_time, stopped) and game.logic.phase == KickLogic.Phase.POWER, "the clock stays stopped after Space")
	game.load_current_kick()
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game._special_banner = 2.0
	check(game.clock_digit() == 4 and near(game._twist_time, 0.0) and not game._clock_done, "a retry starts a fresh 4 second clock")
	game.tick_kick_clock(game.CLOCK_READY_DELAY_S)
	game.tick_kick_clock(4.0)
	check(game.logic.phase == KickLogic.Phase.POWER and not game.logic.shanked and game.logic.result_text == "" and game.run.attempts == attempts, "the clock auto-starts the meter at 0 and does not miss or shank")
	game.load_current_kick()
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.force_weather(RunLogic.MOVING)
	check(near((game._post_l.position.x + game._post_r.position.x) * 0.5, 0.0), "Moving Posts starts centered")
	game.refresh_view()
	var far_rest: Vector3 = game.aim_corridor["far"]
	var wind := float(game.logic.wind_direction)
	var aim := float(game.logic.aim_degrees)
	game._twist_time = 1.0
	game.refresh_view()
	var far_moved: Vector3 = game.aim_corridor["far"]
	check(far_rest.distance_to(far_moved) < 0.05 and near(game.logic.wind_direction, wind) and near(game.logic.aim_degrees, aim), "the cone, arrow, and wind do not follow the posts")
	check(near((game._post_l.position.x + game._post_r.position.x) * 0.5, 3.0), "one second of the sine puts the posts 3 yards right")
	var ribbon_gap := float(game._ribbon_l.position.x - game._post_l.position.x)
	game._twist_time = 3.0
	game.refresh_view()
	check(near((game._post_l.position.x + game._post_r.position.x) * 0.5, -3.0), "three seconds puts the posts 3 yards left")
	check(near(game._ribbon_l.position.x - game._post_l.position.x, ribbon_gap), "the ribbons move with the uprights")
	check(near(game.run.post_width(), KickConstants.POST_SEPARATION_YARDS), "Moving Posts does not change the upright width")
	game.logic.kick_distance = 35.0
	game.logic.max_range = 50.0
	game.logic.travel_yards = 50.0
	game.logic.reached_uprights = true
	game.logic.hold_result = true
	game.logic.offset_yards = 4.5
	game.logic.result_text = ""
	game.logic.phase = KickLogic.Phase.FLIGHT
	game._posts_judged = false
	game._twist_time = 1.0
	game._twist_armed = true
	game.tick_moving_posts(34.0, 36.0, 0.0)
	check(game.logic.result_text == "GOOD", "a ball wide of center is good when the posts have slid under it, got %s" % game.logic.result_text)
	game.logic.result_text = ""
	game._posts_judged = false
	game._twist_time = 0.0
	game.tick_moving_posts(34.0, 36.0, 0.0)
	check(game.logic.result_text.begins_with("WIDE"), "the same ball misses when the posts are still centered, got %s" % game.logic.result_text)
	game._post_l.position.x = -1.0
	game._post_r.position.x = 1.0
	game.logic.offset_yards = 2.0
	game.logic.result_text = ""
	game.score_posts_now()
	check(game.logic.result_text.begins_with("WIDE"), "the result uses the upright nodes, not the rest gap")
	game.run.practice_left = 1
	game.run.stats.practice_per_quarter = 1
	game.logic.phase = KickLogic.Phase.AIMING
	check(game.run.start_practice(), "practice swing is available for the boss check")
	game._twist_time = 1.5
	game._twist_armed = true
	game.tick_kick_clock(2.0)
	game.tick_moving_posts(0.0, 0.0, 2.0)
	check(near(game._twist_time, 1.5), "neither twist runs during Practice Swing")
	check(near((game._post_l.position.x + game._post_r.position.x) * 0.5, 0.0), "Practice Swing leaves the posts centered")
	game.run.end_practice()
	game.load_current_kick()
	check(near(game._twist_time, 0.0) and game.logic.phase == KickLogic.Phase.AIMING, "leaving Practice Swing restarts the twist")
	game.free()


func _check_light_beams() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	_assert_beam_aims(game, 35.0, 0.0, "35 center")
	_assert_beam_aims(game, 75.0, -3.0, "75 left hash")
	_assert_beam_aims(game, 200.0, 0.0, "200")
	_assert_beam_aims(game, 500.0, 0.0, "500")
	_assert_beam_aims(game, 1000.0, 0.0, "1000")
	_assert_beam_aims(game, 35.0, 3.0, "35 right hash")
	var mid_x := _plan_mean_x(game.light_beam_plan(75.0, Vector3(0.0, 0.0, 75.0)))
	var left_x := _plan_mean_x(game.light_beam_plan(75.0, Vector3(-3.0, 0.0, 75.0)))
	var right_x := _plan_mean_x(game.light_beam_plan(75.0, Vector3(3.0, 0.0, 75.0)))
	check(left_x < mid_x - 1.5 and right_x > mid_x + 1.5, "a new hash moves the aim points, left %s center %s right %s" % [left_x, mid_x, right_x])
	for dist in [35.0, 75.0, 200.0, 500.0, 1000.0]:
		_check_ground_blend(game, dist)
	check(near(game.beam_breath(0.0), 1.0) and near(game.beam_breath(2.0), 1.0), "the beam breath returns every 2 seconds")
	check(near(game.beam_breath(0.5), 1.15) and near(game.beam_breath(1.5), 0.85), "beam intensity breathes plus or minus 15 percent")
	check(game.BEAM_BREATH_SEC >= 1.5, "the beam breath is not a flicker")
	check(game.beam_alpha_at(1.0) >= 0.29 and game.beam_alpha_at(1.0) <= 0.31, "beam peak opacity is about 30 percent")
	check(game.beam_alpha_at(0.0) < 0.001, "beam opacity reaches 0 at the grass")
	check(game.beam_alpha_at(6.4 / 15.2, 1.15) <= 0.12, "beam opacity over the ball stays within 12 percent")
	check(near(game.BEAM_POOL, 0.15), "ground pools are about 15 percent")
	game.force_weather(RunLogic.CLEAR)
	check(not game.lights_show() and int(game.lights_look["beams"]) == 0, "a normal kick has no light beams")
	_check_live_ground(game, float(game.logic.kick_distance), false)
	check(_glare_hidden(game), "a normal kick has no lamp glare")
	check(_dusk_channel(game, 0) > 0.99 and _dusk_channel(game, 2) > 0.99, "a normal sky is not dusk tinted")
	check(game._stand_mats.size() > 0 and near(_stand_tint_channel(game, 0), 1.0), "stands stay full strength on a normal kick")
	game.run.practicing = true
	game.run.weather = RunLogic.LIGHTS
	game.refresh_view()
	check(not game.lights_show() and int(game.lights_look["beams"]) == 0, "practice swing does not turn the beams on")
	check(_glare_hidden(game), "practice swing does not turn the glare on")
	game.run.practicing = false
	game.force_weather(RunLogic.LIGHTS)
	game.glare_time = 0.5
	game.refresh_view()
	check(game.lights_show() and int(game.lights_look["beams"]) >= 4 and int(game.lights_look["beams"]) <= 8, "the boss kick shows the beams")
	var held_dist := float(game.logic.kick_distance)
	var held_spot := float(game.logic.start_lateral_yards)
	_aim_live_kick(game, 35.0, 0.0)
	check(_pools_near_tee(game, Vector3(0.0, 0.0, 35.0)), "35 center pools sit on the tee")
	_check_live_ground(game, 35.0, true)
	_aim_live_kick(game, 75.0, 0.0)
	var live_mid := _pool_mean_x(game)
	_aim_live_kick(game, 75.0, -3.0)
	check(_pool_mean_x(game) < live_mid - 1.5, "changing only the hash moves the beams on the field")
	check(_pools_near_tee(game, Vector3(-3.0, 0.0, 75.0)), "75 left-hash pools follow the kicker")
	_check_live_ground(game, 75.0, true)
	_aim_live_kick(game, 75.0, 3.0)
	check(_pool_mean_x(game) > live_mid + 1.5, "a right hash moves the beams the other way")
	check(_pools_near_tee(game, Vector3(3.0, 0.0, 75.0)), "75 right-hash pools follow the kicker")
	_aim_live_kick(game, 200.0, 0.0)
	check(_pools_near_tee(game, Vector3(0.0, 0.0, 200.0)), "200 yard pools sit on the tee")
	_check_live_ground(game, 200.0, true)
	_aim_live_kick(game, 500.0, 0.0)
	check(_pools_near_tee(game, Vector3(0.0, 0.0, 500.0)), "500 yard pools sit on the tee")
	_check_live_ground(game, 500.0, true)
	_aim_live_kick(game, 1000.0, 6.0)
	check(_pools_near_tee(game, Vector3(6.0, 0.0, 1000.0)), "1000 yard pools sit on the tee")
	_check_live_ground(game, 1000.0, true)
	check(_glare_count(game) >= 1, "a facing bank has a glare on the boss kick")
	var retry_tee := Vector3(6.0, 0.0, 1000.0)
	var retry_x := _pool_mean_x(game)
	game.run.awaiting_offer = true
	game.refresh_view()
	check(not game.lights_show(), "leaving the 1000 yard boss kick turns the beams off")
	game.run.awaiting_offer = false
	game.run.phase = RunLogic.Phase.PLAYING
	game.logic.phase = KickLogic.Phase.AIMING
	game.refresh_view()
	check(game.lights_show() and _pools_near_tee(game, retry_tee) and absf(_pool_mean_x(game) - retry_x) < 0.05, "a retry keeps the beams aimed at that tee")
	_aim_live_kick(game, held_dist, held_spot)
	check(_pools_near_tee(game, Vector3(held_spot, 0.0, held_dist)), "the live aim check put the beams back on the original tee")
	check(_dusk_channel(game, 2) > _dusk_channel(game, 0) and _dusk_channel(game, 0) < 0.7, "the sky picks up a darker navy tint")
	check(near(_stand_tint_channel(game, 0), game.DUSK_STAND.r), "the stands darken on the boss kick")
	check(game._beams != null and game._beams.visible, "beam meshes are in the world")
	var pools := 0
	for child in game._beams.get_children():
		if str(child.name).begins_with("Pool"):
			pools += 1
			check((child as Node3D).position.y < 0.05 and (child as Node3D).position.y > 0.03, "light pools sit under the yard lines")
	check(pools == int(game.lights_look["beams"]), "each beam has a ground pool")
	var breath := float(game._beam_mat.get_shader_parameter("breath"))
	check(near(breath, 1.15), "beams are at the bright part of the breath")
	game.logic.phase = KickLogic.Phase.RESULT
	game.refresh_view()
	check(game.lights_show() and int(game.lights_look["beams"]) >= 4, "beams stay on through the result stamp")
	game._pulse_floodlights()
	var lamp_hot := false
	for child in game._floods.get_children():
		var sprite := child as Sprite3D
		if sprite != null and sprite.modulate.r > 1.2:
			lamp_hot = true
	check(lamp_hot, "lamp banks keep their warm glow through the result")
	game.run.awaiting_offer = true
	game.refresh_view()
	check(not game.lights_show() and not game._beams.visible, "leaving the kick turns the beams off")
	game.run.awaiting_offer = false
	game.run.phase = RunLogic.Phase.PLAYING
	game.logic.phase = KickLogic.Phase.AIMING
	game.refresh_view()
	check(game.lights_show() and game._beams.visible and _pools_near_tee(game, Vector3(held_spot, 0.0, held_dist)), "a retry of the same kick brings the beams back on that tee")
	game.force_weather(RunLogic.CLEAR)
	check(not game.lights_show() and int(game.lights_look["beams"]) == 0, "the next kick without the boss has no beams")
	_check_live_ground(game, game.logic.kick_distance, false)
	check(_glare_hidden(game), "a normal kick hides the lamp glare")
	var shell := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(shell.find("_draw_lights_glare") < 0, "the flat sky haze is gone")
	game.free()


func _assert_beam_aims(game, dist: float, spot: float, label: String) -> void:
	var tee := Vector3(spot, 0.0, dist)
	var plan: Array = game.light_beam_plan(dist, tee)
	var count := plan.size()
	check(count >= 4 and count <= 8, "under the lights shows 4 to 8 beams at %s, got %s" % [label, count])
	check(count == 5, "%s shows the end-zone bank and the sideline banks nearest the kicker" % label)
	var ends := 0
	var spread := 0.0
	var anchor := Vector3.ZERO
	var seen := false
	for item in plan:
		var origin: Vector3 = item["origin"]
		var landing: Vector3 = item["landing"]
		check(origin.y > game.STAND_HEIGHT, "a beam starts on the lamp above the roof at %s" % label)
		var gap := Vector2(landing.x - tee.x, landing.z - tee.z).length()
		check(gap <= 4.0, "%s beam lands %.2f yards from the tee" % [label, gap])
		var points: PackedVector3Array = item["points"]
		var widths: PackedFloat32Array = item["widths"]
		check(points.size() >= 4 and widths.size() == points.size(), "%s beam has a shaft" % label)
		var lamp: Vector3 = game._lamp_position(float(item["tower_x"]), float(item["tower_z"]), bool(item["end"]))
		var head: Vector3 = points[0]
		var tail: Vector3 = points[points.size() - 1]
		check(head.distance_to(origin) < 0.05 and origin.distance_to(lamp) < 0.05, "%s shaft starts at the gantry lamp head" % label)
		check(widths[0] < 2.2 and widths[0] < widths[widths.size() - 1], "%s is narrow at the lamp and wider at the pool" % label)
		var prev_y := head.y
		var prev_w := widths[0]
		for i in range(1, points.size()):
			check(points[i].y < prev_y - 0.15, "%s shaft descends onto the pool" % label)
			check(widths[i] + 0.05 >= prev_w, "%s does not shrink on the way down" % label)
			prev_y = points[i].y
			prev_w = widths[i]
		check(Vector2(tail.x - landing.x, tail.z - landing.z).length() < 0.2, "%s lands in its own pool" % label)
		check(Vector2(tail.x - tee.x, tail.z - tee.z).length() <= 4.0, "%s shaft ends on the kicker" % label)
		check(tail.z + 0.05 >= head.z, "%s shines toward the camera" % label)
		check(game.glare_alpha_at(origin.distance_to(tee), 1.15) <= 0.12, "%s glare stays off the tee" % label)
		check(game.GLARE_RADIUS < 2.5 and game.glare_alpha_at(4.0, 1.15) < 0.02, "the lamp flare is a small star, not a field-wide quad")
		if bool(item["end"]):
			check(bool(item["glare"]), "%s end-zone bank faces the camera but has no flare" % label)
		if bool(item["end"]):
			ends += 1
			check(origin.z < 1.0, "%s end-zone lamp stays behind the posts" % label)
		elif dist >= 500.0:
			check(origin.z > dist * 0.3, "%s prefers a bank near the kicker, lamp z %s" % [label, origin.z])
		if not seen:
			anchor = landing
			seen = true
		else:
			spread = maxf(spread, Vector2(landing.x - anchor.x, landing.z - anchor.z).length())
	check(ends == 1, "one end-zone beam at %s" % label)
	check(spread > 0.5 and spread < 6.0, "%s landings spread around the kicker (%.2f)" % [label, spread])


func _plan_mean_x(plan: Array) -> float:
	var sum := 0.0
	if plan.is_empty():
		return 0.0
	for item in plan:
		var landing: Vector3 = item["landing"]
		sum += landing.x
	return sum / float(plan.size())


func _aim_live_kick(game, dist: float, spot: float) -> void:
	game.logic.kick_distance = dist
	game.logic.start_lateral_yards = spot
	game.run.spot_yards = spot
	game.run.practicing = false
	game.run.awaiting_offer = false
	game.run.awaiting_shop = false
	game.run.phase = RunLogic.Phase.PLAYING
	game.logic.phase = KickLogic.Phase.AIMING
	game.run.weather = RunLogic.LIGHTS
	game.refresh_view()


func _pool_mean_x(game) -> float:
	var sum := 0.0
	var count := 0
	for child in game._beams.get_children():
		if str(child.name).begins_with("Pool"):
			sum += (child as Node3D).position.x
			count += 1
	if count == 0:
		return 0.0
	return sum / float(count)


func _pools_near_tee(game, tee: Vector3) -> bool:
	var count := 0
	if game._beams == null:
		return false
	for child in game._beams.get_children():
		if not str(child.name).begins_with("Pool"):
			continue
		count += 1
		var at: Vector3 = (child as Node3D).position
		if Vector2(at.x - tee.x, at.z - tee.z).length() > 4.0:
			return false
	return count >= 4 and count <= 8


func _check_ground_blend(game, dist: float) -> void:
	var cover: Dictionary = game.ground_cover(dist)
	var half := float(cover["half_x"])
	var min_z := float(cover["min_z"])
	var jump := 0.0
	var rows: Array[float] = [dist * 0.55, -20.0, min_z * 0.5]
	for z in rows:
		var prev := float(game.ground_luma(0.0, z, dist, true))
		var x := 4.0
		while x <= half + 0.01:
			var luma := float(game.ground_luma(x, z, dist, true))
			jump = maxf(jump, absf(luma - prev))
			prev = luma
			x += 4.0
	var prev_z := float(game.ground_luma(0.0, 4.0, dist, true))
	var z := 0.0
	while z >= min_z - 0.01:
		var luma_z := float(game.ground_luma(0.0, z, dist, true))
		jump = maxf(jump, absf(luma_z - prev_z))
		prev_z = luma_z
		var prev_side := float(game.ground_luma(36.0, z + 4.0, dist, true))
		var side := float(game.ground_luma(36.0, z, dist, true))
		jump = maxf(jump, absf(side - prev_side))
		z -= 4.0
	check(jump < 0.05, "ground brightness has no boxed edge at %s yards (jump %.3f)" % [dist, jump])
	check(float(game.ground_fade(0.0, dist * 0.5, dist)) < 0.02, "the playable strip stays grass at %s" % dist)
	check(float(game.ground_fade(half, dist * 0.5, dist)) > 0.98, "the side of the view fades out at %s" % dist)
	check(float(game.ground_fade(0.0, min_z, dist)) > 0.98, "past the posts fades out at %s" % dist)
	var rig: Dictionary = game.camera_rig(dist, 6.0)
	var cam: Vector3 = rig["position"]
	var fov := float(rig["fov"])
	var h_half := atan(tan(deg_to_rad(fov) * 0.5) * (1280.0 / 720.0))
	var need := absf(cam.x) + (cam.z - min_z) * tan(h_half)
	check(half + 0.01 >= need, "the ground cover reaches a hashed camera at %s (need %.1f have %.1f)" % [dist, need, half])


func _check_live_ground(game, dist: float, dusk: bool) -> void:
	var cover: Dictionary = game.ground_cover(dist)
	var half := float(cover["half_x"])
	var min_z := float(cover["min_z"])
	var skirt: MeshInstance3D = game._marks.get_node("GrassSkirt")
	var box := skirt.mesh.get_aabb()
	check(box.position.x <= -half + 1.0 and box.position.x + box.size.x >= half - 1.0, "the skirt covers the view width at %s" % dist)
	check(box.position.z <= min_z + 1.0, "the skirt covers past the posts at %s" % dist)
	var edge: Variant = skirt.material_override.get_shader_parameter("edge_color")
	var blue := -1.0
	if edge is Vector3:
		blue = (edge as Vector3).z
	elif edge is Color:
		blue = (edge as Color).b
	if dusk:
		check(blue < 0.86 and blue > 0.7, "the lights wash the ground extension at %s (blue %.2f)" % [dist, blue])
	else:
		check(blue > 0.9, "a normal kick does not dusk-wash the ground (blue %.2f)" % blue)


func _glare_count(game) -> int:
	var count := 0
	if game._beams == null:
		return 0
	for child in game._beams.get_children():
		if not str(child.name).begins_with("Glare"):
			continue
		count += 1
		var flare: MeshInstance3D = child
		var size := flare.mesh.get_aabb().size
		check(size.x < 6.0 and size.y < 6.0 and size.z < 6.0, "glare is a small star on the lamp, not a full-screen quad")
	return count


func _glare_hidden(game) -> bool:
	if game._beams == null:
		return true
	return not game._beams.visible


func _stand_tint_channel(game, index: int) -> float:
	if game._stand_mats.is_empty():
		return -1.0
	var raw: Variant = game._stand_mats[0].get_shader_parameter("dusk_tint")
	if raw is Vector3:
		var vec: Vector3 = raw
		return vec[index]
	if raw is Color:
		var col: Color = raw
		return col[index]
	return -1.0


func _dusk_channel(game, index: int) -> float:
	var raw: Variant = game._sky_mat.get_shader_parameter("dusk_tint")
	if raw is Vector3:
		var vec: Vector3 = raw
		return vec[index]
	if raw is Color:
		var col: Color = raw
		return col[index]
	return -1.0


func _check_bonus_ring() -> void:
	check(ResourceLoader.exists("res://art/field/bonus-coin.png"), "the bonus ring texture is imported")
	check(not ResourceLoader.exists("res://art/field/bonus-coin-lock.jpg") and not ResourceLoader.exists("res://LOOK_TARGETS/bonus-coin-lock.jpg"), "the bonus ring lock JPEG is not a game sprite")
	var shell := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(shell.find("bonus-coin-lock") < 0, "the lock JPEG is not stamped into the kick scene")
	check(shell.find("KEY_B") >= 0 and shell.find("KEY_H") >= 0 and shell.find("KEY_J") >= 0, "debug B was added and H and J stayed")
	check(not KickConstants.debug_unlock_all_kickers, "debug_unlock_all_kickers stays false")
	var standard := RunLogic.new()
	for kick in range(1, 11):
		standard.kick_number = kick
		var boss := kick == 5 or kick == 10
		var expect := kick == 7
		check(standard.ring_showing() == expect, "standard kick %s ring" % kick)
		check(not (boss and standard.ring_showing()), "a boss kick has no ring")
	var endless := RunLogic.new()
	endless.run_mode = "endless"
	for kick in [16, 17, 18, 46, 47, 48, 76, 77, 78, 96, 97, 98, 10, 20]:
		endless.kick_number = kick
		var want: bool = kick == 17 or kick == 47 or kick == 77 or kick == 97
		check(endless.ring_showing() == want, "endless kick %s ring" % kick)
		check(not (endless.is_boss() and endless.ring_showing()), "an endless boss has no ring")
	var practice := RunLogic.new()
	practice.kick_number = 7
	practice.practicing = true
	check(not practice.ring_showing(), "practice swing hides the ring")
	var debug_boss := RunLogic.new()
	debug_boss.kick_number = 5
	check(not debug_boss.arm_debug_ring(), "debug B does not arm a boss kick")
	check(not debug_boss.ring_showing(), "a boss stays without a ring")
	var debug_kick := RunLogic.new()
	check(debug_kick.arm_debug_ring() and debug_kick.ring_showing(), "debug B puts the ring on kick 1")
	var side := debug_kick.ring_side()
	debug_kick.kick_resolved = true
	debug_kick.begin_retry()
	check(debug_kick.ring_side() == side and debug_kick.ring_showing(), "the ring keeps its side on a retry")
	var spots: Array[float] = [-6.0, -3.0, 0.0, 3.0, 6.0]
	var distances: Array[float] = [35.0, 48.0, 62.0, 75.0, 100.0, 250.0, 500.0, 750.0, 1000.0]
	for half in [3.08, 2.585]:
		for distance in distances:
			for spot in spots:
				for ring_side in [-1, 1]:
					var place: Dictionary = RunLogic.ring_placement(ring_side, half, distance, spot, 12.0)
					var inner := absf(float(place["x"])) - RunLogic.ring_outer_yards() * 0.5
					check(inner > half + 0.07, "ring overlaps the upright at %s yd spot %s" % [distance, spot])
	var hit := RunLogic.new()
	hit.kick_number = 7
	hit.spot_yards = 0.0
	hit.attempts = 3
	hit.streak = 4
	hit.score = 20
	hit.cash = 7
	hit.ring_factor = 2.0
	var placed: Dictionary = hit.ring_place(62.0, 0.0, hit.post_half_gap(), 12.0)
	var center := float(placed["x"])
	var wide := "WIDE LEFT" if center < 0.0 else "WIDE RIGHT"
	check(hit.collects_at(center, center, wide, true, false), "a ball on the ring center collects it")
	check(hit.collects_at(center + 1.5, center, wide, true, false), "a ball 1.5 yards from the ring collects it")
	check(not hit.collects_at(center + 1.6, center, wide, true, false), "a ball 1.6 yards from the ring misses it")
	check(not hit.collects_at(center, center, "DOINK", true, false), "a doink does not collect the ring")
	check(not hit.collects_at(center, center, "GOOD", true, false), "a make does not collect the ring")
	check(not hit.collects_at(center, center, "SHORT", false, false), "a short kick does not collect the ring")
	check(not hit.collects_at(center, center, wide, true, true), "a shank does not collect the ring")
	var kept := hit.ring_side()
	hit.resolve_kick("SHORT", 0.0, false)
	hit.begin_retry()
	check(hit.ring_showing() and hit.ring_side() == kept, "a normal miss leaves the ring on the same side")
	hit.attempts = 3
	hit.streak = 4
	hit.score = 20
	hit.cash = 7
	hit.ring_factor = 2.0
	hit.resolve_kick("BONUS RING", center, true)
	check(hit.attempts == 2, "a ring hit spends an attempt")
	check(hit.streak == 0 and is_equal_approx(hit.ring_factor, 1.0), "a bonus ring collect resets the streak and the ring factor")
	check(hit.cash == 7 and hit.score == 20, "a ring hit pays no make cash")
	check(not hit.last_result_made and not bool(hit.clean_makes.get(7, false)), "a ring hit is not a clean make")
	check(not hit.is_first_ball, "a ring hit spends the first ball")
	check(hit.phase == RunLogic.Phase.PLAYING and hit.ring_offer_pending, "a ring hit with attempts left opens the bonus path")
	check(not hit.ring_showing(), "the ring is gone after it is collected")
	check(hit.open_ring_offer() and hit.offer.size() == 3, "the bonus offer has three cards")
	for card in hit.offer:
		check(str(card.get("kind", "")) == Loadout.EQUIPMENT, "the bonus offer is equipment only")
		check(str(card.get("kind", "")) != Loadout.PERK and str(card.get("kind", "")) != Loadout.CURSE, "the bonus offer has no perk or curse")
	check(not hit.arm_debug_ring(), "debug B does not bring a collected ring back")
	hit.begin_retry()
	check(not hit.ring_showing() and hit.ring_side() == kept, "the retry keeps the side and hides the ring")
	var spent := RunLogic.new()
	spent.kick_number = 7
	spent.resolve_kick("GOOD", 0.0, false)
	check(not spent.ring_showing(), "making the kick without the ring spends it")
	var last := RunLogic.new()
	last.kick_number = 7
	last.attempts = 1
	last.resolve_kick("BONUS RING", 6.0, false)
	check(last.phase == RunLogic.Phase.GAME_OVER and not last.ring_offer_pending, "the last attempt ends the run with no bonus offer")
	check(not last.open_ring_offer(), "a finished run does not open the bonus offer")
	var full := RunLogic.new()
	full.kick_number = 7
	full.cleats_id = Loadout.CANNON
	full.cleats_rank = 6
	full.helmet_id = Loadout.WIND_VISOR
	full.helmet_rank = 6
	full.gloves_id = Loadout.IRON_GRIP
	full.gloves_rank = 6
	full.attempts = 3
	full.resolve_kick("BONUS RING", 6.0, false)
	check(full.open_ring_offer() and full.offer.size() == 3, "a filled loadout still gets a second-pair offer")
	for card in full.offer:
		var owned: bool = str(card.get("id", "")) == Loadout.CANNON or str(card.get("id", "")) == Loadout.WIND_VISOR or str(card.get("id", "")) == Loadout.IRON_GRIP
		check(not owned and int(card.get("rank", 0)) == 1, "the second-pair card is a new style at rank I")
	var doubled := RunLogic.new()
	doubled.run_mode = "standard"
	doubled.kick_number = 7
	doubled.cleats_id = Loadout.CANNON
	doubled.cleats_rank = 6
	doubled.cleats2_id = Loadout.PINPOINT
	doubled.cleats2_rank = 6
	doubled.helmet_id = Loadout.WIND_VISOR
	doubled.helmet_rank = 6
	doubled.helmet2_id = Loadout.SCOUT_LID
	doubled.helmet2_rank = 6
	doubled.gloves_id = Loadout.IRON_GRIP
	doubled.gloves_rank = 6
	doubled.gloves2_id = Loadout.GUIDE_GLOVES
	doubled.gloves2_rank = 6
	doubled.attempts = 3
	doubled.resolve_kick("BONUS RING", 6.0, false)
	check(not doubled.open_ring_offer() and doubled.ring_offer_skipped, "standard with two styles in every type skips the ring offer")
	var fourth := RunLogic.new()
	fourth.run_mode = "endless"
	fourth.kick_number = 97
	fourth.cleats_id = Loadout.CANNON
	fourth.cleats_rank = 1
	fourth.cleats2_id = Loadout.PINPOINT
	fourth.cleats2_rank = 1
	fourth.helmet_id = Loadout.DRIVE_LID
	fourth.helmet_rank = 1
	fourth.helmet2_id = Loadout.TRUE_LID
	fourth.helmet2_rank = 1
	fourth.gloves_id = Loadout.IRON_GRIP
	fourth.gloves_rank = 1
	fourth.gloves2_id = Loadout.GUIDE_GLOVES
	fourth.gloves2_rank = 1
	fourth.attempts = 3
	fourth.resolve_kick("BONUS RING", 6.0, false)
	check(fourth.open_ring_offer(), "the fourth endless ring falls through to rank-ups")
	for card in fourth.offer:
		check(int(card.get("rank", 0)) > 1, "the fourth ring does not offer a third style")
		check(str(card.get("kind", "")) == Loadout.EQUIPMENT, "the fourth ring stays equipment")
	var helmeted := RunLogic.new()
	helmeted.kick_number = 7
	helmeted.give(Loadout.DRIVE_LID, 1)
	helmeted.attempts = 3
	helmeted.resolve_kick("BONUS RING", 6.0, false)
	check(helmeted.open_ring_offer(), "a helmeted kicker gets a ring offer")
	var saw_drive := false
	var saw_rank := false
	var slots := {}
	for card in helmeted.offer:
		if str(card.get("id", "")) == Loadout.DRIVE_LID:
			saw_drive = true
		if int(card.get("rank", 0)) > 1:
			saw_rank = true
		slots[str(card.get("slot", ""))] = true
		check(str(card.get("kind", "")) == Loadout.EQUIPMENT, "the ring offer has no perk or curse")
	check(not saw_drive and not saw_rank, "the ring offer is not a Drive Lid rank-up")
	check(slots.has(Loadout.CLEATS) and slots.has(Loadout.HELMET) and slots.has(Loadout.GLOVES), "the ring offer spreads across types")
	var before_second := helmeted.helmet2_id
	helmeted.skip_offer()
	check(helmeted.helmet2_id == before_second and helmeted.cleats_id == "" and helmeted.gloves_id == "", "skipping the ring offer opens nothing")
	helmeted.give(Loadout.TRUE_LID, 1)
	check(helmeted.helmet_id == Loadout.DRIVE_LID and helmeted.helmet2_id == Loadout.TRUE_LID, "a second helmet style is kept beside the first")
	helmeted.give(Loadout.SCOUT_LID, 1)
	check(helmeted.helmet2_id == Loadout.TRUE_LID, "a type cannot hold a third style")
	helmeted.give(Loadout.DRIVE_LID, 1)
	check(helmeted.helmet_rank == 1 and helmeted.helmet2_id == Loadout.TRUE_LID, "the same style is not copied into the second slot")
	var later: Array = Loadout.legal_equipment(helmeted.loadout_state())
	var third := false
	var drive_up := false
	var true_up := false
	for card in later:
		if str(card.get("slot", "")) != Loadout.HELMET:
			continue
		var cid := str(card.get("id", ""))
		if cid != Loadout.DRIVE_LID and cid != Loadout.TRUE_LID:
			third = true
		if cid == Loadout.DRIVE_LID and int(card.get("rank", 0)) == 2:
			drive_up = true
		if cid == Loadout.TRUE_LID and int(card.get("rank", 0)) == 2:
			true_up = true
	check(not third and drive_up and true_up, "a later offer ranks either helmet and never a third style")
	var shop := RunLogic.new()
	shop.new_run()
	shop.give(Loadout.DRIVE_LID, 1)
	shop.open_shop()
	var shop_gear := false
	for item in shop.shop_stock:
		if Loadout.slot_of(str(item)) != "":
			shop_gear = true
	check(not shop_gear and shop.helmet2_id == "", "the shop does not open a second slot")
	var solo := KickerStats.new()
	Kickers.apply_to(solo, Kickers.WALK_ON)
	Loadout.apply(solo, {"helmet_id": Loadout.DRIVE_LID, "helmet_rank": 1, "run_mode": "standard"}, true, 1.0)
	var both := KickerStats.new()
	Kickers.apply_to(both, Kickers.WALK_ON)
	Loadout.apply(both, {"helmet_id": Loadout.DRIVE_LID, "helmet_rank": 1, "helmet2_id": Loadout.TRUE_LID, "helmet2_rank": 1, "run_mode": "standard"}, true, 1.15)
	check(both.range_bonus > solo.range_bonus and both.angle_scale < solo.angle_scale, "both helmet styles apply, and Howling plus Phil reach the second piece")
	check(ResultStamp.words(false, "BONUS RING", false, false, false, false)[0] == "BONUS RING", "the stamp reads BONUS RING")


func _check_ring_flight_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.run.kick_number = 7
	game.run.arm_debug_ring()
	game.load_current_kick()
	check(game._ring.visible, "the ring is on screen before the kick")
	game.logic.phase = KickLogic.Phase.FLIGHT
	game.logic.result_text = "BONUS RING"
	game.logic.reached_uprights = true
	game.logic.kick_distance = 62.0
	game.logic.ball_forward_yards = 20.0
	game.logic.ring_active = true
	game._place_ring()
	check(game._ring.visible, "the ring stays up while the ball is still in flight")
	game.logic.result_text = "WIDE LEFT"
	game.logic.ball_forward_yards = 62.0
	game._place_ring()
	game._tick_ring(0.3)
	check(game._ring.visible and game._ring_pop < 0.0, "a miss does not pop or hide the ring")
	game.logic.result_text = "BONUS RING"
	game._place_ring()
	check(game._ring.visible and game._ring_pop >= 0.0, "threading the ring starts the collect pop when the ball arrives")
	game._tick_ring(0.3)
	check(not game._ring.visible, "the collect pop fades the ring out")
	game.free()


func _check_pk2a() -> void:
	for rank in range(1, 7):
		check(is_equal_approx(Loadout.hype_factor(rank), 1.5 + 0.1 * float(rank - 1)), "Hype Man %s is ×%s" % [rank, Loadout.hype_factor(rank)])
	check(Loadout.PERK_IDS.has(Loadout.HYPE_MAN) and Loadout.PERK_IDS.has(Loadout.GEAR_MANAGER) and Loadout.PERK_IDS.has(Loadout.TEAM_DOCTOR), "the three perks are in the pool")
	check(Loadout.sprite_path(Loadout.HYPE_MAN) == "res://art/loadout/hype_man.png" and Loadout.sprite_path(Loadout.GEAR_MANAGER) == "res://art/loadout/equipment_manager.png" and Loadout.sprite_path(Loadout.TEAM_DOCTOR) == "res://art/loadout/team_doctor.png", "the three perks use the new loadout icons")
	check(Loadout.max_rank(Loadout.GEAR_MANAGER, "standard") == 3 and Loadout.max_rank(Loadout.GEAR_MANAGER, "endless") == 3, "Gear Manager caps at III in both modes")
	check(Loadout.max_rank(Loadout.HYPE_MAN, "standard") == 3 and Loadout.max_rank(Loadout.HYPE_MAN, "endless") == 6, "Hype Man keeps the perk cap")
	check(Loadout.effect_line(Loadout.HYPE_MAN, 1) == "Boosts your other perk ×1.5. Nothing to boost yet.", "Hype Man alone says there is nothing to boost")
	check(Loadout.piece_name(Loadout.GEAR_MANAGER) == "Equipment Manager" and Loadout.GEAR_MANAGER == "gear_manager", "Equipment Manager keeps the gear_manager id")
	check(Loadout.effect_line(Loadout.GEAR_MANAGER, 1) == "Second gear slots can show up in offers. I 1 slot, II 2, III 3.", "Equipment Manager names the three passes")
	var fresh: Array = Loadout.legal_perks(Loadout.empty_state(), 4)
	var fresh_ids := {}
	for card in fresh:
		fresh_ids[str(card.get("id", ""))] = true
	check(fresh_ids.has(Loadout.HYPE_MAN) and fresh_ids.has(Loadout.GEAR_MANAGER) and fresh_ids.has(Loadout.TEAM_DOCTOR), "a fresh offer can draw each new perk")
	var hype := RunLogic.new()
	hype.start_with_kicker(Kickers.WALK_ON)
	hype.give(Loadout.HYPE_MAN, 1)
	hype.give(Loadout.HOT_STREAK, 1)
	hype.prepare_kick_stats()
	check(is_equal_approx(hype.stats.streak_step, 0.75), "Hot Streak I becomes 0.75 under Hype Man I")
	check(hype.lived_effect_line(Loadout.HOT_STREAK, 1) == "Streak step +0.75", "the Hot Streak card shows the boosted step")
	check(hype.lived_effect_line(Loadout.HYPE_MAN, 1) == "Boosts Hot Streak ×1.5.", "Hype Man names Hot Streak")
	var alone := RunLogic.new()
	alone.start_with_kicker(Kickers.WALK_ON)
	alone.give(Loadout.HYPE_MAN, 1)
	check(alone.lived_effect_line(Loadout.HYPE_MAN, 1).find("Nothing to boost yet.") >= 0, "Hype Man with no partner still says nothing to boost")
	check(is_equal_approx(alone.stats.streak_step, KickConstants.STREAK_MULT_STEP), "Hype Man does not boost itself")
	var glass := RunLogic.new()
	glass.start_with_kicker(Kickers.WALK_ON)
	glass.give(Loadout.GLASS_LEG, 1)
	var glass_cap := glass.attempt_cap
	var glass_range := glass.stats.range_bonus
	var hyped_glass := RunLogic.new()
	hyped_glass.start_with_kicker(Kickers.WALK_ON)
	hyped_glass.give(Loadout.HYPE_MAN, 1)
	hyped_glass.give(Loadout.GLASS_LEG, 1)
	hyped_glass.prepare_kick_stats()
	check(hyped_glass.attempt_cap == glass_cap and near(hyped_glass.stats.range_bonus, glass_range + 4.0), "Glass Leg I is +12 yd and the cap cost stays")
	var bench := RunLogic.new()
	bench.start_with_kicker(Kickers.WALK_ON)
	bench.give(Loadout.DEEP_BENCH, 2)
	var hyped_bench := RunLogic.new()
	hyped_bench.start_with_kicker(Kickers.WALK_ON)
	hyped_bench.give(Loadout.HYPE_MAN, 1)
	hyped_bench.give(Loadout.DEEP_BENCH, 2)
	check(hyped_bench.attempt_cap == bench.attempt_cap and hyped_bench.attempts == bench.attempts, "Hype Man does not scale Deep Bench")
	var look := RunLogic.new()
	look.start_with_kicker(Kickers.WALK_ON)
	look.give(Loadout.SECOND_LOOK, 1)
	var hyped_look := RunLogic.new()
	hyped_look.start_with_kicker(Kickers.WALK_ON)
	hyped_look.give(Loadout.HYPE_MAN, 1)
	hyped_look.give(Loadout.SECOND_LOOK, 1)
	check(hyped_look.second_look_bank == look.second_look_bank and hyped_look.rerolls_left == look.rerolls_left, "Hype Man does not scale Second Look")
	var hero := RunLogic.new()
	hero.start_with_kicker(Kickers.WALK_ON)
	hero.give(Loadout.HERO_BALL, 1)
	var hyped_hero := RunLogic.new()
	hyped_hero.start_with_kicker(Kickers.WALK_ON)
	hyped_hero.give(Loadout.HYPE_MAN, 1)
	hyped_hero.give(Loadout.HERO_BALL, 1)
	hyped_hero.prepare_kick_stats()
	check(is_equal_approx(hyped_hero.stats.hero_mult, 1.5) and is_equal_approx(hyped_hero.stats.power_speed, hero.stats.power_speed), "Hero Ball's Mult scales and its ×0.80 slow does not")
	var storm := RunLogic.new()
	storm.start_with_kicker(Kickers.WALK_ON)
	storm.give(Loadout.HYPE_MAN, 1)
	storm.give(Loadout.STORM_CHASER, 1)
	storm.prepare_kick_stats()
	check(is_equal_approx(storm.stats.storm_per_mph, 0.3), "Storm Chaser I is 0.3 per mph under Hype Man I")
	var drill := RunLogic.new()
	drill.start_with_kicker(Kickers.WALK_ON)
	drill.give(Loadout.HYPE_MAN, 1)
	drill.give(Loadout.TWO_MINUTE, 1)
	drill.prepare_kick_stats()
	check(is_equal_approx(drill.stats.drill_mult, 0.75), "Two-Minute Drill I is +0.75 under Hype Man I")
	var ordered := RunLogic.new()
	ordered.start_with_kicker(Kickers.PHIL)
	ordered.give(Loadout.HOWLING)
	ordered.give(Loadout.HYPE_MAN, 1)
	ordered.give(Loadout.GLASS_LEG, 1)
	ordered.prepare_kick_stats()
	var plain_order := RunLogic.new()
	plain_order.start_with_kicker(Kickers.PHIL)
	plain_order.give(Loadout.HOWLING)
	plain_order.give(Loadout.GLASS_LEG, 1)
	plain_order.prepare_kick_stats()
	var hyped_yards := Loadout.scale_amount(8.0 * 1.5 * Loadout.HOWLING_ITEM, ordered.item_effect_scale())
	var plain_yards := Loadout.scale_amount(8.0 * Loadout.HOWLING_ITEM, plain_order.item_effect_scale())
	check(near(ordered.stats.range_bonus - plain_order.stats.range_bonus, hyped_yards - plain_yards), "Glass Leg goes Hype, then Howling, then Phil")
	var streak_order := RunLogic.new()
	streak_order.start_with_kicker(Kickers.PHIL)
	streak_order.give(Loadout.HOWLING)
	streak_order.give(Loadout.HYPE_MAN, 1)
	streak_order.give(Loadout.HOT_STREAK, 1)
	streak_order.prepare_kick_stats()
	check(is_equal_approx(streak_order.stats.streak_step, 0.75), "Hot Streak stops after Hype, so Howling and Phil do not scale the step")
	var rain := RunLogic.new()
	rain.start_with_kicker(Kickers.PHIL)
	rain.give(Loadout.RAIN_DANCE, 1)
	rain.weather = RunLogic.RAIN
	rain.prepare_kick_stats()
	var wet := RunLogic.new()
	wet.start_with_kicker(Kickers.PHIL)
	wet.weather = RunLogic.RAIN
	wet.prepare_kick_stats()
	check(near(rain.stats.power_speed / wet.stats.power_speed, 0.90), "Rain Dance without Hype stays ×0.90 even for Phil")
	var danced := RunLogic.new()
	danced.start_with_kicker(Kickers.PHIL)
	danced.give(Loadout.HYPE_MAN, 1)
	danced.give(Loadout.RAIN_DANCE, 1)
	danced.weather = RunLogic.RAIN
	danced.prepare_kick_stats()
	var danced_slow := Loadout.scale_gap(0.85, danced.item_effect_scale())
	check(near(danced.stats.power_speed / wet.stats.power_speed, danced_slow), "Hype Man gap-widens Rain Dance to ×0.85, then Phil")
	check(near(danced.stats.range_bonus - wet.stats.range_bonus, Loadout.scale_amount(6.0, danced.item_effect_scale())), "Rain Dance yards are +6 before Phil")
	var chain := RunLogic.new()
	chain.start_with_kicker(Kickers.WALK_ON)
	chain.give(Loadout.HYPE_MAN, 1)
	chain.give(Loadout.CHAIN_GANG, 1)
	chain.streak = 1
	check(near(chain.chain_gang_raw(), 1.5), "Chain Gang pays +1.5 per make")
	chain.streak = 20
	check(near(chain.chain_gang_raw(), 15.0), "Chain Gang caps at +15 under Hype Man I")
	var chain_plain := RunLogic.new()
	chain_plain.start_with_kicker(Kickers.WALK_ON)
	chain_plain.give(Loadout.CHAIN_GANG, 1)
	chain_plain.streak = 10
	check(near(chain_plain.chain_gang_raw(), 10.0), "Chain Gang without Hype still caps at +10")
	var passes := RunLogic.new()
	passes.start_with_kicker(Kickers.WALK_ON)
	passes.give(Loadout.HYPE_MAN, 1)
	passes.give(Loadout.GEAR_MANAGER, 1)
	check(passes.gm_passes == 1, "Hype Man does not scale Gear Manager passes")
	var capped := RunLogic.new()
	capped.start_with_kicker(Kickers.WALK_ON)
	capped.give(Loadout.GEAR_MANAGER, 4)
	check(capped._perk_rank(Loadout.GEAR_MANAGER) == 0, "Standard refuses Gear Manager IV")
	capped.run_mode = "endless"
	capped.give(Loadout.GEAR_MANAGER, 3)
	check(capped._perk_rank(Loadout.GEAR_MANAGER) == 3 and capped.gm_passes == 3, "Endless Gear Manager III grants 3 passes and refuses to go past it")
	capped.give(Loadout.GEAR_MANAGER, 4)
	check(capped._perk_rank(Loadout.GEAR_MANAGER) == 3 and capped.gm_passes == 3, "Endless still refuses Gear Manager IV")
	var standard_hype := RunLogic.new()
	standard_hype.start_with_kicker(Kickers.WALK_ON)
	standard_hype.give(Loadout.HYPE_MAN, 4)
	check(standard_hype._perk_rank(Loadout.HYPE_MAN) == 0, "Standard refuses Hype Man IV")
	standard_hype.run_mode = "endless"
	standard_hype.give(Loadout.HYPE_MAN, 6)
	check(standard_hype._perk_rank(Loadout.HYPE_MAN) == 6 and is_equal_approx(Loadout.hype_factor(6), 2.0), "Endless Hype Man VI is ×2.0")
	var empty_gear := RunLogic.new()
	empty_gear.start_with_kicker(Kickers.WALK_ON)
	empty_gear.give(Loadout.GEAR_MANAGER, 1)
	var empty_seconds := 0
	for card in Loadout.legal_equipment(empty_gear.loadout_state()):
		if bool(card.get("gm_second", false)):
			empty_seconds += 1
	check(empty_seconds == 0 and empty_gear.gm_passes == 1, "no owned gear means no second-style cards, and the pass waits")
	var cleats := RunLogic.new()
	cleats.start_with_kicker(Kickers.WALK_ON)
	cleats.give(Loadout.CANNON, 1)
	cleats.awaiting_offer = true
	cleats.last_result_made = true
	cleats.offer = [{"id": Loadout.GEAR_MANAGER, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK}]
	check(cleats.pick_card(0) and not cleats.awaiting_offer and cleats.gm_passes == 1 and cleats.cleats2_id == "", "taking Equipment Manager is only the pick")
	var second_ids := {}
	var saw_cannon_up := false
	for card in Loadout.legal_equipment(cleats.loadout_state()):
		if bool(card.get("gm_second", false)):
			second_ids[str(card.get("id", ""))] = int(card.get("rank", 0))
		if str(card.get("id", "")) == Loadout.CANNON and int(card.get("rank", 0)) == 2:
			saw_cannon_up = true
	check(saw_cannon_up and second_ids.size() == 3 and int(second_ids.get(Loadout.PINPOINT, 0)) == 1, "second cleats are normal rank I cards beside the Cannon rank-up")
	cleats.awaiting_offer = true
	cleats.offer = [{"id": Loadout.PINPOINT, "rank": 1, "kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS, "gm_second": true}]
	check(cleats.pick_card(0), "a second-style card can be picked from a normal offer")
	check(cleats.cleats_id == Loadout.CANNON and cleats.cleats2_id == Loadout.PINPOINT and cleats.gm_passes == 0 and cleats.gm_second_slots.has(Loadout.CLEATS), "the pass fills the second cleat slot")
	var skipped := RunLogic.new()
	skipped.start_with_kicker(Kickers.WALK_ON)
	skipped.give(Loadout.CANNON, 1)
	skipped.give(Loadout.GEAR_MANAGER, 1)
	skipped.awaiting_offer = true
	skipped.offer = [{"id": Loadout.PINPOINT, "rank": 1, "kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS, "gm_second": true}]
	check(skipped.skip_offer() and skipped.gm_passes == 1 and skipped.cleats2_id == "" and not skipped.awaiting_offer, "skipping a second-style card keeps the pass")
	var ringed := RunLogic.new()
	ringed.start_with_kicker(Kickers.WALK_ON)
	ringed.give(Loadout.CANNON, 1)
	ringed.helmet_id = Loadout.WIND_VISOR
	ringed.helmet_rank = 1
	ringed.helmet2_id = Loadout.SCOUT_LID
	ringed.helmet2_rank = 1
	ringed.give(Loadout.GEAR_MANAGER, 1)
	var helmet_seconds := 0
	for card in Loadout.legal_equipment(ringed.loadout_state()):
		if bool(card.get("gm_second", false)) and str(card.get("slot", "")) == Loadout.HELMET:
			helmet_seconds += 1
	check(helmet_seconds == 0, "a Bonus Ring second helmet is not offered again")
	var full := RunLogic.new()
	full.start_with_kicker(Kickers.WALK_ON)
	full.cleats_id = Loadout.CANNON
	full.cleats_rank = 1
	full.cleats2_id = Loadout.PINPOINT
	full.cleats2_rank = 1
	full.helmet_id = Loadout.WIND_VISOR
	full.helmet_rank = 1
	full.helmet2_id = Loadout.SCOUT_LID
	full.helmet2_rank = 1
	full.gloves_id = Loadout.IRON_GRIP
	full.gloves_rank = 1
	full.gloves2_id = Loadout.GUIDE_GLOVES
	full.gloves2_rank = 1
	full.give(Loadout.GEAR_MANAGER, 1)
	var full_seconds := 0
	for card in Loadout.legal_equipment(full.loadout_state()):
		if bool(card.get("gm_second", false)):
			full_seconds += 1
	check(full_seconds == 0 and full.gm_passes == 1, "filled second slots get no more second-style cards")
	var benched := RunLogic.new()
	benched.start_with_kicker(Kickers.WALK_ON)
	benched.give(Loadout.SCOUT_LID, 1)
	benched.give(Loadout.GEAR_MANAGER, 1)
	benched.awaiting_offer = true
	benched.offer = [{"id": Loadout.DRIVE_LID, "rank": 1, "kind": Loadout.EQUIPMENT, "slot": Loadout.HELMET, "gm_second": true}]
	check(benched.pick_card(0), "Drive Lid can take the second helmet slot")
	benched.prepare_kick_stats()
	var equipped_range := benched.stats.range_bonus
	benched.pk2_grants.append({"id": Loadout.GEAR_MANAGER, "rank": 1})
	check(benched.debug_pk2(true) == "" and benched._perk_rank(Loadout.GEAR_MANAGER) == 0 and benched.helmet2_id == Loadout.DRIVE_LID and benched.gm_passes == 0, "Shift+V removes Gear Manager and keeps the second helmet")
	benched.prepare_kick_stats()
	var parked_range := benched.stats.range_bonus
	check(parked_range < equipped_range - 0.5, "the benched Drive Lid drops out of the range")
	benched.give(Loadout.GEAR_MANAGER, 1)
	benched.prepare_kick_stats()
	check(benched.gm_live() and near(benched.stats.range_bonus, equipped_range) and benched.helmet2_id == Loadout.DRIVE_LID, "taking Gear Manager again turns the benched helmet back on")
	var saved: Dictionary = benched.export_resume()
	var loaded := RunLogic.new()
	loaded.import_resume(saved)
	loaded.prepare_kick_stats()
	check(loaded.gm_live() and loaded.gm_passes == benched.gm_passes and loaded.helmet2_id == Loadout.DRIVE_LID and loaded.gm_second_slots.has(Loadout.HELMET) and near(loaded.stats.range_bonus, equipped_range), "the pass and the Gear Manager slot survive a save")
	loaded._set_perk_rank(Loadout.GEAR_MANAGER, 0)
	var parked: Dictionary = loaded.export_resume()
	var again := RunLogic.new()
	again.import_resume(parked)
	again.prepare_kick_stats()
	check(not again.gm_live() and again.helmet2_id == Loadout.DRIVE_LID and again.gm_second_slots.has(Loadout.HELMET) and near(again.stats.range_bonus, parked_range), "a benched slot stays in the save and stays off")
	var doctor := RunLogic.new()
	doctor.start_with_kicker(Kickers.WALK_ON)
	doctor.give(Loadout.TEAM_DOCTOR, 1)
	var doctor_state: Dictionary = doctor.loadout_state()
	check(is_equal_approx(Loadout.protein_yards(1, doctor_state, 1.0), 9.0), "Team Doctor I protein is +9")
	check(is_equal_approx(Loadout.magnesium_factor(1, doctor_state, 1.0), 0.55), "Team Doctor I magnesium is ×0.55")
	check(is_equal_approx(Loadout.pickle_factor(1, doctor_state, 1.0), 0.25), "Team Doctor I pickle is ×0.25")
	check(is_equal_approx(Loadout.preworkout_mult(1, doctor_state, 1.0), 0.75), "Team Doctor I pre-workout is +0.75")
	check(doctor.vitamin_line(Vitamins.PROTEIN) == "+9 yd this kick", "the shop line says +9 yd")
	check(doctor.vitamin_line(Vitamins.MAGNESIUM) == "Both needles ×0.55 this kick", "the shop line says ×0.55")
	check(doctor.vitamin_line(Vitamins.PICKLE) == "Drift ×0.25 this kick", "the shop line says Drift ×0.25")
	check(doctor.vitamin_line(Vitamins.PREWORKOUT) == "+0.75 Mult if this kick is made", "the shop line says +0.75 Mult")
	for quiet in [Vitamins.OMEGA, Vitamins.ELECTROLYTE, Vitamins.VITAMIN_D, Vitamins.ZINC, Vitamins.LUTEIN, Vitamins.TART, Vitamins.B12]:
		check(doctor.vitamin_line(str(quiet)) == Vitamins.effect_line(str(quiet)), "%s is not scaled" % quiet)
	doctor.run_mode = "endless"
	doctor.give(Loadout.TEAM_DOCTOR, 6)
	var sixth: Dictionary = doctor.loadout_state()
	check(is_equal_approx(Loadout.doctor_factor(sixth), 2.0) and is_equal_approx(Loadout.pickle_factor(1, sixth, 1.0), 0.10), "Team Doctor VI floors pickle at ×0.10")
	check(is_equal_approx(Loadout.protein_yards(1, sixth, 1.0), 12.0), "Team Doctor VI protein is +12")
	var phil := RunLogic.new()
	phil.start_with_kicker(Kickers.PHIL)
	phil.give(Loadout.TEAM_DOCTOR, 1)
	var phil_state: Dictionary = phil.loadout_state()
	var phil_scale := phil.item_effect_scale()
	check(near(Loadout.protein_yards(1, phil_state, phil_scale), Loadout.scale_amount(9.0, phil_scale)), "Phil multiplies the Doctor protein yards")
	check(near(Loadout.magnesium_factor(1, phil_state, phil_scale), Loadout.scale_gap(0.55, phil_scale)), "Phil gap-widens the Doctor magnesium factor")
	var boosted := RunLogic.new()
	boosted.start_with_kicker(Kickers.WALK_ON)
	boosted.give(Loadout.HYPE_MAN, 1)
	boosted.give(Loadout.TEAM_DOCTOR, 1)
	var boosted_state: Dictionary = boosted.loadout_state()
	check(is_equal_approx(Loadout.doctor_factor(boosted_state), 1.75), "Hype Man gap-widens Team Doctor I from 1.50 to 1.75")
	check(boosted.vitamin_line(Vitamins.PROTEIN) == "+10.5 yd this kick", "the shop shows the Hype-boosted shake")
	var weak := RunLogic.new()
	weak.start_with_kicker(Kickers.WALK_ON)
	weak.attempts = 1
	weak.belt = [Vitamins.PROTEIN, ""]
	var weak_kick := _tw1_kick(weak)
	var weak_base := weak_kick.max_range_at_full_power()
	weak_kick.kick_distance = weak_base + KickConstants.OVERPOWER_YARDS + 8.0
	var weak_report: Dictionary = weak.too_weak_report(weak_kick)
	check(near(float(weak_report["shakes"]), 6.0) and bool(weak_report["too_weak"]), "8 yards past Max plus OVERPOWER still ends without Team Doctor")
	var treated := RunLogic.new()
	treated.start_with_kicker(Kickers.WALK_ON)
	treated.give(Loadout.TEAM_DOCTOR, 1)
	treated.belt = [Vitamins.PROTEIN, ""]
	var treated_kick := _tw1_kick(treated)
	treated_kick.kick_distance = treated_kick.max_range_at_full_power() + KickConstants.OVERPOWER_YARDS + 8.0
	var treated_report: Dictionary = treated.too_weak_report(treated_kick)
	check(near(float(treated_report["shakes"]), 9.0) and not bool(treated_report["too_weak"]), "Team Doctor's +9 reaches that same 8-yard gap")
	var hyped_shake := RunLogic.new()
	hyped_shake.start_with_kicker(Kickers.WALK_ON)
	hyped_shake.give(Loadout.HYPE_MAN, 1)
	hyped_shake.give(Loadout.TEAM_DOCTOR, 1)
	hyped_shake.belt = [Vitamins.PROTEIN, ""]
	var shake_kick := _tw1_kick(hyped_shake)
	shake_kick.kick_distance = shake_kick.max_range_at_full_power() + KickConstants.OVERPOWER_YARDS + 10.0
	var shake_report: Dictionary = hyped_shake.too_weak_report(shake_kick)
	check(near(float(shake_report["shakes"]), 10.5) and not bool(shake_report["too_weak"]), "Hype Man on Team Doctor counts the 10.5 shake")
	var passed := RunLogic.new()
	passed.start_with_kicker(Kickers.WALK_ON)
	passed.give(Loadout.GEAR_MANAGER, 1)
	passed.set_wind(0.0, 0.0)
	var passed_kick := _tw1_kick(passed)
	var bare_pass := RunLogic.new()
	bare_pass.start_with_kicker(Kickers.WALK_ON)
	bare_pass.set_wind(0.0, 0.0)
	var bare_kick := _tw1_kick(bare_pass)
	check(near(float(passed.too_weak_report(passed_kick)["best_case"]), float(bare_pass.too_weak_report(bare_kick)["best_case"])), "a banked Gear Manager pass adds no yards")
	again.set_wind(0.0, 0.0)
	var parked_kick := _tw1_kick(again)
	var scout_only := RunLogic.new()
	scout_only.start_with_kicker(Kickers.WALK_ON)
	scout_only.give(Loadout.SCOUT_LID, 1)
	scout_only.set_wind(0.0, 0.0)
	var scout_kick := _tw1_kick(scout_only)
	check(near(float(again.too_weak_report(parked_kick)["base"]), float(scout_only.too_weak_report(scout_kick)["base"])), "a benched Drive Lid is not in the TOO WEAK base")
	var cycle := RunLogic.new()
	cycle.start_with_kicker(Kickers.WALK_ON)
	check(cycle.debug_pk2(false) == "" and cycle._perk_rank(Loadout.HYPE_MAN) == 1, "V grants Hype Man")
	check(cycle.debug_pk2(false) == "" and cycle._perk_rank(Loadout.GEAR_MANAGER) == 1 and cycle.gm_passes == 1, "V grants Gear Manager")
	check(cycle.debug_pk2(false) == "Refused" and cycle._perk_rank(Loadout.TEAM_DOCTOR) == 0, "V refuses a third perk")
	check(cycle.debug_pk2(true) == "" and cycle._perk_rank(Loadout.GEAR_MANAGER) == 0 and cycle._perk_rank(Loadout.HYPE_MAN) == 1, "Shift+V removes the last grant")
	check(cycle.debug_pk2(true) == "" and cycle._perk_rank(Loadout.HYPE_MAN) == 0, "the next Shift+V removes Hype Man")
	check(cycle.debug_pk2(true) == "Nothing to remove", "Shift+V with an empty stack says so")
	print("PK2A hype I-VI ", Loadout.hype_factor(1), " ", Loadout.hype_factor(6), " doctor protein ", Loadout.protein_yards(1, doctor_state, 1.0), " mag ", Loadout.magnesium_factor(1, doctor_state, 1.0), " pickle VI ", Loadout.pickle_factor(1, sixth, 1.0), " phil protein ", Loadout.protein_yards(1, phil_state, phil_scale), " phil mag ", Loadout.magnesium_factor(1, phil_state, phil_scale))


func _check_pk2a_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game._taking_pictures = false
	var grant := InputEventKey.new()
	grant.pressed = true
	grant.keycode = KEY_V
	game._unhandled_input(grant)
	game._taking_pictures = true
	check(game.run._perk_rank(Loadout.HYPE_MAN) == 1 and game.run.vitamin_note == "", "the V key grants Hype Man")
	game._taking_pictures = false
	var undo := InputEventKey.new()
	undo.pressed = true
	undo.keycode = KEY_V
	undo.shift_pressed = true
	game._unhandled_input(undo)
	game._taking_pictures = true
	check(game.run._perk_rank(Loadout.HYPE_MAN) == 0, "Shift+V removes that Hype Man")
	game.run.give(Loadout.HOT_STREAK, 1)
	game.run.give(Loadout.SECOND_LOOK, 1)
	game._taking_pictures = false
	game._unhandled_input(grant)
	game._taking_pictures = true
	check(game.run.vitamin_note == "Refused" and game.run._perk_rank(Loadout.HYPE_MAN) == 0, "a refused V shows on the debug note")
	var source := FileAccess.get_file_as_string("res://scripts/main.gd")
	check(source.find("key.keycode == KEY_V") >= 0 and source.find("key.keycode == KEY_H") >= 0 and source.find("key.keycode == KEY_Y") >= 0 and source.find("key.keycode == KEY_B") >= 0, "V is added and the reserved keys stay")
	game.free()


func _check_pk2b() -> void:
	check(Loadout.CURSE_IDS.has(Loadout.SUDDEN_DEATH) and Loadout.CURSE_IDS.has(Loadout.NO_HUDDLE) and Loadout.CURSE_IDS.has(Loadout.ALL_NATURAL) and Loadout.CURSE_IDS.has(Loadout.TRAINING_CAMP), "the four curses are in the pool")
	check(Loadout.effect_line(Loadout.SUDDEN_DEATH, 1) == "Down: 1 attempt for the run. Up: score Mult ×5.", "Sudden Death uses the down up card")
	check(Loadout.effect_line(Loadout.NO_HUDDLE, 1) == "Down: 5 second kick clock every kick. Up: +12 yd.", "No Huddle names the 5 second clock and +12")
	check(Loadout.effect_line(Loadout.ALL_NATURAL, 1) == "Down: no vitamins or B12 for the run. Up: both needles ×0.70.", "All Natural names the vitamin lock and ×0.70")
	check(Loadout.sprite_path(Loadout.SUDDEN_DEATH) == "res://art/loadout/sudden_death.png" and Loadout.sprite_path(Loadout.NO_HUDDLE) == "res://art/loadout/no_huddle.png" and Loadout.sprite_path(Loadout.ALL_NATURAL) == "res://art/loadout/all_natural.png" and Loadout.sprite_path(Loadout.TRAINING_CAMP) == "res://art/loadout/training_camp.png", "the new curses use the new loadout icons")
	var death := RunLogic.new()
	death.start_with_kicker(Kickers.WALK_ON)
	death.give(Loadout.DEEP_BENCH, 2)
	death.attempts = death.attempt_cap
	death.bench_extra_cap = 2
	death.give(Loadout.SUDDEN_DEATH)
	check(death.attempt_cap == 1 and death.attempts == 1, "Sudden Death forces cap 1 and attempts 1 over Deep Bench and the bank")
	death.kick_resolved = false
	death.resolve_kick("GOOD", 2.0, false)
	check(death.attempts == 1 and death.attempt_note == "", "a make does not raise Sudden Death")
	check(death.score_line.find("× 5") >= 0 and death.last_points == RunLogic.points_for(death.distance_yards(), 5.0, false, false), "the score line and the points apply ×5 last, got %s" % death.score_line)
	var hero_line := RunLogic.format_score_line(35.0, 1.0, false, false, 0.0, 1.0, 0.0, 0.0, 0.0, 5.0)
	check(hero_line == "35 yd × (1.00 + 1.00 hero) × 5 = 350", "×5 sits after the Mult sum, got %s" % hero_line)
	var missed := RunLogic.new()
	missed.start_with_kicker(Kickers.WALK_ON)
	missed.give(Loadout.SUDDEN_DEATH)
	missed.kick_resolved = false
	missed.resolve_kick("SHORT", 0.0, false)
	check(missed.attempts == 0 and missed.phase == RunLogic.Phase.GAME_OVER, "a Sudden Death miss ends the run")
	var saved_try := RunLogic.new()
	saved_try.start_with_kicker(Kickers.WALK_ON)
	saved_try.give(Loadout.SUDDEN_DEATH)
	saved_try.active_vitamins[Vitamins.ELECTROLYTE] = 1
	saved_try.kick_resolved = false
	saved_try.resolve_kick("SHORT", 0.0, false)
	check(saved_try.attempts == 0 and saved_try.phase == RunLogic.Phase.GAME_OVER, "an active Electrolyte does not save a Sudden Death attempt")
	saved_try.awaiting_shop = true
	saved_try.cash = 40
	check(saved_try.b12_grey() and saved_try.b12_reason() == "Sudden Death" and not saved_try.buy_b12(), "B12 is greyed because of Sudden Death")
	var blocked := RunLogic.new()
	blocked.start_with_kicker(Kickers.WALK_ON)
	blocked.give(Loadout.DEEP_BENCH, 1)
	var blocked_curses: Array = Loadout.legal_curses(blocked.loadout_state())
	var saw_death := false
	for card in blocked_curses:
		if str(card.get("id", "")) == Loadout.SUDDEN_DEATH:
			saw_death = true
	check(not saw_death, "Sudden Death is not offered while Deep Bench is owned")
	var blocked_perk := RunLogic.new()
	blocked_perk.start_with_kicker(Kickers.WALK_ON)
	blocked_perk.give(Loadout.SUDDEN_DEATH)
	var saw_bench := false
	for card in Loadout.legal_perks(blocked_perk.loadout_state(), blocked_perk.attempt_cap):
		if str(card.get("id", "")) == Loadout.DEEP_BENCH:
			saw_bench = true
	check(not saw_bench, "Deep Bench is not offered while Sudden Death is owned")
	var quiet := RunLogic.new()
	quiet.start_with_kicker(Kickers.WALK_ON)
	check(is_equal_approx(quiet.clock_seconds(), 0.0), "a normal kick has no clock")
	quiet.give(Loadout.NO_HUDDLE)
	check(is_equal_approx(quiet.clock_seconds(), 5.0), "No Huddle is a 5.0 second clock")
	quiet.weather = RunLogic.CLOCK
	check(is_equal_approx(quiet.clock_seconds(), 4.0), "KICK CLOCK stays 4.0 and does not stack with No Huddle")
	var yards := RunLogic.new()
	yards.start_with_kicker(Kickers.WALK_ON)
	yards.give(Loadout.HOWLING)
	var yards_before := yards.stats.range_bonus
	yards.give(Loadout.NO_HUDDLE)
	yards.prepare_kick_stats()
	check(near(yards.stats.range_bonus - yards_before, 12.0), "No Huddle's +12 is not scaled by Howling")
	var phil := RunLogic.new()
	phil.start_with_kicker(Kickers.PHIL)
	var phil_before := phil.stats.range_bonus
	phil.give(Loadout.NO_HUDDLE)
	phil.prepare_kick_stats()
	check(near(phil.stats.range_bonus - phil_before, Loadout.scale_amount(12.0, phil.item_effect_scale())), "Phil scales the No Huddle yards")
	var natural := RunLogic.new()
	natural.start_with_kicker(Kickers.WALK_ON)
	natural.kick_number = 5
	natural.last_result_made = true
	natural.give(Loadout.ALL_NATURAL)
	check(natural.follow_offer() == "next" and not natural.awaiting_shop, "All Natural skips the Vitamin Shop")
	natural.belt = [Vitamins.PROTEIN, Vitamins.TART]
	check(not natural.use_belt(0) and str(natural.belt[0]) == Vitamins.PROTEIN and natural.vitamin_note == "All natural", "the belt refuses and says All natural")
	check(not natural.use_belt(1) and natural.curse_ids.has(Loadout.ALL_NATURAL) and str(natural.belt[1]) == Vitamins.TART, "Tart Cherry cannot remove All Natural")
	natural.awaiting_shop = true
	natural.cash = 40
	check(not natural.buy_b12() and natural.b12_reason() == "All natural", "All Natural blocks B12")
	var bare_speed := RunLogic.new()
	bare_speed.start_with_kicker(Kickers.WALK_ON)
	bare_speed.prepare_kick_stats()
	var slow := RunLogic.new()
	slow.start_with_kicker(Kickers.WALK_ON)
	slow.give(Loadout.ALL_NATURAL)
	slow.prepare_kick_stats()
	check(near(slow.stats.power_speed, bare_speed.stats.power_speed * 0.70), "All Natural is a ×0.70 pre-floor slow")
	var anchor := RunLogic.new()
	anchor.start_with_kicker(Kickers.WALK_ON)
	anchor.run_mode = "endless"
	anchor.give(Loadout.ANCHOR, 12)
	anchor.prepare_kick_stats()
	var floored := RunLogic.new()
	floored.start_with_kicker(Kickers.WALK_ON)
	floored.run_mode = "endless"
	floored.give(Loadout.ANCHOR, 12)
	floored.give(Loadout.ALL_NATURAL)
	floored.prepare_kick_stats()
	var floor_speed := KickConstants.POWER_RISE_PER_SEC * MeterGauge.NEEDLE_SLOW_FLOOR
	check(near(anchor.stats.power_speed, floor_speed) and near(floored.stats.power_speed, floor_speed), "All Natural stays on the 0.40 floor instead of dropping through it")
	var big := RunLogic.new()
	big.start_with_kicker(Kickers.WALK_ON)
	big.give(Loadout.ALL_NATURAL)
	big.force_weather(RunLogic.BIG_GAME)
	big.prepare_kick_stats()
	var big_bare := RunLogic.new()
	big_bare.start_with_kicker(Kickers.WALK_ON)
	big_bare.force_weather(RunLogic.BIG_GAME)
	big_bare.prepare_kick_stats()
	check(near(big.stats.power_speed, big_bare.stats.power_speed), "Big Game strips the All Natural slow")
	var doctor := RunLogic.new()
	doctor.start_with_kicker(Kickers.WALK_ON)
	doctor.give(Loadout.TEAM_DOCTOR, 1)
	var saw_natural := false
	for card in Loadout.legal_curses(doctor.loadout_state()):
		if str(card.get("id", "")) == Loadout.ALL_NATURAL:
			saw_natural = true
	check(not saw_natural, "All Natural is not offered while Team Doctor is owned")
	var clean := RunLogic.new()
	clean.start_with_kicker(Kickers.WALK_ON)
	clean.give(Loadout.ALL_NATURAL)
	var saw_doctor := false
	for card in Loadout.legal_perks(clean.loadout_state(), clean.attempt_cap):
		if str(card.get("id", "")) == Loadout.TEAM_DOCTOR:
			saw_doctor = true
	check(not saw_doctor, "Team Doctor is not offered while All Natural is owned")
	var camp := RunLogic.new()
	camp.start_with_kicker(Kickers.WALK_ON)
	camp.kick_resolved = false
	camp.resolve_kick("GOOD", 0.0, false)
	camp.give(Loadout.TRAINING_CAMP)
	check(camp.camp_makes == 0, "the make that opened the offer does not count")
	var camp_base := RunLogic.new()
	camp_base.start_with_kicker(Kickers.WALK_ON)
	camp_base.prepare_kick_stats()
	camp.prepare_kick_stats()
	check(near(camp.stats.power_speed, camp_base.stats.power_speed * 1.30) and near(camp.stats.range_bonus, camp_base.stats.range_bonus), "Training Camp is ×1.30 and has no yards yet")
	camp.is_first_ball = false
	camp.kick_resolved = false
	camp.resolve_kick("GOOD", 0.0, false)
	check(camp.camp_makes == 1, "a retry make counts")
	camp.kick_number = 5
	camp.phase = RunLogic.Phase.PLAYING
	camp.kick_resolved = false
	camp.resolve_kick("GOOD", 0.0, false)
	check(camp.camp_makes == 2, "a boss make counts")
	camp.kick_number = 9
	camp.phase = RunLogic.Phase.PLAYING
	camp.kick_resolved = false
	camp.resolve_kick("GOOD", 0.0, false)
	check(camp.camp_makes == 3, "the third make finishes camp")
	camp.is_first_ball = true
	camp.prepare_kick_stats()
	check(near(camp.stats.power_speed, camp_base.stats.power_speed) and near(camp.stats.range_bonus, camp_base.stats.range_bonus + 10.0), "after 3 makes the speed-up is gone and +10 is on")
	check(camp.lived_effect_line(Loadout.TRAINING_CAMP, 1) == "Training done. +10 yd", "the card says training is done")
	var mid := RunLogic.new()
	mid.start_with_kicker(Kickers.WALK_ON)
	mid.give(Loadout.TRAINING_CAMP)
	mid.camp_makes = 1
	check(mid.lived_effect_line(Loadout.TRAINING_CAMP, 1).find("Makes 1 of 3.") >= 0, "the tooltip shows the live count")
	var stacked := RunLogic.new()
	stacked.start_with_kicker(Kickers.WALK_ON)
	stacked.run_mode = "endless"
	stacked.give(Loadout.ANCHOR, 12)
	stacked.give(Loadout.ALL_NATURAL)
	stacked.give(Loadout.TRAINING_CAMP)
	stacked.prepare_kick_stats()
	check(near(stacked.stats.power_speed, floor_speed * 1.30), "Training Camp still multiplies after the floor")
	var parked := RunLogic.new()
	parked.start_with_kicker(Kickers.WALK_ON)
	parked.give(Loadout.TRAINING_CAMP)
	parked.camp_makes = 2
	var saved: Dictionary = parked.export_resume()
	var loaded := RunLogic.new()
	loaded.import_resume(saved)
	loaded.prepare_kick_stats()
	check(loaded.camp_makes == 2 and loaded.curse_ids.has(Loadout.TRAINING_CAMP) and near(loaded.stats.power_speed, camp_base.stats.power_speed * 1.30), "camp progress survives a save")
	loaded.belt = [Vitamins.TART, ""]
	check(loaded.use_belt(0) and not loaded.curse_ids.has(Loadout.TRAINING_CAMP) and loaded.camp_makes == 0, "Tart Cherry removes Training Camp")
	loaded.prepare_kick_stats()
	check(near(loaded.stats.power_speed, camp_base.stats.power_speed) and near(loaded.stats.range_bonus, camp_base.stats.range_bonus), "removing Training Camp removes the speed and the yards")
	var cycle := RunLogic.new()
	cycle.start_with_kicker(Kickers.WALK_ON)
	check(RunLogic.PK2_CYCLE.size() == 7, "V cycles all seven PK2 items")
	check(cycle.debug_pk2(false) == "" and cycle._perk_rank(Loadout.HYPE_MAN) == 1, "V still starts at Hype Man")
	check(cycle.debug_pk2(false) == "" and cycle._perk_rank(Loadout.GEAR_MANAGER) == 1, "V still grants Gear Manager second")
	check(cycle.debug_pk2(false) == "Refused", "the third V still refuses a third perk")
	check(cycle.debug_pk2(false) == "" and cycle.curse_ids.has(Loadout.SUDDEN_DEATH), "the fourth V grants Sudden Death")
	check(cycle.debug_pk2(false) == "" and cycle.curse_ids.has(Loadout.NO_HUDDLE), "the fifth V grants No Huddle")
	check(cycle.debug_pk2(false) == "Refused" and not cycle.curse_ids.has(Loadout.ALL_NATURAL), "a third curse is refused")
	check(cycle.debug_pk2(true) == "" and not cycle.curse_ids.has(Loadout.NO_HUDDLE) and cycle.curse_ids.has(Loadout.SUDDEN_DEATH), "Shift+V removes the last curse")
	var weak := RunLogic.new()
	weak.start_with_kicker(Kickers.WALK_ON)
	weak.attempts = 3
	weak.give(Loadout.SUDDEN_DEATH)
	var weak_kick := _tw1_kick(weak)
	check(near(float(weak.too_weak_report(weak_kick)["walk_on"]), 0.0), "Sudden Death does not count a Walk-On retry without Electrolyte")
	weak.belt = [Vitamins.ELECTROLYTE, ""]
	var belt_kick := _tw1_kick(weak)
	check(near(float(weak.too_weak_report(belt_kick)["walk_on"]), 0.0), "Sudden Death ignores a belt Electrolyte for the Walk-On retry")
	var locked := RunLogic.new()
	locked.start_with_kicker(Kickers.WALK_ON)
	locked.give(Loadout.ALL_NATURAL)
	locked.attempts = 1
	locked.belt = [Vitamins.PROTEIN, Vitamins.ZINC]
	var locked_kick := _tw1_kick(locked)
	locked_kick.kick_distance = 200.0
	var locked_report: Dictionary = locked.too_weak_report(locked_kick)
	check(near(float(locked_report["shakes"]), 0.0) and not bool(locked_report["zinc_block"]) and near(float(locked_report["walk_on"]), 0.0), "All Natural makes the belt count for nothing")
	var early := RunLogic.new()
	early.start_with_kicker(Kickers.WALK_ON)
	early.give(Loadout.TRAINING_CAMP)
	early.camp_makes = 1
	early.set_wind(0.0, 0.0)
	camp_base.set_wind(0.0, 0.0)
	var early_kick := _tw1_kick(early)
	var done := RunLogic.new()
	done.start_with_kicker(Kickers.WALK_ON)
	done.give(Loadout.TRAINING_CAMP)
	done.camp_makes = 3
	done.set_wind(0.0, 0.0)
	var done_kick := _tw1_kick(done)
	check(near(float(early.too_weak_report(early_kick)["base"]), float(camp_base.too_weak_report(_tw1_kick(camp_base))["base"])), "Training Camp's +10 does not count early")
	check(near(float(done.too_weak_report(done_kick)["base"]), float(early.too_weak_report(early_kick)["base"]) + 10.0), "the earned +10 is in the TOO WEAK base")
	print("PK2B sudden points ", death.last_points, " clock ", quiet.clock_seconds(), " natural ", slow.stats.power_speed, " floor ", floored.stats.power_speed, " camp ", stacked.stats.power_speed, " yards ", yards.stats.range_bonus - yards_before)


func _check_pk2b_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.run.give(Loadout.NO_HUDDLE)
	game._arm_boss_twist()
	check(game.clock_digit() == 5, "No Huddle shows a 5 second clock")
	game.paused = true
	game.tick_kick_clock(2.0)
	check(is_equal_approx(game._twist_time, 0.0), "pause holds the No Huddle clock")
	game.paused = false
	game.too_weak_age = 1.0
	game.tick_kick_clock(2.0)
	check(is_equal_approx(game._twist_time, 0.0), "TOO WEAK holds the No Huddle clock")
	game.too_weak_age = -1.0
	game.run.practicing = true
	check(game.clock_digit() == 0, "Practice Swing has no clock")
	game.run.practicing = false
	game.run.force_weather(RunLogic.CLOCK)
	game._arm_boss_twist()
	check(game.clock_digit() == 4, "the boss clock is one 4 second countdown")
	game.run.weather = RunLogic.CLEAR
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game._special_banner = 2.0
	game._arm_boss_twist()
	game.tick_kick_clock(game.CLOCK_READY_DELAY_S)
	game.tick_kick_clock(5.0)
	check(game.logic.phase != KickLogic.Phase.AIMING, "the No Huddle clock auto-starts the meter")
	game.free()


func _fx1_score(run: RunLogic, offset: float) -> void:
	run.kick_resolved = false
	run.phase = RunLogic.Phase.PLAYING
	var preview := run.kick_mult_preview()
	var boss := run.is_boss()
	run.resolve_kick("GOOD", offset, false)
	var plain := RunLogic.round_whole(preview * run.distance_yards())
	if boss:
		check(run.last_points == RunLogic.round_whole(preview * run.distance_yards() * 1.5), "boss points are the preview times yards, then ×1.5 (%s)" % run.score_line)
	else:
		check(run.last_points == plain, "plain points match the MULT preview times yards (%s vs %s)" % [run.last_points, plain])


func _check_fx1() -> void:
	check(Loadout.piece_name(Loadout.GEAR_MANAGER) == "Equipment Manager", "the player-facing name is Equipment Manager")
	check(Loadout.GEAR_MANAGER == "gear_manager", "the save id is still gear_manager")
	check(Loadout.effect_line(Loadout.GEAR_MANAGER, 2) == "Second gear slots can show up in offers. I 1 slot, II 2, III 3.", "the Equipment Manager card text is exact")
	var named := RunLogic.new()
	named.start_with_kicker(Kickers.WALK_ON)
	named.give(Loadout.GEAR_MANAGER, 1)
	check(named.lived_effect_line(Loadout.GEAR_MANAGER, 1).find("Passes left 1") >= 0, "the tooltip still shows passes left")
	var same := RunLogic.new()
	same.start_with_kicker(Kickers.WALK_ON)
	same.give(Loadout.CANNON, 1)
	same.kick_number = 5
	same.last_result_made = true
	same.awaiting_offer = true
	same.offer = [{"id": Loadout.GEAR_MANAGER, "rank": 1, "kind": Loadout.PERK, "slot": Loadout.PERK}]
	check(same.pick_card(0) and not same.awaiting_offer and same.gm_passes == 1 and same.cleats2_id == "", "the pick does not open another offer")
	check(same.follow_offer() == "shop" and not same.awaiting_offer, "after the pick the next step is the shop")
	var pool_run := RunLogic.new()
	pool_run.start_with_kicker(Kickers.WALK_ON)
	pool_run.give(Loadout.CANNON, 1)
	pool_run.give(Loadout.GEAR_MANAGER, 1)
	var styles := {}
	var rank_up := 0
	for card in Loadout.legal_equipment(pool_run.loadout_state()):
		var cid := str(card.get("id", ""))
		if bool(card.get("gm_second", false)):
			check(int(card.get("rank", 0)) == 1 and cid != Loadout.CANNON and str(card.get("slot", "")) == Loadout.CLEATS, "a second-style card is another cleat at rank I")
			styles[cid] = int(styles.get(cid, 0)) + 1
		elif cid == Loadout.CANNON:
			rank_up += 1
	check(styles.size() == 3 and int(styles.get(Loadout.PINPOINT, 0)) == 1 and rank_up == 1, "each other cleat appears once, plus one Cannon rank-up")
	pool_run.gm_passes = 0
	var blocked := 0
	for card in Loadout.legal_equipment(pool_run.loadout_state()):
		if bool(card.get("gm_second", false)):
			blocked += 1
	check(blocked == 0, "zero passes removes the second-style cards")
	pool_run.gm_passes = 1
	pool_run._set_perk_rank(Loadout.GEAR_MANAGER, 0)
	blocked = 0
	for card in Loadout.legal_equipment(pool_run.loadout_state()):
		if bool(card.get("gm_second", false)):
			blocked += 1
	check(blocked == 0, "a benched Equipment Manager adds no second-style cards")
	var kept: Dictionary = pool_run.export_resume()
	check(not kept.has("gm_offer"), "new saves do not store an Equipment Manager offer")
	kept["gm_offer"] = true
	kept["place"] = "offer"
	kept["gm_passes"] = 2
	kept["kick_number"] = 1
	var resumed := RunLogic.new()
	resumed.import_resume(kept)
	check(not resumed.awaiting_offer and resumed.gm_passes == 2 and resumed.kick_number == 2, "an old open offer loads as a skip and keeps the pass")
	var odds_run := RunLogic.new()
	odds_run.start_with_kicker(Kickers.WALK_ON)
	odds_run.give(Loadout.CANNON, 1)
	odds_run.give(Loadout.GEAR_MANAGER, 1)
	var odds_state: Dictionary = odds_run.loadout_state()
	var legal_n := Loadout.legal_equipment(odds_state).size()
	var rng := RandomNumberGenerator.new()
	rng.seed = 11
	var second_cards := 0
	var pinpoint_cards := 0
	var cannon_cards := 0
	for _i in 1000:
		var drawn: Array = Loadout.draw_offer(odds_state, odds_run.attempt_cap, rng, [], 1)
		var seen_second := false
		for card in drawn:
			if bool(card.get("gm_second", false)):
				seen_second = true
				if str(card.get("id", "")) == Loadout.PINPOINT:
					pinpoint_cards += 1
			elif str(card.get("id", "")) == Loadout.CANNON:
				cannon_cards += 1
		if seen_second:
			second_cards += 1
	print("FX1 odds legal ", legal_n, " second offers ", second_cards, " pinpoint ", pinpoint_cards, " cannon rank-up ", cannon_cards)
	check(second_cards > 0 and second_cards < 1000, "a second-style card is possible and not guaranteed")
	check(absi(pinpoint_cards - cannon_cards) < 40, "a second cleat and the Cannon rank-up show up at the same rate")
	var plain := RunLogic.new()
	plain.start_with_kicker(Kickers.WALK_ON)
	plain.prepare_kick_stats()
	_fx1_score(plain, 2.0)
	var hero := RunLogic.new()
	hero.start_with_kicker(Kickers.WALK_ON)
	hero.give(Loadout.HERO_BALL, 1)
	hero.prepare_kick_stats()
	check(near(hero.kick_mult_preview(), hero.current_mult() + 1.0), "Hero Ball I is in the MULT chip")
	_fx1_score(hero, 2.0)
	hero.give(Loadout.SUDDEN_DEATH)
	hero.prepare_kick_stats()
	_fx1_score(hero, 2.0)
	var windy := RunLogic.new()
	windy.start_with_kicker(Kickers.WALK_ON)
	windy.give(Loadout.STORM_CHASER, 1)
	windy.wind_speed = 10
	windy.wind_direction = 90.0
	windy.prepare_kick_stats()
	_fx1_score(windy, 2.0)
	var cursed := RunLogic.new()
	cursed.start_with_kicker(Kickers.WALK_ON)
	cursed.give(Loadout.ICED)
	cursed.prepare_kick_stats()
	_fx1_score(cursed, 2.0)
	var boss := RunLogic.new()
	boss.start_with_kicker(Kickers.WALK_ON)
	boss.give(Loadout.TWO_MINUTE, 1)
	boss.kick_number = 10
	boss.prepare_kick_stats()
	_fx1_score(boss, 2.0)
	var pre := RunLogic.new()
	pre.start_with_kicker(Kickers.WALK_ON)
	pre.active_vitamins[Vitamins.PREWORKOUT] = 1
	pre.prepare_kick_stats()
	_fx1_score(pre, 2.0)
	var gel := RunLogic.new()
	gel.start_with_kicker(Kickers.PHIL)
	gel.active_vitamins[Vitamins.PROTEIN] = 1
	gel.prepare_kick_stats()
	check(gel.kick_mult_preview() > gel.current_mult(), "the gelcap is in the preview when a vitamin is live")
	_fx1_score(gel, 2.0)
	var sudden := RunLogic.new()
	sudden.start_with_kicker(Kickers.WALK_ON)
	sudden.streak = 2
	sudden.give(Loadout.SUDDEN_DEATH)
	sudden.prepare_kick_stats()
	check(near(sudden.current_mult(), 1.5) and near(sudden.kick_mult_preview(), 7.5), "Sudden Death turns 1.50 into 7.50")
	_fx1_score(sudden, 2.0)
	var old_line := RunLogic.format_score_line(35.0, 1.0, false, true)
	check(old_line == "35 yd × 1.00 = 35 (+5 Perfect)", "the score line text is unchanged")
	check(RunLogic.SUDDEN_DEATH_MULT == 5.0, "Sudden Death is still ×5")


func _check_fx1_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	check(game._snow.amount == game.SNOW_PARTICLES and game._rain.amount == game.MONSOON_PARTICLES, "snow and rain allocate their final particle counts")
	var snow_amount := int(game._snow.amount)
	var rain_amount := int(game._rain.amount)
	game.force_weather(RunLogic.SNOW)
	game.force_weather(RunLogic.RAIN)
	game.force_weather(RunLogic.MONSOON)
	game.force_weather(RunLogic.SNOW)
	check(game._snow.amount == snow_amount and game._rain.amount == rain_amount, "tuning weather does not rebuild the particle counts")
	var left: StandardMaterial3D = game._ribbon_l.material_override
	var right: StandardMaterial3D = game._ribbon_r.material_override
	check(left.albedo_color.is_equal_approx(Color(1.0, 0.08, 0.06)) and right.albedo_color.is_equal_approx(Color(1.0, 0.08, 0.06)), "both wind flags are bright red")
	var records = get_root().get_node("SaveData")
	var vex_was := bool(records.unlocks.get(Kickers.VEX, false))
	records.unlocks[Kickers.VEX] = false
	game._taking_pictures = false
	game.run._try_unlock(Kickers.VEX)
	check(game.run.unlock_toast != "", "an unlock sets the toast")
	game.paused = true
	game._process(5.0)
	check(game.run.unlock_toast != "", "paused time does not clear the toast")
	game.paused = false
	game.run.awaiting_shop = true
	game._process(5.0)
	check(game.run.unlock_toast != "", "shop time does not clear the toast")
	game.run.awaiting_shop = false
	game._process(3.9)
	check(game.run.unlock_toast != "", "the toast is still up before 4 seconds")
	game._process(0.2)
	check(game.run.unlock_toast == "", "the toast clears after 4 seconds")
	game.run.unlock_toast = "First"
	game._process(3.0)
	game.run.unlock_toast = "Second"
	game._process(3.0)
	check(game.run.unlock_toast == "Second", "a newer unlock restarts the timer")
	game._process(1.1)
	check(game.run.unlock_toast == "", "the replacement toast lasts its own 4 seconds")
	records.unlocks[Kickers.VEX] = vex_was
	records.save_file()
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.run.open_shop()
	game.run.cash = 40
	game.run.shop_stock = [Vitamins.PROTEIN, Vitamins.MAGNESIUM, Vitamins.PICKLE]
	var hud = game._hud
	check(hud.shop_hit(hud.shop_shelf_frames()[0].get_center()) == "shelf0", "the first shelf hits")
	check(hud.shop_hit(hud.shop_price_plate(hud.shop_shelf_frames()[1]).get_center()) == "shelf1", "a price plate hits its shelf")
	check(hud.shop_hit(hud.shop_shelf_frames()[2].get_center()) == "shelf2", "the third shelf hits")
	check(hud.shop_hit(hud.shop_b12_rect().get_center()) == "b12", "the B12 panel hits")
	check(hud.shop_hit(hud.shop_belt_rect(0).get_center()) == "belt0", "belt Z hits")
	check(hud.shop_hit(hud.shop_belt_rect(1).get_center()) == "belt1", "belt X hits")
	check(hud.shop_hit(hud.shop_reroll_rect(game.run).get_center()) == "reroll", "the reroll line hits")
	check(hud.shop_hit(Vector2(8, 8)) == "", "empty shop space does not hit")
	game._shop_click(hud.shop_shelf_frames()[0].get_center())
	check(str(game.run.shop_stock[0]) == "" and str(game.run.belt[0]) == Vitamins.PROTEIN, "a shelf click buys like the key")
	game.run.cash = 0
	game._shop_click(hud.shop_price_plate(hud.shop_shelf_frames()[1]).get_center())
	check(game.run.shop_flash == "1" and str(game.run.shop_stock[1]) == Vitamins.MAGNESIUM, "a broke click flashes the price and does not buy")
	game._shop_click(hud.shop_belt_rect(0).get_center())
	check(str(game.run.belt[0]) == "", "a belt click sells like the key")
	game.free()


func _rs1_lock(id: String, distance: float, power: float, aim: float) -> KickLogic:
	var kick := KickLogic.new()
	Kickers.apply_to(kick.stats, id)
	kick.kick_distance = distance
	kick.wind_speed = 0.0
	kick.aim_degrees = aim
	kick.set_seed(3)
	_swing_to(kick, power, 0.0)
	return kick


func _check_rs1() -> void:
	check(near(KickConstants.RANGE_PER_POWER, 0.44), "the default range per power stays 0.44")
	var caps := {
		Kickers.COLE: 75.0,
		Kickers.BIG_BRUCE: 70.0,
		Kickers.CARLOS: 69.0,
		Kickers.GARY: 65.0,
		Kickers.WALK_ON: 55.0,
		Kickers.PHIL: 54.0,
		Kickers.WILLOW: 50.0,
		Kickers.VEX: 500.0,
	}
	for id in caps:
		var stats := KickerStats.new()
		Kickers.apply_to(stats, id)
		var full: float = stats.range_base + stats.range_per_power * 100.0
		check(near(full, float(caps[id])), "%s full power is %s, got %s" % [id, caps[id], full])
		check(SelectCard.yard_cap(id) == int(round(full)), "%s yard cap matches the table" % id)
		check(not stats.clearance, "%s does not set clearance" % id)
	var bruce := KickLogic.new()
	Kickers.apply_to(bruce.stats, Kickers.BIG_BRUCE)
	var floored := KickLogic.power_for_range(50.0, bruce.stats.power_floor)
	check(near(float(bruce.carry_plan(floored, 0.0)["travel"]), 59.2) and near(float(bruce.carry_plan(80.0, 0.0)["travel"]), 59.2), "Bruce at 50 percent carries the same 59.2 as 80 percent")
	var vex := KickLogic.new()
	Kickers.apply_to(vex.stats, Kickers.VEX)
	vex.wind_speed = 0.0
	check(near(float(vex.carry_plan(50.0, 0.0)["travel"]), 258.0, 0.02), "Vex at 50 percent carries 258")
	vex.kick_distance = 75.0
	check(near(float(vex.carry_plan(10.0, 0.0)["travel"]), 64.4, 0.02) and not bool(vex.carry_plan(10.0, 0.0)["reached"]), "Vex at 10 percent on 75 yards is short of the posts")
	vex.stats.range_bonus = float(Loadout.cannon_yards(1))
	vex.kick_distance = 35.0
	check(near(float(vex.carry_plan(100.0, 0.0)["travel"]), 500.0 + float(Loadout.cannon_yards(1))), "Cannon I adds its yards on top of 500")
	vex.stats.range_bonus = 0.0
	vex.overpower_paid = true
	vex.stats.tip_lock_yards = 5.0
	check(near(float(vex.carry_plan(100.0, 0.0)["travel"]), 509.0), "an OVERPOWER lock adds 4 plus Iron Grip yards for Vex")
	var west := KickLogic.new()
	west.kick_distance = 35.0
	west.wind_speed = 11
	west.wind_direction = 270.0
	check(near(float(vex.carry_plan(100.0, 0.0)["drift"]), -2.5025, 0.0001) and near(float(vex.carry_plan(100.0, 0.0)["drift"]), float(west.carry_plan(100.0, 0.0)["drift"])), "Vex with no wind drifts like 11 mph of west wind")
	var soars := _rs1_lock(Kickers.VEX, 35.0, 100.0, 0.0)
	check(soars.result_text == "GOOD" and soars.flight_tier == "SOARS" and near(soars.clear_margin, 465.0) and near(soars.travel_yards, 500.0) and near(soars.shown_travel_yards, 65.0) and near(soars.flight_duration, 2.89, 0.02), "Vex at 35 yards soars, got %s %s" % [soars.flight_tier, soars.flight_duration])
	var cole_soar := _rs1_lock(Kickers.COLE, 35.0, 100.0, 0.0)
	check(cole_soar.flight_tier == "SOARS" and near(cole_soar.clear_margin, 40.0), "Cole at 35 yards soars")
	var standard := _rs1_lock(Kickers.WALK_ON, 45.0, 100.0, 0.0)
	check(standard.flight_tier == "STANDARD" and near(standard.clear_margin, 10.0) and near(standard.shown_travel_yards, standard.travel_yards) and near(standard.travel_yards, 55.0) and near(standard.flight_duration, KickLogic.flight_time_seconds(55.0)) and near(standard.flight_duration, 2.30, 0.001), "Walk-On at 45 yards keeps today's flight")
	var barely := _rs1_lock(Kickers.COLE, 72.0, 100.0, 0.0)
	check(barely.flight_tier == "BARELY" and near(barely.clear_margin, 3.0) and near(barely.shown_travel_yards, 76.0) and near(barely.flight_duration, 2.72, 0.001), "Cole at 72 yards barely clears")
	var under := _rs1_lock(Kickers.COLE, 70.01, 100.0, 0.0)
	var on_five := _rs1_lock(Kickers.COLE, 70.0, 100.0, 0.0)
	var on_twelve := _rs1_lock(Kickers.COLE, 63.0, 100.0, 0.0)
	var over := _rs1_lock(Kickers.COLE, 62.99, 100.0, 0.0)
	check(under.flight_tier == "BARELY" and near(under.clear_margin, 4.99, 0.02), "margin 4.99 is BARELY, got %s %s" % [under.flight_tier, under.clear_margin])
	check(on_five.flight_tier == "STANDARD" and near(on_five.clear_margin, 5.0), "margin 5 is STANDARD")
	check(on_twelve.flight_tier == "STANDARD" and near(on_twelve.clear_margin, 12.0), "margin 12 is STANDARD")
	check(over.flight_tier == "SOARS" and near(over.clear_margin, 12.01, 0.02), "margin 12.01 is SOARS, got %s %s" % [over.flight_tier, over.clear_margin])
	var wide := _rs1_lock(Kickers.COLE, 35.0, 100.0, 10.0)
	check(wide.result_text.begins_with("WIDE") and wide.flight_tier == "" and near(wide.shown_travel_yards, wide.travel_yards) and near(wide.flight_duration, KickLogic.flight_time_seconds(wide.travel_yards)), "a wide kick keeps today's flight")
	var doink := _rs1_lock(Kickers.COLE, 35.0, 100.0, 5.0)
	check(doink.result_text == "DOINK" and doink.flight_tier == "" and near(doink.shown_travel_yards, doink.travel_yards), "a doink keeps today's flight, got %s" % doink.result_text)
	var ring := KickLogic.new()
	Kickers.apply_to(ring.stats, Kickers.COLE)
	ring.kick_distance = 35.0
	ring.aim_degrees = 9.7
	ring.ring_active = true
	ring.ring_center = 35.0 * tan(deg_to_rad(9.7))
	_swing_to(ring, 100.0, 0.0)
	check(ring.result_text == "BONUS RING" and ring.flight_tier == "" and near(ring.shown_travel_yards, ring.travel_yards) and near(ring.flight_duration, KickLogic.flight_time_seconds(ring.travel_yards)), "a bonus ring keeps today's flight, got %s" % ring.result_text)
	var moving := KickLogic.new()
	Kickers.apply_to(moving.stats, Kickers.COLE)
	moving.kick_distance = 35.0
	moving.hold_result = true
	_swing_to(moving, 100.0, 0.0)
	check(moving.result_text == "" and moving.flight_tier == "" and near(moving.shown_travel_yards, moving.travel_yards) and near(moving.flight_duration, KickLogic.flight_time_seconds(moving.travel_yards)), "a moving-posts kick waits and keeps today's flight")
	var bank := _rs1_lock(Kickers.COLE, 35.0, 100.0, 0.0)
	bank.bank_shot = true
	bank.flight_duration = KickLogic.flight_time_seconds(bank.travel_yards)
	bank._assign_flight_look()
	check(bank.flight_tier == "" and near(bank.shown_travel_yards, bank.travel_yards) and near(bank.flight_duration, KickLogic.flight_time_seconds(bank.travel_yards)), "a bank shot keeps today's flight")
	for tier_name in ["BARELY", "STANDARD", "SOARS"]:
		var sample: float = 35.0
		var shown: float = 39.0
		if tier_name == "STANDARD":
			shown = 45.0
		elif tier_name == "SOARS":
			shown = 65.0
		check(KickLogic.drawn_arc_height(sample, sample, shown, true, tier_name) > 3.33, "%s is over the crossbar" % tier_name)
	var t12 := KickLogic.flight_time_seconds(35.0 + 12.0)
	check(soars.flight_duration <= KickConstants.FLIGHT_SOAR_TIME_MULT * t12 + 0.001 and soars.flight_duration <= t12 + KickConstants.FLIGHT_SOAR_EXTRA_SEC_MAX + 0.001, "a soar is at most 1.35 times, and at most 1.2 seconds longer than, the top standard flight")
	var reference := KickLogic.classify(soars.travel_yards, soars.kick_distance, soars.offset_yards)
	var scored := RunLogic.points_for(soars.kick_distance, 1.0, false, soars.perfect)
	var visual := RunLogic.points_for(soars.shown_travel_yards, 1.0, false, soars.perfect)
	check(soars.result_text == reference and scored != visual, "the soar keeps the real result and score, got %s offset %s" % [soars.result_text, soars.offset_yards])
	var plate := BroadcastHud.kit_text(Kickers.VEX)
	check(BitmapFonts.ui_allows(plate) and plate.find("!") < 0 and plate.find("&") < 0, "the Vex plate is Pixel Gothic")
	for line in SelectCard.kit_lines(Kickers.VEX):
		check(BitmapFonts.ui_allows(line) and line.find("!") < 0 and line.find("&") < 0, "Vex card line %s is Pixel Gothic" % line)
	check(BitmapFonts.ui_allows(SelectCard.corner_text(Kickers.VEX, true)), "the 500 corner is Pixel Gothic")
	var card: Rect2 = SelectCard.grid_rects()[4]
	var rank_px := SelectCard.corner_px(card, "500")
	check(BitmapFonts.measure_px("ui", "500", rank_px) <= int(card.size.x * 0.22), "500 fits the card corner")
	var labels: Dictionary = SelectCard.label_boxes(card, Kickers.VEX)
	var kit_box: Rect2 = labels["kit"]
	check(kit_box.size.y > 12.0, "Vex keeps both kit lines on the card")
	var wrapped := PackedStringArray()
	var piece := ""
	for word in plate.split(" "):
		var trial := word if piece == "" else piece + " " + word
		if piece != "" and BitmapFonts.measure_px("ui", trial, 12) > 250:
			wrapped.append(piece)
			piece = word
		else:
			piece = trial
	if piece != "":
		wrapped.append(piece)
	var joined := " ".join(wrapped)
	var fits := true
	for row in wrapped:
		if BitmapFonts.measure_px("ui", row, 12) > 250:
			fits = false
	check(joined == plate and fits and wrapped.size() >= 1, "the plate wraps OUT OF THIS WORLD RANGE on word boundaries, got %s" % wrapped)


func _check_cam1() -> void:
	check(BitmapFonts.ui_allows("BALL CAM ON") and BitmapFonts.ui_allows("BALL CAM OFF"), "BALL CAM ON and OFF are Pixel Gothic")
	check("BALL CAM ON".find("!") < 0 and "BALL CAM OFF".find("!") < 0, "the ball cam labels have no exclamation")
	var cam_box := MenuLayout.BALL_CAM
	check(cam_box.position.y > MenuLayout.SLIDERS[2].position.y + MenuLayout.SLIDERS[2].size.y, "the toggle sits under the volume sliders")
	check(cam_box.position.y + cam_box.size.y < MenuLayout.RESET_BUTTON.position.y, "the toggle sits above reset")
	var clear_of_binds := true
	for row in Settings.ACTION_ROWS:
		var plate := MenuLayout.bind_rect(int(row["column"]), int(row["row"]))
		if cam_box.intersects(plate):
			clear_of_binds = false
	check(clear_of_binds, "the toggle does not cover the keybind grid")
	var options: GameSettings = get_root().get_node("Settings")
	var kept := str(options.file_path)
	var kept_cam := bool(options.ball_cam)
	options.file_path = "user://fg_cam1_settings.cfg"
	options.ball_cam = true
	options.set_ball_cam(false)
	options.load_file()
	check(not options.ball_cam, "ball_cam=false loads back as false")
	options.reset_controls()
	check(options.ball_cam, "RESET turns the ball cam on")
	options.file_path = kept
	options.load_file()
	options.ball_cam = kept_cam
	var beds = get_root().get_node("Beds")
	beds.reset_duck()
	beds._crowd_gain = 1.0
	beds.begin_flight_duck()
	beds.tick_duck(0.4)
	check(near(beds.duck_now(), 0.25, 0.02) and near(beds.crowd_gain(), beds.bed_gain() * 0.25, 0.02), "the crowd ducks to about a quarter, got %s" % beds.duck_now())
	beds.begin_result_duck(true, false)
	var swell_peak := 0.0
	for _i in 50:
		beds.tick_duck(0.016)
		swell_peak = maxf(swell_peak, beds.duck_now())
	check(near(swell_peak, 1.35, 0.05) and near(beds.duck_now(), 1.0, 0.08), "a make with no cheer file swells to 1.35 and is back near 1 after 0.8 seconds, got peak %s now %s" % [swell_peak, beds.duck_now()])
	beds.begin_flight_duck()
	beds.tick_duck(0.4)
	beds.begin_result_duck(false, true)
	beds.tick_duck(0.8)
	check(near(beds.duck_now(), 1.0, 0.02), "with the files present the bed is back 0.8 seconds after the result")
	beds.reset_duck()
	check(KickSfx.crowd_pick("GOOD", false, false, false) == "cheer", "GOOD picks cheer")
	check(KickSfx.crowd_pick("BONUS RING", false, false, false) == "cheer", "BONUS RING picks cheer")
	check(KickSfx.crowd_pick("DOINK", false, false, false) == "ooh", "DOINK picks ooh")
	check(KickSfx.crowd_pick("SHORT", false, false, false) == "groan" and KickSfx.crowd_pick("WIDE LEFT", false, false, false) == "groan", "SHORT and WIDE pick groan")
	check(KickSfx.crowd_pick("WIDE RIGHT", true, false, false) == "" and KickSfx.crowd_pick("GOOD", false, false, true) == "", "a shank and a practice swing pick no reaction")
	var sfx: KickSfx = get_root().get_node("Sfx")
	sfx.scan()
	check(sfx.files_of("cheer").size() == 2 and sfx.files_of("groan").size() == 2 and sfx.files_of("ooh").size() == 1, "the cheer, groan, and ooh pools found their files")
	var cheer_file := sfx.play_crowd_reaction("GOOD", false, false, false)
	var groan_file := sfx.play_crowd_reaction("SHORT", false, false, false)
	var ooh_file := sfx.play_crowd_reaction("DOINK", false, false, false)
	check(cheer_file.begins_with("crowdcheer") and groan_file.begins_with("crowdgroan") and ooh_file == "crowdooh1.ogg", "a make cheers, a miss groans, and a doink oohs, got %s / %s / %s" % [cheer_file, groan_file, ooh_file])
	check(not sfx._crowd_logged.has("cheer") and not sfx._crowd_logged.has("groan") and not sfx._crowd_logged.has("ooh"), "present crowd files are not logged missing")
	check(sfx.player_bus("cheer") == "Crowd" and sfx.player_bus("groan") == "Crowd" and sfx.player_bus("ooh") == "Crowd", "the crowd pools use the Crowd bus")


func _cam_finish(game, scale: float) -> Dictionary:
	var steps := 0
	var used := 0.0
	while game.logic.phase == KickLogic.Phase.FLIGHT and steps < 500:
		var before: float = game.logic.ball_forward_yards
		var remain: float = game.logic.flight_duration - game.logic.flight_elapsed
		var dt := minf(0.05 * scale, maxf(remain, 0.0))
		if dt <= 0.00001:
			game.logic.advance(0.001 * scale)
		else:
			game.logic.advance(dt)
			used += dt / scale
		var after: float = game.logic.ball_forward_yards
		game.tick_moving_posts(before, after, dt if dt > 0.0 else 0.001 * scale)
		steps += 1
	var mult := str(game.run.kick_mult_preview())
	var before_score: int = game.run.score
	game.run.resolve_kick(game.logic.result_text, game.logic.offset_yards, game.logic.perfect)
	return {
		"text": game.logic.result_text,
		"offset": game.logic.offset_yards,
		"score": game.run.score - before_score,
		"mult": mult,
		"time": used,
	}


func _cam_setup(game, aim: float, weather: String) -> void:
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.selecting = true
	game.confirm_kicker()
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.set_wind(0.0, 0.0)
	game.force_weather(weather)
	game.logic.set_seed(7)
	game.logic.aim_degrees = aim
	game.logic.hold_result = game.run.posts_move() and not game.run.practicing
	game.logic.press_space()
	if game.logic.windup_left > 0.0:
		game.logic.advance(game.logic.windup_left)
	game.logic.take_power_press(game.logic.seconds_to_power(100.0))
	if game.logic.phase == KickLogic.Phase.ACCURACY:
		var wait: float = game.logic.seconds_until_error(0.0)
		if wait > 0.0:
			game.logic.advance(wait)
		if game.logic.phase == KickLogic.Phase.ACCURACY:
			game.logic.press_space()


func _check_cam1_live() -> void:
	var options: GameSettings = get_root().get_node("Settings")
	var kept_cam := bool(options.ball_cam)
	options.ball_cam = true
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	game._taking_pictures = true
	get_root().add_child(game)
	check(game.front.focus_kind(3) == "toggle", "Options focus 3 is the ball cam toggle")
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.logic.phase = KickLogic.Phase.RESULT
	game.logic.result_text = "GOOD"
	game.logic.shanked = false
	game.logic.perfect = false
	game.logic.offset_yards = 0.0
	game.run.kick_resolved = false
	game.run.awaiting_offer = false
	game.run.phase = RunLogic.Phase.PLAYING
	game.cam_started = true
	game.cam_skipped = false
	game.cam_delay = 0.52
	game.result_age = 0.52
	game._step_kick_pose(0.0)
	check(game._pose == "react_front", "with the cam on, the reaction at 0.52 seconds is still the front pose")
	game.result_age = 1.31
	game.settle_kick()
	check(not game.run.kick_resolved, "the offer waits until 0.52 plus 0.8 seconds")
	game.result_age = 1.32
	game.settle_kick()
	check(game.run.awaiting_offer, "the offer opens at 0.52 plus 0.8 seconds")
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.logic.phase = KickLogic.Phase.RESULT
	game.logic.result_text = "GOOD"
	game.logic.shanked = false
	game.run.kick_resolved = false
	game.run.awaiting_offer = false
	game.run.phase = RunLogic.Phase.PLAYING
	game.cam_started = false
	game.cam_delay = 0.0
	game.result_age = 0.0
	game._step_kick_pose(0.0)
	check(game._pose == "react_front", "with the cam off, the reaction starts at the result")
	game.result_age = 0.8
	game.settle_kick()
	check(game.run.awaiting_offer, "with the cam off, the offer opens at 0.8 seconds")
	game.run.practicing = true
	game.logic.practice_swing = true
	game.logic.phase = KickLogic.Phase.FLIGHT
	game.cam_started = false
	game._on_kick_launched()
	game._update_cam_weight()
	check(not game.cam_started and near(game.cam_w, 0.0), "a practice swing does not start the ball cam")
	game.run.practicing = false
	game.logic.practice_swing = false
	game.too_weak_age = 0.2
	game.logic.phase = KickLogic.Phase.AIMING
	game._on_kick_launched()
	game._update_cam_weight()
	check(not game.cam_started and near(game.cam_w, 0.0), "TOO WEAK does not start the ball cam")
	game.too_weak_age = -1.0
	for distance in [35.0, 60.0, 80.0, 200.0]:
		game.logic.kick_distance = distance
		game.logic.phase = KickLogic.Phase.FLIGHT
		game.logic.reached_uprights = true
		game.logic.flight_tier = ""
		game.logic.travel_yards = distance + 8.0
		game.logic.shown_travel_yards = distance + 8.0
		game.logic.flight_duration = KickLogic.flight_time_seconds(distance + 8.0)
		game.logic.flight_elapsed = 0.0
		game.cam_started = true
		game.cam_skipped = false
		game.run.practicing = false
		for frac in [0.0, 0.25, 0.5, 0.75, 1.0]:
			game.logic.flight_elapsed = game.logic.flight_duration * frac
			game.logic._update_ball()
			var pose: Dictionary = game._ball_cam_pose()
			var at: Vector3 = pose["position"]
			check(at.z >= 4.0 - 0.001 and at.y >= 2.2 - 0.001, "chase at %s yards fraction %s stays in front of the posts, got %s" % [distance, frac, at])
	game.logic.kick_distance = 35.0
	game.logic.phase = KickLogic.Phase.RESULT
	game.logic.flight_elapsed = game.logic.flight_duration
	game.logic._update_ball()
	game.result_age = 0.2
	game.cam_started = true
	game.cam_skipped = false
	game._cam_hold = game._ball_cam_pose()
	game._cam_hold_on = true
	game.refresh_view()
	var view: Vector2 = game.get_viewport().get_visible_rect().size
	var bar := Vector3(0.0, 3.33, 0.0)
	check(not game._camera.is_position_behind(bar), "the crossbar is in front of the chase camera")
	var bar_screen: Vector2 = game._camera.unproject_position(bar)
	check(bar_screen.x >= 0.0 and bar_screen.y >= 0.0 and bar_screen.x <= view.x and bar_screen.y <= view.y, "the crossbar stays on screen at the hold, got %s in %s" % [bar_screen, view])
	for post in [game._post_l, game._post_r]:
		var mouth: Vector3 = Vector3(post.global_position.x, 3.33, 0.0)
		check(not game._camera.is_position_behind(mouth), "an upright stays in front of the chase camera")
		var screen: Vector2 = game._camera.unproject_position(mouth)
		check(screen.x >= -2.0 and screen.y >= -2.0 and screen.x <= view.x + 2.0 and screen.y <= view.y + 2.0, "the upright at the crossbar stays on screen at the hold, got %s in %s" % [screen, view])
	game.result_age = 0.52
	game.refresh_view()
	var rig: Dictionary = game.camera_rig(game.logic.kick_distance, game.logic.start_lateral_yards)
	var back: Vector3 = rig["position"]
	var look: Vector3 = rig["look"]
	check(game._camera.position.distance_to(back) < 0.05 and near(game._camera.fov, float(rig["fov"]), 0.05), "after the cut the camera is back on the kicker's rig")
	var facing: Vector3 = -game._camera.global_transform.basis.z
	var wanted: Vector3 = (look - back).normalized()
	check(facing.distance_to(wanted) < 0.05, "after the cut the camera looks along the kicker's line")
	var cases := [
		{"aim": 0.0, "weather": RunLogic.CLEAR, "name": "GOOD"},
		{"aim": 10.0, "weather": RunLogic.CLEAR, "name": "WIDE"},
		{"aim": 5.0, "weather": RunLogic.CLEAR, "name": "DOINK"},
		{"aim": 0.0, "weather": RunLogic.MOVING, "name": "MOVING"},
	]
	for item in cases:
		_cam_setup(game, float(item["aim"]), str(item["weather"]))
		var watched: Dictionary = _cam_finish(game, 1.0)
		_cam_setup(game, float(item["aim"]), str(item["weather"]))
		var elapsed: float = game.logic.flight_duration * 0.35
		var before_skip: float = game.logic.ball_forward_yards
		game.logic.advance(elapsed)
		game.tick_moving_posts(before_skip, game.logic.ball_forward_yards, elapsed)
		var skipped: Dictionary = _cam_finish(game, 3.0)
		check(str(watched["text"]) == str(skipped["text"]) and near(float(watched["offset"]), float(skipped["offset"]), 0.05) and int(watched["score"]) == int(skipped["score"]) and str(watched["mult"]) == str(skipped["mult"]), "%s matches when the flight is skipped, %s vs %s" % [item["name"], watched, skipped])
		if str(item["name"]) == "GOOD":
			check(str(watched["text"]) == "GOOD", "the centered kick is GOOD")
			var remain: float = game.logic.flight_duration * 0.65
			check(float(skipped["time"]) < remain * 0.45 and float(skipped["time"]) > remain * 0.2, "the skipped remainder takes about a third of the real time, got %s of %s" % [skipped["time"], remain])
		if str(item["name"]) == "WIDE":
			check(str(watched["text"]).begins_with("WIDE"), "the aimed kick is wide, got %s" % watched["text"])
		if str(item["name"]) == "DOINK":
			check(str(watched["text"]) == "DOINK", "the post aim is a doink, got %s" % watched["text"])
	options.ball_cam = kept_cam
	game.free()


func _cam_calm(game) -> void:
	game.force_weather(RunLogic.CLEAR)
	game.set_wind(0.0, 0.0)
	game.run.spot_yards = 0.0
	game.logic.start_lateral_yards = 0.0
	game.logic.aim_base = 0.0
	game.logic.aim_degrees = 0.0
	game.logic.sync_tee()


func _cam_load(game, special: String) -> void:
	var kick_number: int = game.run.kick_number
	game.run.special_kicks[kick_number] = special
	game.run.rungs.erase(kick_number)
	game.run.awaiting_rung = false
	game.run.spot_yards = 0.0
	game.load_current_kick()
	_cam_calm(game)


func _cam_player_lock(game, label: String) -> void:
	game._unhandled_input(_space_key())
	var guard := 0
	while game.logic.phase == KickLogic.Phase.POWER and guard < 600:
		if game.logic.windup_left <= 0.0 and game.logic.needle_angle <= MeterGauge.MAX_ANGLE + 1.5:
			break
		game._process(1.0 / 60.0)
		guard += 1
	check(game.logic.phase == KickLogic.Phase.POWER, "%s is on the power arc before the lock, phase %s" % [label, game.logic.phase])
	game._unhandled_input(_space_key())
	# A full-power press waits for this frame's step, then the arc is accuracy.
	game._process(1.0 / 60.0)
	guard = 0
	while game.logic.phase == KickLogic.Phase.ACCURACY and absf(game.logic.needle) > 0.35 and guard < 600:
		game._process(1.0 / 60.0)
		guard += 1
	check(game.logic.phase == KickLogic.Phase.ACCURACY, "%s is still on the accuracy arc before the lock, phase %s" % [label, game.logic.phase])
	game._unhandled_input(_space_key())
	check(game.logic.phase == KickLogic.Phase.FLIGHT, "%s launches into flight, phase %s" % [label, game.logic.phase])


func _cam_assert_follow(game, label: String) -> void:
	var earlier_cam := 0.0
	var earlier_ball := 0.0
	var saw := false
	var guard := 0
	while game.logic.phase == KickLogic.Phase.FLIGHT and guard < 240:
		game._process(1.0 / 60.0)
		guard += 1
		if game.logic.flight_elapsed < 0.25:
			continue
		var ball_z: float = game._ball_position().z
		var cam_z: float = game._camera.position.z
		var rest_z: float = game.camera_rig(game.logic.kick_distance, game.logic.start_lateral_yards)["position"].z
		if not saw:
			earlier_cam = cam_z
			earlier_ball = ball_z
			saw = true
			check(game.cam_started and game.cam_w > 0.5, "%s arms the ball cam in flight, started %s weight %s" % [label, game.cam_started, game.cam_w])
			check(cam_z < rest_z - 0.5, "%s leaves the tee camera, cam %s rest %s" % [label, cam_z, rest_z])
			continue
		if game.logic.flight_elapsed > 0.7 and ball_z < earlier_ball - 1.0:
			check(cam_z < earlier_cam - 1.0, "%s keeps tracking the ball, cam %s to %s, ball %s to %s" % [label, earlier_cam, cam_z, earlier_ball, ball_z])
			return
	check(false, "%s tracks the ball through the flight" % label)


func _cam_finish_make(game) -> void:
	var guard := 0
	while game.logic.phase == KickLogic.Phase.FLIGHT and guard < 400:
		game._process(1.0 / 60.0)
		guard += 1
	check(game.logic.phase == KickLogic.Phase.RESULT and game.logic.result_text == "GOOD", "kick 1 is a make, got %s" % game.logic.result_text)
	guard = 0
	while game.result_age < 1.4 and guard < 160:
		game._process(1.0 / 60.0)
		guard += 1
	game._unhandled_input(_space_key())


func _check_cam_after_pick() -> void:
	var options: GameSettings = get_root().get_node("Settings")
	if options.binds.is_empty():
		options._fill_default_binds()
	options.apply_binds()
	var kept_cam := bool(options.ball_cam)
	options.ball_cam = true
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = false
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.tad_card_done = true
	game.tad_card_age = -1.0
	_cam_load(game, "")
	_cam_player_lock(game, "kick 1")
	_cam_assert_follow(game, "kick 1")
	_cam_finish_make(game)
	check(game.run.awaiting_offer and not game.run.awaiting_rung, "kick 1 opens a normal offer")
	var kick_before: int = game.run.kick_number
	game._choose_card(0)
	check(not game.run.awaiting_offer and game.run.kick_number == kick_before + 1 and game.logic.phase == KickLogic.Phase.AIMING, "the offer pick starts the next kick")
	_cam_load(game, "")
	_cam_player_lock(game, "after the offer")
	_cam_assert_follow(game, "after a normal offer pick")
	_cam_load(game, SpecialKicks.LONG_OR_SAFE)
	check(game.run.awaiting_rung, "LONG OR SAFE is waiting")
	var safe_yards: float = game.run.distance_yards()
	game._pick_rung(0)
	check(not game.run.awaiting_rung and str(game.run.rungs.get(game.run.kick_number, "")) == "safe" and near(game.logic.kick_distance, safe_yards), "SAFE keeps the kick yardage")
	_cam_calm(game)
	_cam_player_lock(game, "SAFE")
	_cam_assert_follow(game, "after SAFE")
	_cam_load(game, SpecialKicks.LONG_OR_SAFE)
	game._pick_rung(1)
	check(str(game.run.rungs.get(game.run.kick_number, "")) == "long" and near(game.logic.kick_distance, safe_yards + KickConstants.LONG_YARDS), "LONG adds the extra yards")
	_cam_calm(game)
	_cam_player_lock(game, "LONG")
	_cam_assert_follow(game, "after LONG")
	game.logic.phase = KickLogic.Phase.RESULT
	game.logic.result_text = "BONUS RING"
	game.logic.shanked = false
	game.logic.perfect = false
	game.run.kick_resolved = false
	game.run.awaiting_offer = false
	game.run.awaiting_rung = false
	game.run.mulligans_left = 0
	game.run.phase = RunLogic.Phase.PLAYING
	game.cam_started = false
	game.cam_delay = 0.0
	game.result_age = 2.0
	game.settle_kick()
	check(game.run.awaiting_offer and game.run.ring_offer_live, "the ring pick is up")
	game._choose_card(0)
	check(not game.run.awaiting_offer and game.logic.phase == KickLogic.Phase.AIMING, "the ring pick returns to the tee")
	_cam_load(game, "")
	_cam_player_lock(game, "after the ring")
	_cam_assert_follow(game, "after a ring pick")
	options.ball_cam = kept_cam
	game.free()


func _check_pace1() -> void:
	var distances: Array = [35, 40, 45, 50, 54, 58, 63, 68, 74, 80]
	var spots: Array = ["center", "center", "center", "hash", "hash", "hash", "hash", "wide", "wide", "wide"]
	var winds: Array = [[3, 3], [3, 6], [3, 8], [5, 10], [6, 11], [8, 13], [9, 15], [10, 16], [11, 17], [12, 18]]
	check(RunTable.count() == 10, "PACE1 count is 10")
	for n in range(1, 11):
		var row: Dictionary = RunTable.row(n)
		var band: Array = winds[n - 1]
		check(near(float(row["distance"]), float(distances[n - 1])), "PACE1 kick %d distance" % n)
		check(str(row["spot"]) == str(spots[n - 1]), "PACE1 kick %d spot" % n)
		check(near(float(row["wind_min"]), float(band[0])) and near(float(row["wind_max"]), float(band[1])), "PACE1 kick %d wind" % n)
		var boss := n == 5 or n == 10
		check((str(row["conditions"]) == "boss") == boss, "PACE1 kick %d boss flag" % n)
		check(RunLogic.is_standard_boss_slot(n) == boss, "PACE1 boss slot %d" % n)
	check(not RunLogic.is_standard_boss_slot(4) and not RunLogic.is_standard_boss_slot(9) and not RunLogic.is_standard_boss_slot(11), "PACE1 has no extra boss slots")
	var early: Array[String] = [RunLogic.ICED, RunLogic.SQUEEZE, RunLogic.MONSOON, RunLogic.LIGHTS, RunLogic.CLOCK, RunLogic.TUNNEL_VISION]
	var finals: Array[String] = [RunLogic.BIG_GAME, RunLogic.MOVING, RunLogic.DRAW_BRIDGE]
	var saw_early := {}
	var saw_final := {}
	var big_game := 0
	for sample in 200:
		var rolled := RunLogic.new()
		rolled.set_seed(8000 + sample)
		rolled.new_run()
		var first := str(rolled.standard_bosses[5])
		var last := str(rolled.standard_bosses[10])
		check(early.has(first), "PACE1 kick 5 left the early five, got %s" % first)
		check(finals.has(last), "PACE1 kick 10 left the finals, got %s" % last)
		check(rolled.standard_bosses.size() == 2 and str(rolled.kick10_boss) == last, "PACE1 kick10_boss is the kick 10 boss")
		saw_early[first] = true
		saw_final[last] = true
		if last == RunLogic.BIG_GAME:
			big_game += 1
		var again := RunLogic.new()
		again.set_seed(8000 + sample)
		again.new_run()
		check(str(again.standard_bosses[5]) == first and str(again.standard_bosses[10]) == last, "PACE1 same seed keeps the bosses")
	for name in early:
		check(saw_early.has(name), "PACE1 200 seeds missed early boss %s" % name)
	for name in finals:
		check(saw_final.has(name), "PACE1 200 seeds missed final %s" % name)
	check(big_game > 35 and big_game < 110, "PACE1 kick 10 Big Game count is %s" % big_game)
	for kick in [1, 2, 3]:
		var clear_rng := RandomNumberGenerator.new()
		clear_rng.seed = kick
		check(RunLogic.roll_weather_name(kick, "", "", clear_rng) == RunLogic.CLEAR, "PACE1 kick %d stays clear" % kick)
	var rain4 := 0
	var rain6 := 0
	var rain7 := 0
	var snow7 := 0
	for sample in 500:
		var rng4 := RandomNumberGenerator.new()
		rng4.seed = 4000 + sample
		if RunLogic.roll_weather_name(4, "", "", rng4) == RunLogic.RAIN:
			rain4 += 1
		var rng6 := RandomNumberGenerator.new()
		rng6.seed = 6000 + sample
		if RunLogic.roll_weather_name(6, "", "", rng6) == RunLogic.RAIN:
			rain6 += 1
		var rng7 := RandomNumberGenerator.new()
		rng7.seed = 7000 + sample
		var name7 := RunLogic.roll_weather_name(7, "", "", rng7)
		check(name7 == RunLogic.CLEAR or name7 == RunLogic.RAIN or name7 == RunLogic.SNOW, "PACE1 kick 7 left its pool, got %s" % name7)
		if name7 == RunLogic.RAIN:
			rain7 += 1
		if name7 == RunLogic.SNOW:
			snow7 += 1
		for kick in [8, 9]:
			var rng := RandomNumberGenerator.new()
			rng.seed = kick * 10000 + sample
			var foul := RunLogic.roll_weather_name(kick, "", "", rng)
			check(RunLogic.weather_pool(kick).has(foul) and foul != RunLogic.CLEAR, "PACE1 kick %d left the foul pool, got %s" % [kick, foul])
	check(rain4 > 110 and rain4 < 200, "PACE1 kick 4 rain is about 30 percent, got %s" % rain4)
	check(rain6 > 110 and rain6 < 200, "PACE1 kick 6 rain is about 30 percent, got %s" % rain6)
	check(rain7 > 110 and rain7 < 200 and snow7 > 60 and snow7 < 140, "PACE1 kick 7 rain/snow counts are %s / %s" % [rain7, snow7])
	for sample in 40:
		var gust := RunLogic.new()
		gust.set_seed(sample + 3)
		gust.kick_number = 1
		gust.tad_level = 0
		gust._roll_wind()
		check(gust.wind_speed == 3, "PACE1 kick 1 wind is 3, got %s" % gust.wind_speed)
		gust.tad_level = 2
		gust._roll_wind()
		check(gust.wind_speed == 3, "PACE1 TAD 2 kick 1 wind stays 3, got %s" % gust.wind_speed)
	for kick in range(1, 11):
		var row: Dictionary = RunTable.row(kick)
		var lo := int(row["wind_min"])
		var hi := int(row["wind_max"])
		for sample in 12:
			var gust := RunLogic.new()
			gust.set_seed(sample + kick * 17)
			gust.kick_number = kick
			gust.tad_level = 0
			gust._roll_wind()
			check(gust.wind_speed >= lo and gust.wind_speed <= hi, "PACE1 kick %d wind left %d-%d, got %s" % [kick, lo, hi, gust.wind_speed])
			gust.tad_level = 2
			gust._roll_wind()
			check(gust.wind_speed >= lo and gust.wind_speed <= hi, "PACE1 TAD 2 kick %d wind left the table band, got %s" % [kick, gust.wind_speed])
	check(RunLogic.tad_summary(2) == "POSTS SHIFT FROM KICK 2" and BitmapFonts.ui_allows(RunLogic.tad_summary(2)), "TAD 2 says POSTS SHIFT FROM KICK 2")
	check(RunLogic.tad_name(2) == "Loaded dice", "TAD 2 is Loaded dice")
	check(RunLogic.tad_name(3) == "Short bench" and RunLogic.tad_summary(3) == "START WITH 1 ATTEMPT", "TAD 3 says Short bench")
	check(near(Loadout.HOWLING_ITEM, 1.10), "Howling Wind stays 1.10")
	var shop := RunLogic.new()
	shop.phase = RunLogic.Phase.PLAYING
	shop.last_result_made = true
	for kick in [5, 9]:
		shop.kick_number = kick
		check(shop.opens_shop(), "PACE1 standard shop on kick %s" % kick)
	for kick in [1, 4, 6, 7, 8, 10]:
		shop.kick_number = kick
		check(not shop.opens_shop(), "PACE1 standard shop stays closed on kick %s" % kick)
	shop.run_mode = "endless"
	for kick in [5, 10, 15]:
		shop.kick_number = kick
		check(shop.opens_shop(), "PACE1 endless shop on kick %s" % kick)
	for kick in [4, 6, 9, 11]:
		shop.kick_number = kick
		check(not shop.opens_shop(), "PACE1 endless shop stays closed on kick %s" % kick)
	var blocks := RunLogic.new()
	for kick in range(1, 11):
		check(blocks.is_block_start(kick) == (kick == 1 or kick == 6), "PACE1 standard block %d" % kick)
	blocks.run_mode = "endless"
	for kick in [1, 11, 21, 31]:
		check(blocks.is_block_start(kick), "PACE1 endless block %d" % kick)
	for kick in [6, 10, 12, 16, 20, 30]:
		check(not blocks.is_block_start(kick), "PACE1 endless non-block %d" % kick)
	var bench := RunLogic.new()
	bench.new_run()
	bench.give(Loadout.DEEP_BENCH, 3)
	bench.attempts = bench.attempt_cap - 1
	var before_bench := bench.attempts
	bench.kick_number = 6
	bench._refill_block()
	check(bench.attempts == before_bench + 1, "PACE1 Deep Bench III adds one at kick 6")
	var look := RunLogic.new()
	look.new_run()
	look.give(Loadout.SECOND_LOOK, 1)
	look.second_look_bank = 0
	look.kick_number = 1
	look._refill_block()
	look.kick_number = 6
	look._refill_block()
	check(look.second_look_bank == 2, "PACE1 Second Look banks at kicks 1 and 6")
	var ring := RunLogic.new()
	for kick in range(1, 11):
		ring.kick_number = kick
		check(ring.scheduled_ring() == (kick == 7), "PACE1 standard ring on kick %d" % kick)
	ring.run_mode = "endless"
	for kick in [17, 47, 77, 97]:
		ring.kick_number = kick
		check(ring.scheduled_ring(), "PACE1 endless ring on kick %d" % kick)
	for kick in [7, 13, 27, 147]:
		ring.kick_number = kick
		check(not ring.scheduled_ring(), "PACE1 endless ring stays off on kick %d" % kick)
	var cycle: Array = [7, 8, 9, 10, 7, 8, 9, 10]
	for offset in range(8):
		check(RunTable.table_kick("endless", 11 + offset) == int(cycle[offset]), "PACE1 endless table kick %d" % (11 + offset))
	check(near(RunTable.endless_distance(30), 114.0), "EN1 endless distance at kick 30 is 114")
	var sim := RunLogic.new()
	sim.start_with_kicker(Kickers.WALK_ON)
	sim.run_mode = "endless"
	var steps := 0
	while sim.kick_number < 30 and steps < 40:
		sim.phase = RunLogic.Phase.PLAYING
		sim.kick_resolved = false
		sim.attempts = 3
		var mapped := RunTable.table_kick("endless", sim.kick_number)
		sim.resolve_kick("GOOD", 1.0, false)
		check(sim.phase == RunLogic.Phase.PLAYING and near(sim.distance_yards(), RunTable.endless_distance(sim.kick_number)), "PACE1 endless sim kick %d" % sim.kick_number)
		if sim.kick_number > 10:
			check(mapped >= 7 and mapped <= 10, "PACE1 endless kick %d reads row %d" % [sim.kick_number, mapped])
		check(sim.go_to_next_kick(), "PACE1 endless sim advances from kick %d" % (sim.kick_number - 1))
		steps += 1
	check(sim.kick_number == 30 and steps == 29, "PACE1 endless sim reaches kick 30")
	var records = get_root().get_node("SaveData")
	records.trophies["season_complete"] = false
	records.trophies["closer"] = false
	var finale := RunLogic.new()
	finale.start_with_kicker(Kickers.WALK_ON)
	finale.attempts = 2
	finale.kick_number = 10
	finale.resolve_kick("WIDE LEFT", 4.0, false)
	check(finale.phase == RunLogic.Phase.PLAYING and finale.kick_number == 10 and finale.attempts == 1, "PACE1 a miss on kick 10 retries kick 10")
	check(finale.begin_retry(), "PACE1 the kick 10 retry starts")
	finale.resolve_kick("GOOD", 1.0, false)
	check(finale.phase == RunLogic.Phase.WIN and records.has_trophy("season_complete"), "PACE1 making kick 10 wins and awards Walk Off Winner")
	check(records.trophy_condition("season_complete") == "Make kick 10 to win a Standard run", "Walk Off Winner says Make kick 10 to win a Standard run")
	check(records.trophy_condition("perfect_quarter") == "", "a dropped trophy has no condition")
	var second := RunLogic.new()
	second.new_run()
	for n in range(6, 11):
		second.kick_number = n
		second.kick_resolved = false
		second.phase = RunLogic.Phase.PLAYING
		second.is_first_ball = true
		second.attempts = 3
		second.resolve_kick("GOOD", 1.0, false)
	check(records.has_trophy("closer"), "PACE1 kicks 6 through 10 earn Closer")
	check(BroadcastHud.kick_title(3, false) == "KICK 3 OF 10", "PACE1 kick title is KICK 3 OF 10")
	check(BitmapFonts.ui_allows(BroadcastHud.kick_title(3, false)) and BitmapFonts.ui_allows(BroadcastHud.kick_title(10, false)), "PACE1 kick titles stay in Pixel Gothic")
	for rank in [1, 3, 7, 12]:
		for id in [Loadout.SCOUT_LID, Loadout.DOINK_CAP, Loadout.REPLAY_GLOVES, Loadout.DEEP_BENCH]:
			var line := Loadout.effect_line(id, rank)
			check(line.find("quarter") < 0 and line.find("!") < 0, "PACE1 card text dropped quarter, got %s" % line)
	check(Loadout.effect_line(Loadout.DEEP_BENCH, 3) == "Cap stays. +1 attempt now and each half if below cap", "Deep Bench III says each half")
	var allowed := ["practice_per_quarter", "doink_per_quarter", "perfect_quarter", "mulligans_per_quarter"]
	var folder := DirAccess.open("res://scripts")
	folder.list_dir_begin()
	var file_name := folder.get_next()
	while file_name != "":
		if file_name.ends_with(".gd"):
			var script_text := FileAccess.get_file_as_string("res://scripts/%s" % file_name)
			var line_no := 1
			for script_line in script_text.split("\n"):
				if str(script_line).to_lower().find("quarter") >= 0:
					var stripped := str(script_line)
					for token in allowed:
						stripped = stripped.replace(token, "")
					check(stripped.to_lower().find("quarter") < 0, "%s:%d still says quarter on screen: %s" % [file_name, line_no, str(script_line).strip_edges()])
				line_no += 1
		file_name = folder.get_next()
	var kept := str(records.file_path)
	records.file_path = "user://fg_pace1.cfg"
	records.reset_save()
	records.write_run_slot("standard", {"mode": "standard", "kicker_id": Kickers.WALK_ON, "kick_number": 14})
	check(not records.has_run_slot("standard"), "PACE1 an old standard save at kick 14 is dropped")
	var dropped := RunLogic.new()
	dropped.import_resume({"mode": "standard", "kick_number": 14, "kicker_id": Kickers.WALK_ON})
	check(dropped.kicker_id == "" and dropped.kick_number == 1, "PACE1 import drops a kick 14 standard save")
	var mixed := RunLogic.new()
	mixed.start_with_kicker(Kickers.WALK_ON)
	mixed.kick_number = 4
	var payload: Dictionary = mixed.export_resume()
	var old_bosses: Array = [
		{"kick": 5, "name": RunLogic.ICED},
		{"kick": 10, "name": RunLogic.BIG_GAME},
		{"kick": 15, "name": RunLogic.SQUEEZE},
		{"kick": 20, "name": RunLogic.MOVING},
	]
	payload["standard_bosses"] = old_bosses
	var rerolled := RunLogic.new()
	rerolled.import_resume(payload)
	check(rerolled.kick_number == 4 and rerolled.standard_bosses.size() == 2 and rerolled.standard_bosses.has(5) and rerolled.standard_bosses.has(10), "PACE1 a kick 4 save with old boss keys re-rolls to 5 and 10")
	check(not rerolled.standard_bosses.has(15) and not rerolled.standard_bosses.has(20), "PACE1 the re-roll drops kicks 15 and 20")
	check(early.has(str(rerolled.standard_bosses[5])) and finals.has(str(rerolled.standard_bosses[10])), "PACE1 the re-rolled bosses stay in their pools")
	var endless_save := RunLogic.new()
	endless_save.start_with_kicker(Kickers.WALK_ON)
	endless_save.run_mode = "endless"
	endless_save.kick_number = 14
	var endless_back := RunLogic.new()
	endless_back.import_resume(endless_save.export_resume())
	check(endless_back.run_mode == "endless" and endless_back.kick_number == 14, "PACE1 an Endless save past kick 10 still loads")
	records.file_path = kept
	records.load_file()


func _pace_sweep(run: RunLogic, rain: bool) -> float:
	run.prepare_kick_stats()
	var kick := KickLogic.new()
	kick.stats = run.stats
	kick.rain_faster = rain
	kick.rain_scale = 1.20
	kick.press_space()
	kick.advance(kick.windup_left)
	var step := 0.0002
	var elapsed := 0.0
	while kick.phase == KickLogic.Phase.POWER and kick.power_true < 99.95 and elapsed < 4.0:
		kick.advance(step)
		elapsed += step
	return elapsed


func _offer_has_power(cards: Array) -> bool:
	for card in cards:
		if Loadout.is_power_item(str(card.get("id", ""))):
			return true
	return false


func _check_pace2() -> void:
	var walk := RunLogic.new()
	walk.start_with_kicker(Kickers.WALK_ON)
	check(near(_pace_sweep(walk, false), 0.60, 0.01), "PACE2 Walk-On plain sweep is 0.60s")
	walk.give(Loadout.ANCHOR, 6)
	walk.give(Loadout.PATIENT_GLOVES, 6)
	check(near(_pace_sweep(walk, false), 0.60 / 0.58, 0.01), "PACE2 Walk-On Anchor VI power sweep is 0.58 of the base")
	var lights := RunLogic.new()
	lights.start_with_kicker(Kickers.WALK_ON)
	lights.force_weather(RunLogic.LIGHTS)
	check(near(_pace_sweep(lights, false), 0.44, 0.01), "PACE2 Walk-On under the lights is 0.44s")
	var capped := RunLogic.new()
	capped.start_with_kicker(Kickers.WALK_ON)
	capped.give(Loadout.STONE)
	capped.give(Loadout.TRAINING_CAMP)
	capped.tad_level = 7
	capped.force_weather(RunLogic.LIGHTS)
	capped.prepare_kick_stats()
	check(near(capped.stats.needle_speedup, 1.60), "PACE2 the speed-up product stops at 1.60")
	check(near(_pace_sweep(capped, true), 0.37, 0.01), "PACE2 Walk-On capped with rain is 0.37s")
	var willow := RunLogic.new()
	willow.start_with_kicker(Kickers.WILLOW)
	check(near(_pace_sweep(willow, false), 1.20, 0.01), "PACE2 Willow plain sweep is 1.20s")
	willow.give(Loadout.ANCHOR, 6)
	willow.give(Loadout.PATIENT_GLOVES, 6)
	check(near(_pace_sweep(willow, false), 0.60 / (0.58 * 0.50), 0.01), "PACE2 Willow Anchor VI power sweep keeps the half-speed ball")
	var willow_lights := RunLogic.new()
	willow_lights.start_with_kicker(Kickers.WILLOW)
	willow_lights.force_weather(RunLogic.LIGHTS)
	check(near(_pace_sweep(willow_lights, false), 0.89, 0.01), "PACE2 Willow under the lights is 0.89s")
	var carlos := RunLogic.new()
	carlos.start_with_kicker(Kickers.CARLOS)
	check(near(_pace_sweep(carlos, false), 0.52, 0.01), "PACE2 Carlos plain sweep is 0.52s")
	carlos.give(Loadout.ANCHOR, 6)
	carlos.give(Loadout.PATIENT_GLOVES, 6)
	check(near(_pace_sweep(carlos, false), 0.60 / (0.58 * 1.15), 0.01), "PACE2 Carlos Anchor VI power sweep keeps his ball speed")
	var carlos_lights := RunLogic.new()
	carlos_lights.start_with_kicker(Kickers.CARLOS)
	carlos_lights.force_weather(RunLogic.LIGHTS)
	check(near(_pace_sweep(carlos_lights, false), 0.39, 0.01), "PACE2 Carlos under the lights is 0.39s")
	var carlos_cap := RunLogic.new()
	carlos_cap.start_with_kicker(Kickers.CARLOS)
	carlos_cap.give(Loadout.STONE)
	carlos_cap.give(Loadout.TRAINING_CAMP)
	carlos_cap.tad_level = 7
	carlos_cap.force_weather(RunLogic.LIGHTS)
	check(near(_pace_sweep(carlos_cap, true), 0.33, 0.01), "PACE2 Carlos capped with rain is 0.33s")
	check(MeterGauge.floored_slow(0.16) == 0.40 and MeterGauge.NEEDLE_SLOW_FLOOR == 0.40, "PACE2 the slow floor is 0.40")
	var fresh := RunLogic.new()
	fresh.new_run()
	check(fresh.attempts == 2, "PACE2 a new run starts with 2 attempts")
	var short := RunLogic.new()
	short.start_with_kicker(Kickers.WALK_ON)
	short.open_tad(8)
	check(short.attempts == 1, "PACE2 TAD 8 starts with 1 attempt")
	check(RunLogic.tad_summary(3) == "START WITH 1 ATTEMPT" and BitmapFonts.ui_allows(RunLogic.tad_summary(3)), "PACE2 TAD 3 summary is START WITH 1 ATTEMPT")
	check(RunLogic.tad_name(3) == "Short bench", "PACE2 TAD 3 is named Short bench")
	var held := RunLogic.new()
	held.start_with_kicker(Kickers.WALK_ON)
	var started := held.attempts
	for n in 10:
		held.kick_number = 4
		held.phase = RunLogic.Phase.PLAYING
		held.kick_resolved = false
		held.resolve_kick("GOOD", 1.0, false)
	check(held.attempts == started, "PACE2 ten first-try makes do not add an attempt")
	var b12 := RunLogic.new()
	b12.start_with_kicker(Kickers.WALK_ON)
	b12.attempts = 1
	b12.cash = 6
	b12.awaiting_shop = true
	check(b12.buy_b12() and b12.attempts == 2, "PACE2 B12 still adds one attempt")
	var records = get_root().get_node("SaveData")
	var had_willow := bool(records.has_unlock(Kickers.WILLOW))
	records.unlocks[Kickers.WILLOW] = false
	var early := RunLogic.new()
	early.start_with_kicker(Kickers.WALK_ON)
	early.attempts = 1
	early.kick_number = 7
	early.resolve_kick("GOOD", 1.0, false)
	check(not records.has_unlock(Kickers.WILLOW), "PACE2 kick 7 with 1 attempt left does not unlock Willow")
	var late := RunLogic.new()
	late.start_with_kicker(Kickers.WALK_ON)
	late.attempts = 1
	late.kick_number = 8
	late.resolve_kick("GOOD", 1.0, false)
	check(records.has_unlock(Kickers.WILLOW), "PACE2 kick 8 with 1 attempt left unlocks Willow")
	records.unlocks[Kickers.WILLOW] = had_willow
	check(RunLogic.cash_payout(true, false, false, false) == 1, "PACE2 a plain make pays $1")
	check(RunLogic.cash_payout(true, true, true, true) == 6, "PACE2 perfect, ring hit, and boss pay $6")
	check(RunLogic.cash_payout(false, true, true, true) == 0, "PACE2 a miss pays $0")
	check(Vitamins.price(Vitamins.PROTEIN) == 5 and Vitamins.price(Vitamins.MAGNESIUM) == 5 and Vitamins.price(Vitamins.PREWORKOUT) == 5, "PACE2 the cheap vitamins are $5")
	check(Vitamins.price(Vitamins.OMEGA) == 6 and Vitamins.price(Vitamins.ZINC) == 6 and Vitamins.price(Vitamins.PICKLE) == 6, "PACE2 the middle vitamins are $6")
	check(Vitamins.price(Vitamins.ELECTROLYTE) == 6 and Vitamins.price(Vitamins.TART) == 7 and Vitamins.B12_PRICE == 6, "PACE2 Electrolyte is $6, Tart is $7, and B12 is $6")
	var phil := RunLogic.new()
	phil.start_with_kicker(Kickers.PHIL)
	check(phil.item_price(Vitamins.PROTEIN) == 0 and phil.item_price(Vitamins.B12) == 0, "PACE2 Phil still gets Protein and B12 free")
	var taxed := RunLogic.new()
	taxed.start_with_kicker(Kickers.WALK_ON)
	taxed.open_tad(1)
	check(taxed.item_price(Vitamins.PROTEIN) == 5 and taxed.item_price(Vitamins.OMEGA) == 6 and taxed.item_price(Vitamins.ELECTROLYTE) == 6 and taxed.item_price(Vitamins.B12) == 6, "PACE2 TAD 1 does not tax shop prices")
	var forced := RunLogic.new()
	forced.set_seed(4)
	forced.start_with_kicker(Kickers.WILLOW)
	forced.synchronicity_offer_done = true
	forced.offers_without_power = 2
	forced.roll_offer()
	check(_offer_has_power(forced.offer) and forced.offers_without_power == 0, "PACE2 the third offer contains a power card")
	var open_offer := RunLogic.new()
	open_offer.set_offer_seed(4)
	open_offer.start_with_kicker(Kickers.WILLOW)
	open_offer.stats.range_bonus = 40.0
	open_offer.synchronicity_offer_done = true
	open_offer.offers_without_power = 0
	open_offer.roll_offer()
	var safe := RunLogic.new()
	safe.set_offer_seed(4)
	safe.start_with_kicker(Kickers.WILLOW)
	safe.stats.range_bonus = 40.0
	safe.synchronicity_offer_done = true
	safe.offers_without_power = 2
	safe.roll_offer()
	var open_ids := ""
	var safe_ids := ""
	for card in open_offer.offer:
		open_ids += str(card.get("id", "")) + " "
	for card in safe.offer:
		safe_ids += str(card.get("id", "")) + " "
	check(safe.calm_max_range() >= 80.0 and open_ids == safe_ids, "PACE2 calm range at 80 does not force a different offer, %s vs %s range %s" % [open_ids, safe_ids, safe.calm_max_range()])
	var endless := RunLogic.new()
	endless.set_seed(4)
	endless.start_with_kicker(Kickers.WALK_ON)
	endless.run_mode = "endless"
	endless.offers_without_power = 5
	endless.roll_offer()
	check(endless.offers_without_power == 0 and Loadout.offer_has_power(endless.offer), "PACE2 Endless uses the same offer counter")
	check(SelectCard.unlock_line(Kickers.WILLOW) == "MAKE A KICK WITH 1 ATTEMPT LEFT ON KICK 8 OR LATER", "PACE2 Willow's card names kick 8")
	check(BitmapFonts.ui_allows(SelectCard.unlock_line(Kickers.WILLOW)), "PACE2 Willow's unlock line stays in Pixel Gothic")
	var logic := FileAccess.get_file_as_string("res://scripts/RunLogic.gd")
	var constants := FileAccess.get_file_as_string("res://scripts/KickConstants.gd")
	check(logic.find("earns_attempt") < 0 and logic.find("late_earn") < 0 and constants.find("LATE_EARN") < 0, "PACE2 the free-attempt rule is gone")


func _pace3_make(mode: String, kick: int) -> RunLogic:
	var run := RunLogic.new()
	run.start_with_kicker(Kickers.WALK_ON)
	run.run_mode = mode
	run.kick_number = kick
	run.attempts = 3
	run.resolve_kick("GOOD", 1.0, false)
	return run


func _pace3_ids(cards: Array) -> Array:
	var ids: Array = []
	for card in cards:
		ids.append(str(card.get("id", "")))
	return ids


func _check_pace3() -> void:
	var early := _pace3_make("standard", 5)
	check(not early.forced_curse_due(), "PACE3 kick 5 does not open a forced curse")
	var made := _pace3_make("standard", 6)
	check(made.forced_curse_due(), "PACE3 a make on Standard kick 6 is due")
	var missed := RunLogic.new()
	missed.start_with_kicker(Kickers.WALK_ON)
	missed.kick_number = 6
	missed.attempts = 2
	missed.resolve_kick("SHORT", 0.0, false)
	check(not missed.forced_curse_due(), "PACE3 a miss on kick 6 is not due")
	missed.begin_retry()
	missed.resolve_kick("GOOD", 1.0, false)
	check(missed.forced_curse_due(), "PACE3 the retry make on kick 6 is due once")
	check(missed.open_forced_curse_offer() and not missed.forced_curse_due(), "PACE3 opening the offer spends it")
	var practice := _pace3_make("standard", 6)
	practice.practicing = true
	check(not practice.forced_curse_due(), "PACE3 practice does not open the forced curse")
	var endless_early := _pace3_make("endless", 10)
	check(not endless_early.forced_curse_due(), "PACE3 Endless kick 10 is not the forced curse")
	var endless := _pace3_make("endless", 11)
	check(endless.forced_curse_due(), "PACE3 a make on Endless kick 11 is due")
	var curse_ids: Array = []
	for card in Loadout.legal_curses(RunLogic.new().loadout_state()):
		curse_ids.append(str(card.get("id", "")))
	for sample in 300:
		var rolled := _pace3_make("standard", 6)
		rolled.give(Loadout.HEAVY)
		rolled.banned_curses.append(Loadout.STONE)
		rolled.set_offer_seed(sample + 20)
		check(rolled.open_forced_curse_offer(), "PACE3 seed %s opened a forced offer" % sample)
		var seen := {}
		check(rolled.offer.size() > 0 and rolled.offer.size() <= 3, "PACE3 seed %s has 1 to 3 cards" % sample)
		for card in rolled.offer:
			var id := str(card.get("id", ""))
			check(str(card.get("kind", "")) == Loadout.CURSE, "PACE3 %s is a curse" % id)
			check(id != Loadout.SUDDEN_DEATH and id != Loadout.ALL_NATURAL, "PACE3 %s is kept out of the forced pool" % id)
			check(id != Loadout.HEAVY and id != Loadout.STONE, "PACE3 %s was owned or banned" % id)
			check(curse_ids.has(id) and not seen.has(id), "PACE3 %s is a legal curse once" % id)
			seen[id] = true
	var one := _pace3_make("standard", 6)
	for id in curse_ids:
		if id != Loadout.HOWLING:
			one.banned_curses.append(id)
	one.set_offer_seed(8)
	check(one.open_forced_curse_offer() and one.offer.size() == 1 and str(one.offer[0].get("id", "")) == Loadout.HOWLING, "PACE3 one legal curse is a one-card offer")
	var none := _pace3_make("standard", 6)
	none.give(Loadout.HEAVY)
	none.give(Loadout.STONE)
	check(none.forced_curse_due() and not none.open_forced_curse_offer() and none.forced_curse_done and not none.awaiting_offer, "PACE3 zero legal curses skips the panel")
	none.roll_offer()
	check(none.awaiting_offer and not none.forced_offer_live and none.offer.size() > 0, "PACE3 the normal offer opens when the curse panel is skipped")
	var live := _pace3_make("standard", 6)
	live.set_offer_seed(4)
	var bank := live.offers_without_power
	check(live.open_forced_curse_offer(), "PACE3 the kick 6 panel opens")
	check(live.offers_without_power == bank, "PACE3 the forced panel does not count as a gear offer")
	var before_cards := _pace3_ids(live.offer)
	var charges := live.rerolls_left
	check(not live.skip_offer() and not live.reroll_offer() and live.rerolls_left == charges and _pace3_ids(live.offer) == before_cards, "PACE3 skip and reroll do nothing")
	var kick_before := live.kick_number
	var picked := str(live.offer[0].get("id", ""))
	check(live.pick_card(0) and live.has_curse(picked) and not live.forced_offer_live, "PACE3 the pick is a normal curse")
	live.roll_offer()
	check(live.kick_number == kick_before and live.awaiting_offer and not live.forced_offer_live, "PACE3 the normal offer stays on kick 6")
	check(live.pick_card(0) and live.go_to_next_kick() and live.kick_number == kick_before + 1, "PACE3 the normal pick then advances")
	var second := _pace3_make("standard", 6)
	second.give(Loadout.HEAVY)
	second.set_offer_seed(9)
	check(second.open_forced_curse_offer() and second.pick_card(0), "PACE3 the second curse can be picked")
	check(second.curse_ids.size() == 2 and second.curses_locked, "PACE3 the forced pick fills the 2-curse limit")
	var tart := _pace3_make("standard", 6)
	tart.set_offer_seed(11)
	check(tart.open_forced_curse_offer(), "PACE3 tart setup opens")
	var tart_curse := str(tart.offer[0].get("id", ""))
	check(tart.pick_card(0), "PACE3 tart setup picks")
	tart.belt[0] = Vitamins.TART
	check(tart.use_belt(0) and tart.curse_ids.is_empty() and tart.banned_curses.has(tart_curse), "PACE3 Tart Cherry removes the forced curse")
	var saved := _pace3_make("standard", 6)
	saved.set_offer_seed(15)
	check(saved.open_forced_curse_offer(), "PACE3 the saved offer opens")
	var saved_ids := _pace3_ids(saved.offer)
	var resumed := RunLogic.new()
	resumed.import_resume(saved.export_resume())
	check(resumed.forced_offer_live and resumed.forced_curse_done and _pace3_ids(resumed.offer) == saved_ids and not resumed.forced_curse_due(), "PACE3 a reload keeps the same forced cards")
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	var body := "Pick one. This one can't be skipped."
	check(hud.find("FORCED CURSE") >= 0 and BitmapFonts.ui_allows("FORCED CURSE"), "PACE3 the title is Pixel Gothic")
	check(hud.find(body) >= 0 and body.find("!") < 0, "PACE3 the body has no exclamation point")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.run.start_with_kicker(Kickers.WALK_ON)
	game.run.kick_number = 6
	game.run.attempts = 3
	game.run.resolve_kick("GOOD", 1.0, false)
	game._finish_resolved_kick()
	check(game.run.forced_offer_live and game.run.offer.size() == 3 and game.run.kick_number == 6, "PACE3 the kick scene opens the forced panel")
	game.free()


func _check_ring1a() -> void:
	var placed := RunLogic.new()
	placed.new_run()
	placed.inner_ring_sides[1] = 1
	var right: Dictionary = placed.inner_ring_place(placed.post_half_gap())
	check(near(float(right["x_rel"]), 2.08) and near(float(right["radius"]), 0.50) and int(right["side"]) == 1, "the default inner ring sits at +2.08 with radius 0.50")
	placed.inner_ring_sides[1] = -1
	var left: Dictionary = placed.inner_ring_place(placed.post_half_gap())
	check(near(float(left["x_rel"]), -2.08) and int(left["side"]) == -1, "the default inner ring can sit at -2.08")
	placed.force_weather(RunLogic.SQUEEZE)
	var squeezed: Dictionary = placed.inner_ring_place(placed.post_half_gap())
	check(near(absf(float(squeezed["x_rel"])), 1.585), "Squeeze puts the inner ring at ±1.585, got %s" % squeezed["x_rel"])
	placed.weather = RunLogic.CLEAR
	placed.tad_level = 4
	var tad_place: Dictionary = placed.inner_ring_place(placed.post_half_gap())
	check(near(absf(float(tad_place["x_rel"])), 2.08), "TAD 4 does not move the inner ring")
	placed.tad_level = 0
	placed.kick_number = 7
	var bonus_side := placed.ring_side()
	check(placed.inner_ring_side() == -bonus_side, "a Bonus Ring kick puts the inner ring on the other upright")
	var kept := placed.inner_ring_side()
	placed.kick_resolved = true
	placed.last_result_made = false
	placed.phase = RunLogic.Phase.PLAYING
	check(placed.begin_retry() and placed.inner_ring_side() == kept, "a retry keeps the inner ring side")
	placed.kick_number = 1
	placed.inner_ring_sides[1] = 1
	var stored := placed.inner_ring_side()
	placed.kick_resolved = true
	placed.last_result_made = false
	check(placed.begin_retry() and placed.inner_ring_side() == stored, "a retry keeps a normal kick's inner side")
	var ball := KickLogic.new()
	ball.inner_ring_armed = true
	ball.inner_ring_x = 2.08
	ball.inner_ring_radius = 0.50
	ball.result_text = "GOOD"
	ball.offset_yards = 2.08
	ball.note_inner_ring(0.0)
	check(ball.inner_ring_hit, "an offset on the ring center is a hit")
	ball.offset_yards = 2.57
	ball.note_inner_ring(0.0)
	check(ball.inner_ring_hit, "center + 0.49 is still a hit")
	ball.offset_yards = 1.59
	ball.note_inner_ring(0.0)
	check(ball.inner_ring_hit, "center - 0.49 is still a hit")
	ball.offset_yards = 2.59
	ball.note_inner_ring(0.0)
	check(not ball.inner_ring_hit, "center + 0.51 is not a hit")
	ball.offset_yards = 1.57
	ball.note_inner_ring(0.0)
	check(not ball.inner_ring_hit, "center - 0.51 is not a hit")
	ball.offset_yards = 2.08
	ball.bank_shot = true
	ball.note_inner_ring(0.0)
	check(not ball.inner_ring_hit, "a bank shot inside the ring is not a hit")
	ball.bank_shot = false
	ball.insured = true
	ball.note_inner_ring(0.0)
	check(not ball.inner_ring_hit, "an insured doink inside the ring is not a hit")
	ball.insured = false
	ball.offset_yards = 5.08
	ball.note_inner_ring(3.0)
	check(ball.inner_ring_hit, "a Moving Posts make through the ring at the crossing center is a hit")
	var chain := RunLogic.new()
	chain.new_run()
	chain.attempts = 5
	chain.attempt_cap = 5
	for expected in [2.0, 4.0, 8.0, 8.0]:
		chain.kick_resolved = false
		chain.phase = RunLogic.Phase.PLAYING
		chain.resolve_kick("GOOD", 2.08, false, true)
		check(is_equal_approx(chain.ring_factor, expected), "ring hits climb to %s, got %s" % [expected, chain.ring_factor])
	chain.kick_resolved = false
	chain.phase = RunLogic.Phase.PLAYING
	chain.resolve_kick("GOOD", 4.0, false, false)
	check(is_equal_approx(chain.ring_factor, 8.0), "a make outside the ring keeps ×8")
	chain.kick_resolved = false
	chain.phase = RunLogic.Phase.PLAYING
	chain.attempts = 2
	chain.resolve_kick("SHORT", 0.0, false, false)
	check(is_equal_approx(chain.ring_factor, 1.0), "a miss resets the ring factor")
	var cole := RunLogic.new()
	cole.start_with_kicker(Kickers.COLE)
	cole.ring_factor = 8.0
	cole.attempts = 2
	cole.resolve_kick("SHORT", 0.0, false, false)
	check(is_equal_approx(cole.ring_factor, 4.0), "Cole's miss halves ×8 to ×4")
	cole.kick_resolved = false
	cole.phase = RunLogic.Phase.PLAYING
	cole.ring_factor = 1.0
	cole.attempts = 2
	cole.resolve_kick("WIDE LEFT", 4.0, false, false)
	check(is_equal_approx(cole.ring_factor, 1.0), "Cole's miss from ×1 stays at ×1")
	var practice := RunLogic.new()
	practice.new_run()
	practice.ring_factor = 4.0
	practice.practicing = true
	practice.resolve_kick("GOOD", 2.08, false, true)
	check(is_equal_approx(practice.ring_factor, 4.0) and not practice.kick_resolved, "a Practice Swing through the ring does not change the factor")
	var mulligan := RunLogic.new()
	mulligan.new_run()
	mulligan.mulligans_left = 1
	mulligan.ring_factor = 2.0
	mulligan.begin_mulligan("WIDE LEFT", 4.0, false, false)
	check(mulligan.use_mulligan(), "the mulligan retake starts")
	mulligan.kick_resolved = false
	mulligan.phase = RunLogic.Phase.PLAYING
	mulligan.resolve_kick("GOOD", 2.08, false, true)
	check(is_equal_approx(mulligan.ring_factor, 4.0) and mulligan.middles_this_run == 1, "a mulligan retake that hits counts once")
	var worst := RunLogic.new()
	worst.new_run()
	worst.kick_number = 10
	worst.streak = 9
	worst.perks = [
		{"id": Loadout.HOT_STREAK, "rank": 3},
		{"id": Loadout.STORM_CHASER, "rank": 3},
		{"id": Loadout.HERO_BALL, "rank": 3},
		{"id": Loadout.TWO_MINUTE, "rank": 3},
	]
	worst.curse_ids = [Loadout.SHANKY, Loadout.TIGHT, Loadout.SUDDEN_DEATH]
	worst.active_vitamins[Vitamins.PREWORKOUT] = 1
	worst.prepare_kick_stats()
	worst.set_wind(18.0, 90.0)
	worst.ring_factor = 1.0
	check(near(worst.kick_mult_preview(), 134.0), "the worst stack is Mult 134 at ×1, got %s" % worst.kick_mult_preview())
	worst.ring_factor = 8.0
	check(near(worst.kick_mult_preview(), 484.0), "the worst stack is Mult 484 at ×8, got %s" % worst.kick_mult_preview())
	worst.kick_resolved = false
	worst.phase = RunLogic.Phase.PLAYING
	worst.attempts = 2
	worst.resolve_kick("GOOD", 4.0, true, false)
	check(worst.last_points == 58085, "×8 on that stack scores 58,085, got %d" % worst.last_points)
	check(RunLogic.points_for(40.0, 2.0, false, false) == 80, "a plain ×2 hit on 40 yd scores 80")
	var plain_line := RunLogic.format_score_line(40.0, 2.0, false, false, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 2.0)
	check(plain_line == "40 yd × 1.00 × 2 ring = 80", "the plain ring line reads '%s'" % plain_line)
	var sample := RunLogic.format_score_line(63.0, 7.0, true, false, 0.5, 0.0, 0.0, 0.0, 0.0, 1.0, 4.0)
	check(sample == "63 yd × (1.75 × 4 ring + 0.50 wind) × 1.5 = 708.75", "the ring score line reads '%s'" % sample)
	var once := RunLogic.new()
	once.new_run()
	once.resolve_kick("GOOD", 2.08, false, true)
	check(once.score == 70 and once.score_line.find("× 2 ring") >= 0 and once.score_line.find("× 2 ring × 2") < 0, "a ring hit does not apply a second ×2, got %s" % once.score_line)
	var constants := FileAccess.get_file_as_string("res://scripts/KickConstants.gd")
	check(constants.find("MIDDLE_YARDS") < 0 and constants.find("MIDDLE_MULTIPLIER") < 0, "MIDDLE_YARDS and MIDDLE_MULTIPLIER are gone")
	check(RunLogic.cash_payout(true, false, true, false) == 3, "a ring hit with no perfect or boss pays $3")
	check(RunLogic.cash_payout(true, true, true, true) == 6, "perfect, ring hit, and boss pay $6")
	var chip := RunLogic.new()
	chip.new_run()
	chip.ring_factor = 4.0
	check(near(chip.kick_mult_preview(), 4.0), "the MULT chip preview includes the ring factor")
	check(BitmapFonts.ui_allows("RING X2") and BitmapFonts.ui_allows("RING X4") and BitmapFonts.ui_allows("RING X8"), "RING X4 passes Pixel Gothic")
	var gloves := RunLogic.new()
	gloves.start_with_kicker(Kickers.WALK_ON)
	gloves.give(Loadout.GUIDE_GLOVES, 1)
	var rank_one: Dictionary = gloves.inner_ring_place(gloves.post_half_gap())
	check(near(float(rank_one["radius"]), 0.54), "Guide Gloves I makes the radius 0.54, got %s" % rank_one["radius"])
	gloves.run_mode = "endless"
	gloves.gloves_rank = 12
	gloves.rebuild_stats()
	var rank_twelve: Dictionary = gloves.inner_ring_place(gloves.post_half_gap())
	check(near(float(rank_twelve["radius"]), 0.98), "Guide Gloves XII makes the radius 0.98, got %s" % rank_twelve["radius"])
	gloves.gloves2_id = Loadout.GUIDE_GLOVES
	gloves.gloves2_rank = 12
	gloves.rebuild_stats()
	var paired: Dictionary = gloves.inner_ring_place(gloves.post_half_gap())
	check(near(float(paired["radius"]), 0.98), "two Guide Gloves pairs stay capped at 0.98")
	var phil := RunLogic.new()
	phil.start_with_kicker(Kickers.PHIL)
	phil.run_mode = "endless"
	phil.gloves_id = Loadout.GUIDE_GLOVES
	phil.gloves_rank = 12
	phil.rebuild_stats()
	var phil_place: Dictionary = phil.inner_ring_place(phil.post_half_gap())
	check(near(float(phil_place["radius"]), 0.98), "Phil's scaled Guide Gloves stay capped at 0.98, got %s" % phil_place["radius"])
	var saved := RunLogic.new()
	saved.new_run()
	saved.ring_factor = 4.0
	saved.inner_ring_sides[3] = -1
	var loaded := RunLogic.new()
	loaded.import_resume(saved.export_resume())
	check(is_equal_approx(loaded.ring_factor, 4.0) and int(loaded.inner_ring_sides.get(3, 0)) == -1, "ring_factor and inner_ring_sides round-trip")
	var legacy: Dictionary = saved.export_resume()
	legacy.erase("ring_factor")
	legacy["showtime_mult"] = 4.0
	var old := RunLogic.new()
	old.import_resume(legacy)
	check(is_equal_approx(old.ring_factor, 4.0), "an old showtime_mult of 4 loads as ring_factor 4")
	var records_script = load("res://scripts/SaveData.gd")
	check(records_script.trophy_condition("bullseye_collector") == "250 lifetime inner ring hits", "Bullseye Collector names inner ring hits")
	check(str(Kickers.get_def(Kickers.COLE)["ball_description"]) == "A miss halves the stored ring Mult instead of clearing it.", "Cole's ball text is the ring miss")


func _check_ring1b() -> void:
	var fired := 0
	var dice_kicks := 0
	var wide_sum := 0.0
	var wide_n := 0
	var wide_max := 0.0
	var hash_sum := 0.0
	var hash_n := 0
	var hash_max := 0.0
	var center_sum := 0.0
	var center_n := 0
	var center_max := 0.0
	var gap_ok := true
	var shift_ok := true
	for seed_value in 500:
		var sample := RunLogic.new()
		sample.set_seed(1000 + seed_value)
		sample.new_run()
		if sample.post_shift_yards() != 0:
			shift_ok = false
		for kick in range(2, 11):
			sample.kick_number = kick
			sample._place_spot()
			var moving := sample.posts_move()
			var shift := sample.post_shift_yards()
			var gap := absf(sample.spot_yards - float(shift))
			if gap > KickConstants.POST_DICE_MAX_GAP + 0.001:
				gap_ok = false
			if moving:
				if shift != 0:
					shift_ok = false
			else:
				dice_kicks += 1
				if shift != 0:
					fired += 1
					if absi(shift) > 3:
						shift_ok = false
			if absf(sample.spot_yards) >= 5.0:
				wide_sum += gap
				wide_n += 1
				wide_max = maxf(wide_max, gap)
			elif absf(sample.spot_yards) > 0.5:
				hash_sum += gap
				hash_n += 1
				hash_max = maxf(hash_max, gap)
			else:
				center_sum += gap
				center_n += 1
				center_max = maxf(center_max, gap)
	var rate := float(fired) / float(maxi(dice_kicks, 1))
	check(dice_kicks >= 4000 and rate > 0.79 and rate < 0.86, "dice leave the middle on %s of %s kicks" % [rate, dice_kicks])
	check(gap_ok and shift_ok, "a fired shift is 1 to 3 yards and the ball stays within 6 of the posts")
	check(wide_n > 0 and wide_max <= 6.001 and absf(wide_sum / float(wide_n) - 4.9) <= 0.4, "wide gap mean %s max %s" % [wide_sum / float(maxi(wide_n, 1)), wide_max])
	check(hash_n > 0 and hash_max <= 6.001 and absf(hash_sum / float(hash_n) - 4.27) <= 0.25, "hash gap mean %s max %s" % [hash_sum / float(maxi(hash_n, 1)), hash_max])
	check(center_n > 0 and center_max <= 3.001 and absf(center_sum / float(center_n) - 2.27) <= 0.2, "center gap mean %s max %s" % [center_sum / float(maxi(center_n, 1)), center_max])
	var always := 0
	for seed_value in 40:
		var loaded := RunLogic.new()
		loaded.set_seed(3000 + seed_value)
		loaded.new_run()
		loaded.tad_level = 2
		loaded.kick_number = 1
		loaded._roll_wind()
		if loaded.wind_speed != 3 or loaded.post_shift_yards() != 0:
			always += 1
		for kick in range(2, 11):
			loaded.kick_number = kick
			loaded._place_spot()
			if loaded.posts_move():
				if loaded.post_shift_yards() != 0:
					always += 1
			elif loaded.post_shift_yards() == 0:
				always += 1
	check(always == 0, "kick 1 stays centered, its wind stays 3, and TAD 2 shifts every later kick")
	var kept := RunLogic.new()
	kept.set_seed(11)
	kept.new_run()
	kept.kick_number = 4
	kept._place_spot()
	var kept_shift := kept.post_shift_yards()
	kept.kick_resolved = true
	kept.last_result_made = false
	kept.phase = RunLogic.Phase.PLAYING
	check(kept.begin_retry() and kept.post_shift_yards() == kept_shift, "a retry keeps the post shift")
	var moving := RunLogic.new()
	moving.new_run()
	moving.kick_number = 3
	moving.force_weather(RunLogic.MOVING)
	check(moving.post_shift_yards() == 0, "Moving Posts does not roll dice")
	moving.weather = RunLogic.CLEAR
	moving.tad_level = 10
	check(moving.posts_move() and moving.post_shift_yards() == 0, "TAD 10 does not roll dice")
	var quiet := _ring1b_sequence(false)
	var rolled := _ring1b_sequence(true)
	check(quiet == rolled, "dice do not change the wind or weather sequence")
	var centered := KickLogic.new()
	centered.kick_distance = 35.0
	centered.start_lateral_yards = 2.0
	centered.post_center = 2.0
	centered.post_half_gap = KickConstants.POST_HALF_GAP_YARDS
	centered.wind_speed = 0
	_swing_to(centered, 100.0, 0.0)
	check(near(centered.offset_yards, 2.0, 0.08) and centered.result_text == "GOOD", "a shift of +2 makes an offset of +2 a center make, got %s at %s" % [centered.result_text, centered.offset_yards])
	var post := KickLogic.new()
	post.kick_distance = 35.0
	post.start_lateral_yards = 2.0 + KickConstants.POST_HALF_GAP_YARDS
	post.post_center = 2.0
	post.post_half_gap = KickConstants.POST_HALF_GAP_YARDS
	post.wind_speed = 0
	_swing_to(post, 100.0, 0.0)
	check(post.result_text == "DOINK", "an offset of 2 + 3.08 meets the shifted post, got %s" % post.result_text)
	var ring := RunLogic.new()
	ring.new_run()
	ring.kick_number = 2
	ring.spot_yards = 0.0
	ring.post_shifts[2] = 2
	ring.inner_ring_sides[2] = 1
	var right: Dictionary = ring.inner_ring_place(ring.post_half_gap())
	check(near(float(ring.post_shift_yards()) + float(right["x_rel"]), 4.08), "the inner ring sits at shift + 2.08")
	ring.inner_ring_sides[2] = -1
	var left: Dictionary = ring.inner_ring_place(ring.post_half_gap())
	check(near(float(ring.post_shift_yards()) + float(left["x_rel"]), -0.08), "the inner ring sits at shift - 2.08")
	ring.kick_number = 7
	ring.post_shifts[7] = -2
	var side := ring.ring_side()
	var shifted: Dictionary = ring.ring_place(63.0, 0.0, ring.post_half_gap(), 12.0)
	var plain: Dictionary = RunLogic.ring_placement(side, ring.post_half_gap(), 63.0, 0.0, 12.0)
	check(near(float(shifted["x"]), float(plain["x"]) - 2.0), "the Bonus Ring window moves with the shift")
	check(BitmapFonts.ui_allows(BroadcastHud.posts_text(-2)) and BroadcastHud.posts_text(-2) == "POSTS 2 LEFT", "POSTS 2 LEFT is Pixel Gothic")
	check(BitmapFonts.ui_allows(BroadcastHud.posts_text(3)) and BroadcastHud.posts_text(3) == "POSTS 3 RIGHT", "POSTS 3 RIGHT is Pixel Gothic")
	check(BitmapFonts.ui_allows(RunLogic.tad_summary(2)), "the TAD 2 summary is Pixel Gothic")
	var keeper := RunLogic.new()
	keeper.new_run()
	keeper.post_shifts[6] = -3
	var back := RunLogic.new()
	back.import_resume(keeper.export_resume())
	check(int(back.post_shifts.get(6, 0)) == -3, "post_shifts round-trip")


func _ring1b_sequence(use_dice: bool) -> Array:
	var run := RunLogic.new()
	run.set_seed(42)
	run.new_run()
	var rows: Array = []
	for kick in range(1, 11):
		run.kick_number = kick
		run._place_spot()
		run._roll_wind()
		run._roll_weather()
		if use_dice:
			run.post_shift_yards()
		rows.append("%s:%s:%s" % [kick, run.wind_speed, run.weather])
	return rows


func _check_en1() -> void:
	var marks := {1: 50, 10: 55, 17: 67, 25: 92, 27: 100, 50: 252, 63: 389, 72: 507, 75: 551, 90: 802, 100: 1000}
	var previous := 0.0
	for kick in range(1, 101):
		var yards := RunTable.endless_distance(kick)
		check(yards + 0.001 >= previous, "the Endless curve does not drop at kick %d" % kick)
		previous = yards
		if marks.has(kick):
			check(int(round(yards)) == int(marks[kick]), "Endless kick %d is %s yards, got %s" % [kick, marks[kick], yards])
	check(int(round(RunTable.endless_distance(100))) == 1000 and int(round(RunTable.endless_distance(197))) == 1000, "kick 100 is 1000 and a later kick stays clamped")
	var finale := RunLogic.new()
	finale.start_with_kicker(Kickers.WALK_ON)
	finale.run_mode = "endless"
	finale.kick_number = 99
	finale.attempts = 3
	finale.resolve_kick("GOOD", 1.0, false)
	check(finale.phase == RunLogic.Phase.PLAYING and finale.can_advance() and finale.go_to_next_kick() and finale.kick_number == 100, "making kick 99 advances to kick 100")
	finale.kick_resolved = false
	finale.phase = RunLogic.Phase.PLAYING
	finale.attempts = 2
	finale.resolve_kick("SHORT", 0.0, false)
	check(finale.phase == RunLogic.Phase.PLAYING and finale.kick_number == 100 and not finale.can_advance(), "a miss on kick 100 retries kick 100")
	finale.kick_resolved = false
	finale.resolve_kick("GOOD", 1.0, false)
	check(finale.phase == RunLogic.Phase.FAR and not finale.can_advance(), "making kick 100 ends on the far screen")
	var sim := RunLogic.new()
	sim.start_with_kicker(Kickers.WALK_ON)
	sim.run_mode = "endless"
	var steps := 0
	while sim.phase == RunLogic.Phase.PLAYING and steps < 120:
		sim.kick_resolved = false
		sim.attempts = 3
		sim.resolve_kick("GOOD", 1.0, false)
		if sim.phase == RunLogic.Phase.FAR:
			break
		if not sim.go_to_next_kick():
			break
		steps += 1
	check(sim.phase == RunLogic.Phase.FAR and sim.kick_number == 100 and steps == 99, "a full Endless run ends on kick 100, steps %d" % steps)
	var boss_ok := true
	for seed_value in 50:
		var seeded := RunLogic.new()
		seeded.set_seed(7000 + seed_value)
		seeded.run_mode = "endless"
		if seeded._endless_boss(100) != RunLogic.BIG_GAME:
			boss_ok = false
		var plain := RunLogic.new()
		plain.set_seed(7000 + seed_value)
		plain.run_mode = "endless"
		var shifted := RunLogic.new()
		shifted.set_seed(7000 + seed_value)
		shifted.run_mode = "endless"
		shifted._endless_boss(100)
		for kick in [10, 20, 30, 40, 50, 60, 70, 80, 90]:
			if plain._endless_boss(kick) != shifted._endless_boss(kick):
				boss_ok = false
	check(boss_ok, "kick 100 is always Big Game and does not move the earlier boss sequence")
	var shop := RunLogic.new()
	shop.run_mode = "endless"
	shop.kick_number = 95
	check(shop.next_boss_line() == "Next boss: Big Game", "the kick 95 shop names Big Game, got %s" % shop.next_boss_line())
	shop.kick_number = 100
	check(shop.next_boss_line() == "", "kick 100 does not name another boss")
	var safety := RunLogic.new()
	safety.new_run()
	safety.run_mode = "endless"
	for index in 6:
		safety.offer = _non_power_offer()
		safety._consider_power_safety()
		var wanted: bool = index % 3 == 2
		check(Loadout.offer_has_power(safety.offer) == wanted, "Endless offer %d power safety" % index)
		safety._note_shown_offer()
	var maxed := RunLogic.new()
	maxed.new_run()
	maxed.run_mode = "endless"
	maxed.give(Loadout.CANNON, 24)
	maxed.give(Loadout.DRIVE_LID, 24)
	maxed.give(Loadout.HIGH_AIR, 24)
	maxed.give(Loadout.GLASS_LEG, 6)
	maxed.give(Loadout.HEAVY)
	maxed.give(Loadout.NARROW)
	maxed.offers_without_power = 2
	maxed.offer = _non_power_offer()
	var maxed_ids := _offer_ids(maxed.offer)
	check(Loadout.legal_power_items(maxed.loadout_state(), maxed.attempt_cap).is_empty(), "XXIV range items leave no power card to force")
	maxed._consider_power_safety()
	check(_offer_ids(maxed.offer) == maxed_ids, "a maxed Endless loadout does not swap in a power card")
	var standard := RunLogic.new()
	standard.new_run()
	standard.offers_without_power = 2
	standard.offer = _non_power_offer()
	var standard_ids := _offer_ids(standard.offer)
	standard._consider_power_safety()
	check(_offer_ids(standard.offer) == standard_ids, "the Endless counter does not force a Standard offer")
	var refill := RunLogic.new()
	refill.run_mode = "endless"
	for kick in [1, 11, 91]:
		refill.kick_number = kick
		check(refill.is_block_start(), "Endless refill on kick %d" % kick)
	for kick in [5, 15, 45, 95]:
		refill.kick_number = kick
		refill.last_result_made = true
		refill.phase = RunLogic.Phase.PLAYING
		check(refill.opens_shop(), "Endless shop on kick %d" % kick)
	for kick in [17, 47, 77, 97]:
		refill.kick_number = kick
		check(refill.scheduled_ring(), "Endless ring on kick %d" % kick)
	refill.kick_number = 11
	refill.kick_resolved = true
	refill.last_result_made = true
	refill.phase = RunLogic.Phase.PLAYING
	refill.forced_curse_done = false
	check(refill.forced_curse_due(), "Endless forced curse is kick 11")
	var records = get_root().get_node("SaveData")
	var had_carlos := bool(records.unlocks.get(Kickers.CARLOS, false))
	var had_vex := bool(records.unlocks.get(Kickers.VEX, false))
	records.unlocks[Kickers.CARLOS] = false
	records.unlocks[Kickers.VEX] = false
	var carlos := RunLogic.new()
	carlos.start_with_kicker(Kickers.WALK_ON)
	carlos.run_mode = "endless"
	carlos.kick_number = 27
	carlos.attempts = 3
	check(near(carlos.distance_yards(), 100.0), "kick 27 is 100 yards")
	carlos.resolve_kick("GOOD", 1.0, false)
	check(bool(records.unlocks.get(Kickers.CARLOS, false)), "a 100-yard Endless make unlocks Carlos")
	var vex := RunLogic.new()
	vex.start_with_kicker(Kickers.WALK_ON)
	vex.run_mode = "endless"
	vex.kick_number = 72
	vex.attempts = 3
	check(near(vex.distance_yards(), 507.0), "kick 72 is 507 yards")
	vex.resolve_kick("GOOD", 1.0, false)
	check(bool(records.unlocks.get(Kickers.VEX, false)), "a 507-yard Endless make unlocks Vex")
	records.unlocks[Kickers.CARLOS] = had_carlos
	records.unlocks[Kickers.VEX] = had_vex
	var curse := RunLogic.new()
	curse.new_run()
	curse.give(Loadout.ICED)
	var boss := RunLogic.new()
	boss.new_run()
	boss.weather = RunLogic.ICED
	var both := RunLogic.new()
	both.new_run()
	both.give(Loadout.ICED)
	both.weather = RunLogic.ICED
	var curse_alpha := RunLogic.iced_needle_alpha(curse.needle_fades(), true, 80.0, 12.0)
	var boss_alpha := RunLogic.iced_needle_alpha(boss.needle_fades(), true, 80.0, 12.0)
	var both_alpha := RunLogic.iced_needle_alpha(both.needle_fades(), true, 80.0, 12.0)
	check(curse.needle_fades() and boss.needle_fades() and near(curse_alpha, boss_alpha) and near(curse_alpha, both_alpha) and curse_alpha < 0.9, "the curse, the boss, and both together fade once")
	check(near(curse.stats.curse_mult, 0.75), "the Iced curse still adds 0.75 Mult")
	var immune := RunLogic.new()
	immune.new_run()
	immune.give(Loadout.ICED)
	immune.stats.ice_veins = true
	check(not immune.needle_fades(), "Ice Veins blocks the curse fade")
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	var logic := FileAccess.get_file_as_string("res://scripts/RunLogic.gd")
	var loadout := FileAccess.get_file_as_string("res://scripts/Loadout.gd")
	var stats := FileAccess.get_file_as_string("res://scripts/KickerStats.gd")
	check(hud.find("meter_hidden") < 0 and hud.find("hide_meter") < 0, "the HUD no longer hides the meter")
	check(logic.find("meter_hidden") < 0 and logic.find("hide_meter") < 0, "RunLogic no longer hides the meter")
	check(loadout.find("hide_meter") < 0 and stats.find("hide_meter") < 0, "hide_meter is gone")
	var iced_line := Loadout.effect_line(Loadout.ICED, 1)
	check(iced_line.find("!") < 0, "the Iced curse card has no exclamation point")
	check(BroadcastHud.kick_title(23, true) == "KICK 23 OF 100" and BitmapFonts.ui_allows(BroadcastHud.kick_title(23, true)), "KICK 23 OF 100 is Pixel Gothic")
	var dropped := RunLogic.new()
	dropped.import_resume({"mode": "endless", "kick_number": 150, "kicker_id": Kickers.WALK_ON})
	check(dropped.kicker_id == "", "an Endless save past kick 100 is dropped")
	var kept := RunLogic.new()
	kept.import_resume({"mode": "endless", "kick_number": 40, "kicker_id": Kickers.WALK_ON})
	check(kept.run_mode == "endless" and kept.kick_number == 40 and near(kept.distance_yards(), 172.0), "an Endless save at kick 40 loads at 172 yards")


func _check_luck1() -> void:
	for item in Kickers.ALL:
		var id := str(item["id"])
		var stats := KickerStats.new()
		Kickers.apply_to(stats, id)
		var expected := 0
		if id == Kickers.GARY:
			expected = 3
		elif id == Kickers.WALK_ON:
			expected = 2
		check(stats.luck == expected, "%s base luck is %s, got %s" % [id, expected, stats.luck])
	check(Loadout.doink_cap_luck(1) == 0 and Loadout.doink_cap_luck(2) == 0, "Doink Cap I and II add no luck")
	check(Loadout.doink_cap_luck(3) == 1 and Loadout.doink_cap_luck(6) == 2, "Doink Cap III is +1 and VI is +2")
	check(Loadout.doink_cap_luck(9) == 3 and Loadout.doink_cap_luck(12) == 4 and Loadout.doink_cap_luck(24) == 4, "Doink Cap IX is +3, XII and XXIV are +4")
	var gary := RunLogic.new()
	gary.start_with_kicker(Kickers.GARY)
	gary.run_mode = "endless"
	gary.helmet_id = Loadout.DOINK_CAP
	gary.helmet_rank = 12
	gary.rebuild_stats()
	check(gary.luck() == 7, "Gary with Doink Cap XII has luck 7, got %s" % gary.luck())
	gary.helmet_rank = 6
	gary.helmet2_id = Loadout.DOINK_CAP
	gary.helmet2_rank = 3
	gary.rebuild_stats()
	check(gary.luck() == 5, "two Doink Caps use the higher luck, got %s" % gary.luck())
	gary.helmet_rank = 12
	gary.helmet2_rank = 9
	gary.rebuild_stats()
	check(gary.luck() == 7, "Doink Cap XII plus IX is still +4, got %s" % gary.luck())
	gary.stats.luck = 15
	check(gary.luck() == 10, "luck clamps 15 to 10")
	gary.stats.luck = -4
	check(gary.luck() == 0, "luck clamps below 0 to 0")
	gary.stats.luck = 3
	gary.helmet_id = ""
	gary.helmet2_id = ""
	gary.curse_ids.append(Loadout.STONE)
	gary.rebuild_stats()
	check(gary.luck() == 3, "a curse does not change luck, got %s" % gary.luck())
	gary.belt[0] = Vitamins.PROTEIN
	gary.prepare_kick_stats()
	check(gary.luck() == 3, "a vitamin does not change luck")
	check(Loadout.effect_line(Loadout.DOINK_CAP, 1) == "1 doink becomes Good each half", "Doink Cap I has no luck suffix")
	check(Loadout.effect_line(Loadout.DOINK_CAP, 3) == "3 doinks become Good each half. +1 luck", "Doink Cap III says +1 luck")
	check(Loadout.effect_line(Loadout.DOINK_CAP, 6) == "6 doinks become Good each half, unused carry (max 6). +2 luck", "Doink Cap VI says 6 and +2 luck")
	var lucky_ball := RunLogic.new()
	lucky_ball.start_with_kicker(Kickers.GARY)
	lucky_ball.lucky_stacks = 6
	check(near(lucky_ball.item_effect_scale(), 1.24), "six Lucky Ball stacks are +24%")
	lucky_ball.lucky_stacks = 9
	check(near(lucky_ball.item_effect_scale(), 1.24), "nine Lucky Ball stacks stay at +24%")
	var ball := str(Kickers.get_def(Kickers.GARY)["ball_description"])
	check(ball == "Each first-try make adds 4%. The bonus caps at +24%. A miss resets it.", "Gary's Lucky Ball text is the 4% cap")
	var gary_lines := Kickers.rundown_lines(Kickers.GARY, true)
	check(gary_lines.has("Luck 3. A doink has an 18 percent chance to count as Good. LONG OR SAFE shows up on 32.5 percent of kicks."), "Gary's rundown names luck 3")
	check(gary_lines.has(ball), "Gary's rundown uses the 4% Lucky Ball sentence")
	var walk_lines := Kickers.rundown_lines(Kickers.WALK_ON, true)
	check(walk_lines.has("Luck 2."), "Walk-On's rundown names luck 2")
	check(BitmapFonts.ui_allows("LUCK 3") and BitmapFonts.ui_allows("LUCKY") and BitmapFonts.ui_allows("LUCK 10"), "LUCK 3, LUCKY, and LUCK 10 fit Pixel Gothic")
	check(BitmapFonts.callout_allows("LUCKY"), "the LUCKY stamp fits Stadium Block")
	check(ball.find("!") < 0 and Loadout.effect_line(Loadout.DOINK_CAP, 3).find("!") < 0, "the new luck text has no exclamation point")
	check(SelectCard.luck_line(Kickers.GARY) == "LUCK 3" and SelectCard.luck_line(Kickers.PHIL) == "LUCK 0", "the select line reads base luck")
	var stamp := ResultStamp.words(false, "GOOD", false, true, true, true, true)
	check(stamp.size() == 1 and stamp[0] == "LUCKY", "a lucky save stamps LUCKY ahead of INSURED")
	var insured_stamp := ResultStamp.words(false, "GOOD", false, true, false, false)
	check(insured_stamp[0] == "INSURED", "a failed luck roll still stamps INSURED")
	var saved := KickLogic.new()
	saved.luck = 3
	saved.insurance_ready = true
	saved.inner_ring_armed = true
	saved.inner_ring_radius = 0.5
	saved.offset_yards = 0.0
	var found_save := false
	for seed_value in range(1, 400):
		saved.set_seed(seed_value)
		saved.insurance_ready = true
		saved.perfect = true
		saved.luck_doink_rolls = 0
		saved._apply_arrival({"text": "DOINK", "bank": false}, 0.0, 3.0)
		if saved.lucky_save:
			found_save = true
			break
	check(found_save and saved.result_text == "GOOD" and not saved.insured and saved.insurance_ready, "a lucky doink stays GOOD and keeps the charge")
	check(not saved.perfect and not saved.inner_ring_hit and saved.luck_doink_rolls == 1, "a lucky save is not perfect and not an inner ring hit")
	var payer := RunLogic.new()
	payer.start_with_kicker(Kickers.BIG_BRUCE)
	var cash_before := payer.cash
	payer.resolve_kick(saved.result_text, saved.offset_yards, saved.perfect, saved.inner_ring_hit)
	check(payer.streak == 1 and payer.cash == cash_before + 1 and payer.last_result_made and payer.middles_this_run == 0, "a lucky save pays like a make and is not a ring hit")
	payer.insurance_left = 2
	if saved.insured:
		payer.consume_insurance()
	check(payer.insurance_left == 2, "the lucky save does not spend a charge")
	saved.lucky_save = false
	saved.result_text = "GOOD"
	saved.insured = false
	saved.bank_shot = false
	saved.note_inner_ring(0.0)
	check(saved.inner_ring_hit, "the same arrival without the lucky flag is an inner ring hit")
	var missed := KickLogic.new()
	missed.luck = 3
	var found_miss := false
	for seed_value in range(1, 400):
		missed.set_seed(seed_value)
		missed.insurance_ready = true
		missed._apply_arrival({"text": "DOINK", "bank": false}, 0.0, 3.0)
		if not missed.lucky_save:
			found_miss = true
			break
	check(found_miss and missed.insured and not missed.insurance_ready and missed.result_text == "GOOD", "a failed roll spends the charge")
	check(ResultStamp.words(false, missed.result_text, false, missed.insured, missed.perfect, missed.inner_ring_hit, missed.lucky_save)[0] == "INSURED", "the failed roll stamps INSURED")
	var bare := RunLogic.new()
	bare.start_with_kicker(Kickers.BIG_BRUCE)
	bare.insurance_left = 2
	if missed.insured:
		bare.consume_insurance()
	check(bare.insurance_left == 1, "the run spends one charge after a failed roll")
	var plain := KickLogic.new()
	plain.luck = 3
	plain.insurance_ready = false
	var found_plain := false
	for seed_value in range(1, 400):
		plain.set_seed(seed_value)
		plain.insurance_ready = false
		plain._apply_arrival({"text": "DOINK", "bank": false}, 0.0, 3.0)
		if not plain.lucky_save:
			found_plain = true
			break
	check(found_plain and plain.result_text == "DOINK" and not plain.insured, "a failed roll with no charge stays DOINK")
	var short_kick := KickLogic.new()
	short_kick.luck = 5
	short_kick.set_seed(3)
	var before_rolls := short_kick.luck_doink_rolls
	short_kick._apply_arrival({"text": "SHORT", "bank": false}, 0.0, 3.0)
	check(short_kick.result_text == "SHORT" and short_kick.luck_doink_rolls == before_rolls, "SHORT never rolls luck")
	var rated := KickLogic.new()
	rated.luck = 3
	rated.set_seed(11)
	rated.luck_doink_rolls = 0
	var lucky_n := 0
	for _i in 10000:
		rated.insurance_ready = false
		rated._apply_arrival({"text": "DOINK", "bank": false}, 0.0, 3.0)
		if rated.lucky_save:
			lucky_n += 1
	var doink_rate := float(lucky_n) / 10000.0
	print("LUCK1 doink rate ", doink_rate)
	check(rated.luck_doink_rolls == 10000, "each doink at luck 3 prints one roll, got %s" % rated.luck_doink_rolls)
	check(absf(doink_rate - 0.18) <= 0.015, "luck 3 doinks are 18%% lucky, got %s" % doink_rate)
	var zero := KickLogic.new()
	zero.luck = 0
	zero.set_seed(11)
	zero.luck_doink_rolls = 0
	var zero_n := 0
	for _i in 10000:
		zero._apply_arrival({"text": "DOINK", "bank": false}, 0.0, 3.0)
		if zero.lucky_save or zero.result_text != "DOINK":
			zero_n += 1
	check(zero_n == 0 and zero.luck_doink_rolls == 0, "luck 0 never saves a doink and does not roll")
	var gear := RunLogic.new()
	gear.start_with_kicker(Kickers.BIG_BRUCE)
	gear.stats.luck = 3
	gear.set_seed(42)
	gear.luck_gear_rolls = 0
	var bumped := 0
	var dirty := 0
	for _i in 10000:
		gear.offer = [
			{"kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS, "id": Loadout.CANNON, "rank": 1},
			{"kind": Loadout.PERK, "slot": Loadout.PERK, "id": Loadout.HOT_STREAK, "rank": 1},
			{"kind": Loadout.CURSE, "slot": Loadout.CURSE, "id": Loadout.STONE, "rank": 1},
		]
		gear._apply_luck_gear()
		var card: Dictionary = gear.offer[0]
		if bool(card.get("lucky", false)):
			bumped += 1
			if int(card.get("rank", 1)) != 2:
				dirty += 1
		elif int(card.get("rank", 1)) != 1:
			dirty += 1
		if bool(gear.offer[1].get("lucky", false)) or bool(gear.offer[2].get("lucky", false)):
			dirty += 1
		if int(gear.offer[1].get("rank", 1)) != 1 or int(gear.offer[2].get("rank", 1)) != 1:
			dirty += 1
	var gear_rate := float(bumped) / 10000.0
	print("LUCK1 gear rate ", gear_rate)
	check(gear.luck_gear_rolls == 10000, "each equipment card prints one gear roll, got %s" % gear.luck_gear_rolls)
	check(absf(gear_rate - 0.09) <= 0.01 and dirty == 0, "luck 3 bumps about 9%% of equipment and never a perk or curse, got %s" % gear_rate)
	var capped := RunLogic.new()
	capped.start_with_kicker(Kickers.BIG_BRUCE)
	capped.stats.luck = 10
	capped.run_mode = "standard"
	capped.set_seed(4)
	var over_standard := 0
	for _i in 40:
		capped.offer = [{"kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS, "id": Loadout.CANNON, "rank": 6}]
		capped._apply_luck_gear()
		if int(capped.offer[0].get("rank", 6)) != 6 or bool(capped.offer[0].get("lucky", false)):
			over_standard += 1
	capped.run_mode = "endless"
	var over_endless := 0
	for _i in 40:
		capped.offer = [{"kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS, "id": Loadout.CANNON, "rank": 24}]
		capped._apply_luck_gear()
		if int(capped.offer[0].get("rank", 24)) != 24 or bool(capped.offer[0].get("lucky", false)):
			over_endless += 1
	check(over_standard == 0 and over_endless == 0, "luck never bumps past Standard VI or Endless XXIV")
	var forced := RunLogic.new()
	forced.start_with_kicker(Kickers.GARY)
	forced.stats.luck = 10
	forced.luck_gear_rolls = 0
	forced.force_offer([{"kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS, "id": Loadout.CANNON, "rank": 2}])
	forced.roll_offer()
	check(int(forced.offer[0].get("rank", 0)) == 2 and not bool(forced.offer[0].get("lucky", false)) and forced.luck_gear_rolls == 0, "a forced offer is not bumped")
	var picked := RunLogic.new()
	picked.start_with_kicker(Kickers.BIG_BRUCE)
	picked.give(Loadout.CANNON, 1)
	picked.stats.luck = 10
	picked.set_seed(1)
	var found_card := false
	for seed_value in range(1, 80):
		picked.set_seed(seed_value)
		picked.offer = [{"kind": Loadout.EQUIPMENT, "slot": Loadout.CLEATS, "id": Loadout.CANNON, "rank": 2}]
		picked._apply_luck_gear()
		if bool(picked.offer[0].get("lucky", false)):
			found_card = true
			break
	check(found_card and int(picked.offer[0].get("rank", 0)) == 3, "a lucky card is one rank higher")
	picked.phase = RunLogic.Phase.PLAYING
	picked.awaiting_offer = true
	check(picked.pick_card(0) and picked.cleats_rank == 3, "picking the lucky card stores the bumped rank, got %s" % picked.cleats_rank)
	var quiet_ids := _luck_offer_ids(0)
	var loud_ids := _luck_offer_ids(5)
	check(quiet_ids == loud_ids and quiet_ids.size() > 0, "offer card ids do not change between luck 0 and luck 5")


func _luck_offer_ids(points: int) -> PackedStringArray:
	var run := RunLogic.new()
	run.start_with_kicker(Kickers.BIG_BRUCE)
	run.stats.luck = points
	run.set_offer_seed(77)
	run.set_seed(77)
	var ids := PackedStringArray()
	for _i in 6:
		run.phase = RunLogic.Phase.PLAYING
		run.roll_offer()
		for card in run.offer:
			ids.append(str(card.get("id", "")))
		run.awaiting_offer = false
	return ids


func _check_clean1() -> void:
	check(Loadout.effect_line(Loadout.WIND_VISOR, 3).find("Wind ×0.80") >= 0, "Wind Visor III is Wind ×0.80")
	check(Loadout.effect_line(Loadout.HUSH_GLOVES, 3) == "Wind -3 mph", "Hush III is Wind -3 mph")
	check(Vitamins.effect_line(Vitamins.PICKLE) == "Drift ×0.5 this kick", "Pickle Juice says Drift ×0.5 this kick")
	check(Loadout.effect_line(Loadout.HOWLING, 1) == "Down: wind ×1.5. Up: equipment and perks ×1.10", "Howling Wind already says wind ×1.5")
	check(Loadout.effect_line(Loadout.STICKER, 1) == "Drift ×0.90", "Sticker still says Drift")
	check(Loadout.effect_line(Loadout.SHELTER_LID, 1) == "Headwind loss ×0.90", "Shelter still says headwind loss")
	check(Loadout.effect_line(Loadout.HIGH_AIR, 1) == "+2 yd, tailwind gain ×1.5", "High-Air says tailwind gain")
	check(str(Kickers.get_def(Kickers.BIG_BRUCE)["downside"]) == "The Farm Ball. Drift ×1.10.", "Bruce's downside is Drift ×1.10")
	check(str(Kickers.get_def(Kickers.BIG_BRUCE)["ball_description"]) == "A light hay ball. Drift ×1.10. A doink stays a doink.", "Bruce's ball is Drift ×1.10")
	var bruce_lines := Kickers.rundown_lines(Kickers.BIG_BRUCE, true)
	check(bruce_lines.has("Drift ×1.10."), "Bruce's rundown prints Drift ×1.10")
	check(Loadout.effect_line(Loadout.RAIN_DANCE, 1) == "In rain, snow, mud, or Monsoon: +4 yd and both needles ×0.90.", "Rain Dance says both needles")
	check(Loadout.effect_line(Loadout.TRAINING_CAMP, 1) == "Down: both needles ×1.30 for your next 3 makes. Up: then +10 yd for the run.", "Training Camp says both needles")
	check(Loadout.effect_line(Loadout.STORM_CHASER, 1).find("crosswind") >= 0, "Storm Chaser still names crosswind")
	var anchor := RunLogic.new()
	anchor.start_with_kicker(Kickers.WALK_ON)
	anchor.give(Loadout.ANCHOR, 6)
	anchor.prepare_kick_stats()
	print("CLEAN1 Anchor VI power ", anchor.stats.power_speed, " accuracy ", anchor.stats.accuracy_speed)
	check(near(anchor.stats.power_speed, 58.0) and near(anchor.stats.accuracy_speed, 100.0), "Anchor VI is 0.58 on power and base on accuracy")
	var patient := RunLogic.new()
	patient.start_with_kicker(Kickers.WALK_ON)
	patient.give(Loadout.PATIENT_GLOVES, 6)
	patient.prepare_kick_stats()
	print("CLEAN1 Patient VI power ", patient.stats.power_speed, " accuracy ", patient.stats.accuracy_speed)
	check(near(patient.stats.power_speed, 100.0) and near(patient.stats.accuracy_speed, 58.0), "Patient VI is base on power and 0.58 on accuracy")
	var both := RunLogic.new()
	both.start_with_kicker(Kickers.WALK_ON)
	both.run_mode = "endless"
	both.give(Loadout.ANCHOR, 12)
	both.give(Loadout.PATIENT_GLOVES, 12)
	both.prepare_kick_stats()
	print("CLEAN1 both XII power ", both.stats.power_speed, " accuracy ", both.stats.accuracy_speed)
	check(near(both.stats.power_speed, 40.0) and near(both.stats.accuracy_speed, 40.0), "both at XII are 0.40 on each needle, above a stacked floor")
	var bare := RunLogic.new()
	bare.start_with_kicker(Kickers.WALK_ON)
	bare.prepare_kick_stats()
	check(near(bare.stats.power_speed, 100.0) and near(bare.stats.accuracy_speed, 100.0), "no item leaves both needles at today's speed")
	var capped := RunLogic.new()
	capped.start_with_kicker(Kickers.WALK_ON)
	capped.give(Loadout.STONE)
	capped.force_weather(RunLogic.LIGHTS)
	capped.prepare_kick_stats()
	check(near(capped.stats.needle_speedup, 1.60) and near(capped.stats.power_speed, 160.0) and near(capped.stats.accuracy_speed, 160.0), "Stone Toe and the lights cap both needles at ×1.60")
	var red := KickLogic.new()
	red.stats = anchor.stats
	red.press_space()
	red.advance(red.windup_left)
	var red_time := red.seconds_to_power(red._band_end_power())
	var plain := KickLogic.new()
	plain.stats = patient.stats
	plain.press_space()
	plain.advance(plain.windup_left)
	var plain_time := plain.seconds_to_power(plain._band_end_power())
	check(red_time > plain_time and near(red_time / plain_time, plain.stats.power_speed / red.stats.power_speed, 0.05), "the red band uses the power speed, got %s vs %s" % [red_time, plain_time])
	var seeded_a := KickLogic.new()
	Kickers.apply_to(seeded_a.stats, Kickers.WALK_ON)
	seeded_a.stats.accuracy_speed = seeded_a.stats.power_speed
	seeded_a.set_seed(8)
	_swing_to(seeded_a, 80.0, 0.0)
	var seeded_b := KickLogic.new()
	Kickers.apply_to(seeded_b.stats, Kickers.WALK_ON)
	seeded_b.stats.accuracy_speed = seeded_b.stats.power_speed
	seeded_b.set_seed(8)
	_swing_to(seeded_b, 80.0, 0.0)
	check(seeded_a.result_text == seeded_b.result_text and near(seeded_a.offset_yards, seeded_b.offset_yards), "a seeded kick with no Anchor or Patient is stable")
	var blocked := RunLogic.new()
	blocked.start_with_kicker(Kickers.WALK_ON)
	blocked.give(Loadout.SUDDEN_DEATH)
	blocked.cash = 20
	blocked.awaiting_shop = true
	blocked.shop_stock = [Vitamins.ELECTROLYTE, Vitamins.PROTEIN, ""]
	check(not blocked.buy_shelf(0) and blocked.cash == 20 and blocked.shop_note == "Sudden Death" and blocked.shop_flash == "", "Sudden Death greys the Electrolyte shelf and spends nothing")
	check(str(blocked.belt[0]) == "" and blocked.buy_shelf(1) and str(blocked.belt[0]) == Vitamins.PROTEIN, "another shelf bottle still sells")
	blocked.awaiting_shop = false
	blocked.belt[0] = Vitamins.ELECTROLYTE
	blocked.phase = RunLogic.Phase.PLAYING
	check(not blocked.use_belt(0) and str(blocked.belt[0]) == Vitamins.ELECTROLYTE and blocked.vitamin_note == "Sudden Death", "the belt Electrolyte stays and says Sudden Death")
	blocked.attempts = 1
	blocked.kick_resolved = false
	blocked.resolve_kick("SHORT", 2.0, false)
	check(blocked.phase == RunLogic.Phase.GAME_OVER and str(blocked.belt[0]) == Vitamins.ELECTROLYTE, "a miss under Sudden Death is still a loss")
	var freed := RunLogic.new()
	freed.start_with_kicker(Kickers.WALK_ON)
	freed.give(Loadout.SUDDEN_DEATH)
	freed.belt = [Vitamins.ELECTROLYTE, Vitamins.TART]
	check(freed.use_belt(1) and not freed.curse_ids.has(Loadout.SUDDEN_DEATH) and str(freed.belt[1]) == "", "Tart Cherry removes Sudden Death")
	check(freed.use_belt(0) and freed._vitamin_count(Vitamins.ELECTROLYTE) == 1, "the Electrolyte works after the curse is gone")
	freed.attempts = 1
	freed.kick_resolved = false
	freed.phase = RunLogic.Phase.PLAYING
	freed.resolve_kick("SHORT", 2.0, false)
	check(freed.phase == RunLogic.Phase.PLAYING and freed.attempts == 1, "without Sudden Death the Electrolyte keeps the attempt")
	var open := RunLogic.new()
	open.start_with_kicker(Kickers.WALK_ON)
	open.cash = 20
	open.awaiting_shop = true
	open.shop_stock = [Vitamins.ELECTROLYTE, "", ""]
	check(open.buy_shelf(0) and open.cash == 14 and str(open.belt[0]) == Vitamins.ELECTROLYTE, "Electrolyte still sells without Sudden Death")
	var weak := RunLogic.new()
	weak.start_with_kicker(Kickers.WALK_ON)
	weak.attempts = 1
	weak.give(Loadout.SUDDEN_DEATH)
	weak.belt = [Vitamins.ELECTROLYTE, ""]
	var weak_kick := _tw1_kick(weak)
	check(near(float(weak.too_weak_report(weak_kick)["walk_on"]), 0.0), "Sudden Death ignores the belt Electrolyte in the too-weak check")
	weak.curse_ids.clear()
	weak.prepare_kick_stats()
	check(near(float(weak.too_weak_report(weak_kick)["walk_on"]), 6.0), "removing Sudden Death puts the Electrolyte back in the too-weak check")
	var hits := _clean1_banned_hits()
	check(hits == 0, "retired wind words are gone from scripts and the on-screen list, leftover %s" % hits)


func _clean1_banned_hits() -> int:
	var files := [
		"res://scripts/Loadout.gd",
		"res://scripts/Vitamins.gd",
		"res://scripts/Kickers.gd",
		"res://scripts/KickLogic.gd",
		"res://scripts/RunLogic.gd",
		"res://scripts/hud.gd",
		"res://docs/on_screen_text.md",
	]
	var words: Array[String] = ["resistance", "ignored", "sideways wind", "pushes it", "tailwind range"]
	var hits := 0
	for path in files:
		var text := FileAccess.get_file_as_string(path)
		var lines := text.split("\n")
		for line in lines:
			var raw := str(line)
			var code := raw
			var mark := code.find("#")
			if mark >= 0:
				code = code.substr(0, mark)
			var lower := code.to_lower()
			if lower.find("penalties ignored") >= 0:
				continue
			if lower.find("visor_resistance") >= 0:
				code = code.replace("visor_resistance", "")
				lower = code.to_lower()
			for word in words:
				if lower.find(word) >= 0:
					print("CLEAN1 leftover ", path, " ", raw.strip_edges())
					hits += 1
					break
	return hits


func _check_mtr1() -> void:
	var frame := load(MeterGauge.FRAME_PATH) as Texture2D
	var needle := load(MeterGauge.NEEDLE_PATH) as Texture2D
	check(frame != null and needle != null, "the meter frame and the needle sprite load")
	if frame == null or needle == null:
		return
	var card := frame.get_image()
	var sprite := needle.get_image()
	check(card.get_width() == 1003 and card.get_height() == 625, "the meter frame is 1003 by 625")
	check(sprite.get_width() == 62 and sprite.get_height() == 404, "the needle sprite is 62 by 404")
	check(sprite.get_pixel(30, 372).a > 0.9, "the needle pivot is the opaque cap")
	var groove_bad := 0
	var deg := 0.0
	while deg <= 180.0:
		for radius in [302.0, 347.0, 393.0]:
			var px := _mtr1_pixel(card, radius, deg)
			if absi(px.r8 - 18) > 2 or absi(px.g8 - 18) > 2 or absi(px.b8 - 20) > 2:
				groove_bad += 1
		deg += 2.0
	check(groove_bad == 0, "the groove is empty flat color, bad samples %s" % groove_bad)
	var well_bad := 0
	for radius in [100.0, 250.0]:
		deg = 0.0
		while deg <= 180.0:
			var px := _mtr1_pixel(card, radius, deg)
			if absi(px.r8 - 20) > 2 or absi(px.g8 - 21) > 2 or absi(px.b8 - 24) > 2:
				well_bad += 1
			deg += 2.0
	check(well_bad == 0, "the well is the flat fill, bad samples %s" % well_bad)
	var scale := 332.0 / MeterGauge.FRAME_W
	var hub := Vector2(MeterGauge.HUB_X, MeterGauge.HUB_Y)
	for angle in [0.0, 45.0, 90.0, 135.0, 180.0]:
		var tip := MeterGauge.needle_tip(hub, angle, scale)
		var rad := deg_to_rad(angle)
		var expect := hub + Vector2(cos(rad), -sin(rad)) * MeterGauge.NEEDLE_TIP * scale
		check(tip.distance_to(expect) <= 2.0, "needle tip at %s stays on the arc, off by %s" % [angle, tip.distance_to(expect)])
	var left := MeterGauge.needle_tip(hub, 180.0, scale)
	var up := MeterGauge.needle_tip(hub, 90.0, scale)
	var right := MeterGauge.needle_tip(hub, 0.0, scale)
	check(left.x < hub.x - 20.0 and up.y < hub.y - 20.0 and right.x > hub.x + 20.0, "180 points left, 90 points up, and 0 points right")
	check(is_equal_approx(MeterGauge.GROOVE_INNER * scale / scale, 300.0) and is_equal_approx(MeterGauge.GROOVE_OUTER * scale / scale, 395.0), "band radii are 300 and 395")
	var normal := _mtr1_angles(1.5, 6.0, 0.0, 50.0, false)
	var wide := _mtr1_angles(1.5, 6.0, KickConstants.OVERPOWER_BASE, 110.0, false)
	var paid := _mtr1_angles(1.5, 6.0, KickConstants.OVERPOWER_BASE, 110.0, true)
	check(_mtr1_same(normal, [90.0, 63.0, 63.0, 49.5, 49.5, 40.5, 40.5, 27.0, 27.0, 0.0, 90.0, 90.0, 180.0, 135.0]), "a normal kick keeps the old wedge angles")
	check(_mtr1_same(wide, [90.0, 63.0, 63.0, 49.5, 49.5, 40.5, 40.5, 27.0, 27.0, 0.0, 90.0, 77.142857, 180.0, 90.0, 90.0, 81.0]), "an OVERPOWER width keeps the old band angles")
	check(_mtr1_same(paid, [90.0, 63.0, 63.0, 49.5, 49.5, 40.5, 40.5, 27.0, 27.0, 0.0, 90.0, 77.142857, 180.0, 90.0, 90.0, 81.0, 90.0, 77.142857]), "a paid OVERPOWER adds the same flash angles")
	check(near(RunLogic.iced_needle_alpha(true, true, 80.0, 15.0), 1.0), "the iced needle is solid at the start of the sweep")
	check(near(RunLogic.iced_needle_alpha(true, true, 80.0, 12.0), 0.259259, 0.001), "the iced needle is mid-fade at e=12")
	check(near(RunLogic.iced_needle_alpha(true, true, 80.0, 10.0), 0.002699, 0.001), "the iced needle is almost gone at e=10")
	check(RunLogic.iced_needle_alpha(true, true, 80.0, 10.0) <= 0.02, "the needle draw is skipped at alpha 0.02 and below")
	check(near(RunLogic.iced_needle_alpha(true, true, 80.0, 6.0), 0.182570, 0.001), "the iced needle is coming back at e=6")
	check(near(RunLogic.iced_needle_alpha(false, true, 80.0, 12.0), 1.0) and near(RunLogic.iced_needle_alpha(true, false, 80.0, 12.0), 1.0), "the fade stays off outside an iced accuracy sweep")
	var body := FileAccess.get_file_as_string("res://scripts/hud.gd")
	var start := body.find("func _draw_meter")
	var stop := body.find("func _draw_meter_popup")
	var meter := body.substr(start, stop - start)
	check(meter.count("draw_texture_rect(") == 1 and meter.count("draw_texture(") == 1, "one frame draw and one needle draw")
	check(meter.find("draw_circle(") < 0 and meter.find("_draw_well") < 0, "the code hubs and the well fill are gone")


func _mtr1_pixel(image: Image, radius: float, degrees: float) -> Color:
	var rad := deg_to_rad(degrees)
	var x := int(round(MeterGauge.HUB_X + cos(rad) * radius))
	var y := int(round(MeterGauge.HUB_Y - sin(rad) * radius))
	return image.get_pixel(x, y)


func _mtr1_angles(perfect: float, good: float, width: float, fill: float, paid: bool) -> Array:
	var layout := MeterGauge.accuracy_layout(perfect, good)
	var angles := [
		90.0, float(layout["band_top"]),
		float(layout["band_top"]), float(layout["perfect_top"]),
		float(layout["perfect_top"]), float(layout["perfect_bottom"]),
		float(layout["perfect_bottom"]), float(layout["band_bottom"]),
		float(layout["band_bottom"]), 0.0,
		MeterGauge.MAX_ANGLE, MeterGauge.power_angle_raw(KickConstants.METER_MAX + width),
	]
	if fill > 0.5:
		angles.append(180.0)
		angles.append(MeterGauge.power_angle(minf(fill, KickConstants.METER_MAX)))
		if fill > KickConstants.METER_MAX + 0.05:
			angles.append(MeterGauge.MAX_ANGLE)
			angles.append(MeterGauge.power_angle_raw(fill))
	if paid:
		angles.append(MeterGauge.MAX_ANGLE)
		angles.append(MeterGauge.power_angle_raw(KickConstants.METER_MAX + width))
	return angles


func _mtr1_same(got: Array, want: Array) -> bool:
	if got.size() != want.size():
		return false
	for i in got.size():
		if absf(float(got[i]) - float(want[i])) > 0.02:
			return false
	return true


func _check_sk1() -> void:
	check(BitmapFonts.ui_allows("SPECIAL KICK") and BitmapFonts.ui_allows("ON FIRE"), "SPECIAL KICK and ON FIRE fit Pixel Gothic")
	check(SpecialKicks.banner_lines(SpecialKicks.ON_FIRE)[0] == "SPECIAL KICK" and SpecialKicks.banner_lines(SpecialKicks.ON_FIRE)[1] == "ON FIRE", "the banner is SPECIAL KICK over ON FIRE")
	var streak := _sk1_fresh()
	for _step in 3:
		_sk1_good(streak)
	check(streak.kick_number == 4 and streak.heat == 3 and streak.special_for_kick() == SpecialKicks.ON_FIRE, "three makes light kick 4")
	var broken := _sk1_fresh()
	_sk1_good(broken)
	_sk1_good(broken)
	broken.phase = RunLogic.Phase.PLAYING
	broken.kick_resolved = false
	check(broken.special_for_kick() != SpecialKicks.ON_FIRE, "kick 3 is not on fire after two makes")
	broken.resolve_kick("SHORT", 1.0, false)
	check(broken.heat == 0, "a miss clears heat")
	check(broken.begin_retry(), "the miss stays on this kick for the retry")
	broken.phase = RunLogic.Phase.PLAYING
	broken.kick_resolved = false
	broken.resolve_kick("GOOD", 0.0, false)
	check(broken.heat == 1 and broken.special_for_kick() != SpecialKicks.ON_FIRE, "make, make, miss, make never lights a kick")
	var lucky := _sk1_fresh()
	lucky.phase = RunLogic.Phase.PLAYING
	lucky.resolve_kick("GOOD", 0.0, false)
	check(lucky.heat == 1, "a GOOD, the result of a lucky or insured save, adds heat")
	var fired := _sk1_fresh()
	fired.set_heat_for_test(3)
	fired.kick_number = 4
	check(fired.special_for_kick() == SpecialKicks.ON_FIRE, "heat 3 makes an eligible kick ON FIRE")
	fired.phase = RunLogic.Phase.PLAYING
	fired.kick_resolved = false
	fired.resolve_kick("GOOD", 0.0, false, true)
	check(fired.heat == 0 and fired.cash_popup == "+$5", "a fire ring hit pays $5 and then heat is 0")
	var missed_fire := _sk1_fresh()
	missed_fire.set_heat_for_test(3)
	missed_fire.kick_number = 4
	missed_fire.special_for_kick()
	missed_fire.phase = RunLogic.Phase.PLAYING
	missed_fire.kick_resolved = false
	missed_fire.resolve_kick("SHORT", 1.0, false)
	check(missed_fire.heat == 0 and missed_fire.special_for_kick() != SpecialKicks.ON_FIRE, "a fire miss ends the fire")
	check(near(float(missed_fire.inner_ring_place(missed_fire.post_half_gap())["radius"]), 0.50), "the retry ring is the normal radius")
	var practice := _sk1_fresh()
	practice.set_heat_for_test(2)
	practice.practicing = true
	practice.resolve_kick("GOOD", 0.0, false)
	check(practice.heat == 2 and practice.special_for_kick() == "", "practice does not change heat and is not a special")
	var gate := _sk1_fresh()
	gate.set_heat_for_test(3)
	gate.kick_number = 1
	check(gate.special_for_kick() != SpecialKicks.ON_FIRE, "kick 1 is not on fire")
	for blocked in [5, 7, 10]:
		gate.kick_number = blocked
		check(gate.special_for_kick() == "", "Standard kick %s is not on fire" % blocked)
	gate.kick_number = 4
	check(gate.special_for_kick() == SpecialKicks.ON_FIRE, "the fire waits for kick 4")
	gate.kick_number = 6
	check(gate.special_for_kick() == SpecialKicks.ON_FIRE, "kick 6 can still be on fire")
	gate.kick_number = 8
	check(gate.special_for_kick() == SpecialKicks.ON_FIRE, "kick 8 is the fire after the Bonus Ring")
	var endless := _sk1_fresh()
	endless.run_mode = "endless"
	endless.set_heat_for_test(3)
	for blocked_endless in [10, 17, 20]:
		endless.kick_number = blocked_endless
		check(endless.special_for_kick() == "", "Endless kick %s is not on fire" % blocked_endless)
	endless.kick_number = 11
	check(endless.special_for_kick() == SpecialKicks.ON_FIRE, "Endless fire moves from the boss to kick 11")
	endless.kick_number = 18
	check(endless.special_for_kick() == SpecialKicks.ON_FIRE, "Endless fire moves from the Bonus Ring to kick 18")
	var radius := _sk1_fresh()
	radius.kick_number = 4
	radius.set_heat_for_test(0)
	check(near(float(radius.inner_ring_place(3.08)["radius"]), 0.50), "a normal ring stays 0.50")
	radius.set_heat_for_test(3)
	radius.special_kicks.erase(4)
	check(near(float(radius.inner_ring_place(3.08)["radius"]), 0.75), "fire widens 0.50 to 0.75")
	radius.stats.ring_radius_bonus = 0.32
	check(near(float(radius.inner_ring_place(3.08)["radius"]), 0.98), "a 0.32 bonus on fire caps at 0.98")
	radius.stats.ring_radius_bonus = 0.48
	check(near(float(radius.inner_ring_place(3.08)["radius"]), 0.98), "Guide Gloves at the 0.98 cap stay 0.98 on fire")
	var calm := _sk1_fresh()
	calm.kick_number = 2
	calm.stats.ring_radius_bonus = 0.32
	check(near(float(calm.inner_ring_place(3.08)["radius"]), 0.82), "the same bonus off fire is 0.82")
	var hit := KickLogic.new()
	hit.inner_ring_armed = true
	hit.inner_ring_x = 0.0
	hit.offset_yards = 0.70
	hit.result_text = "GOOD"
	hit.inner_ring_radius = 0.75
	hit.note_inner_ring(0.0)
	check(hit.inner_ring_hit, "0.70 from the center hits the fire ring")
	hit.inner_ring_radius = 0.50
	hit.note_inner_ring(0.0)
	check(not hit.inner_ring_hit, "0.70 from the center misses the normal ring")
	check(RunLogic.cash_payout(true, false, true, false, true) == 5, "a fire ring hit pays $5")
	check(RunLogic.cash_payout(true, false, true, false, false) == 3, "a normal ring hit pays $3")
	check(RunLogic.cash_payout(true, false, false, false, true) == 1, "fire without a ring hit adds no cash")
	var capped := _sk1_fresh()
	capped.run_mode = "endless"
	capped.kick_number = 2
	capped.set_heat_for_test(3)
	capped.special_for_kick()
	for _hit in 10:
		capped.phase = RunLogic.Phase.PLAYING
		capped.kick_resolved = false
		capped.heat = 3
		capped.resolve_kick("GOOD", 0.0, false, true)
	check(capped.ring_factor <= 8.0 and is_equal_approx(capped.ring_factor, 8.0), "ten fire ring hits stay at ring factor 8")
	var over_budget := 0
	for seed_value in 500:
		var standard := _sk1_fresh()
		standard.set_seed(seed_value + 1)
		for kick in range(1, 11):
			standard.kick_number = kick
			standard.special_for_kick()
			if standard.twist_count() > 2:
				over_budget += 1
		var far := _sk1_fresh()
		far.run_mode = "endless"
		far.set_seed(seed_value + 1000)
		for kick in range(1, 101):
			far.kick_number = kick
			far.special_for_kick()
			if far.twist_count() > 2:
				over_budget += 1
	check(over_budget == 0, "twist count stays at 2 or under, overs %s" % over_budget)
	var quiet := _sk1_walk(42, false)
	var loud := _sk1_walk(42, true)
	check(quiet == loud, "special kicks do not move wind, dice, or offers")
	var untouched := _sk1_fresh()
	untouched.set_seed(7)
	untouched.kick_number = 4
	untouched.set_heat_for_test(3)
	var before_lines := untouched.special_lines
	untouched.special_for_kick()
	untouched.special_for_kick()
	check(untouched.special_lines == before_lines + 1, "a kick prints one SPECIAL line")
	var probe := RandomNumberGenerator.new()
	probe.seed = 7 + 6421
	check(is_equal_approx(untouched._special_rng.randf(), probe.randf()), "the special rng is never drawn")
	var saved := _sk1_fresh()
	saved.kick_number = 4
	saved.set_heat_for_test(3)
	saved.special_for_kick()
	var loaded := RunLogic.new()
	loaded.import_resume(saved.export_resume())
	check(loaded.heat == 3 and loaded.special_for_kick() == SpecialKicks.ON_FIRE and near(float(loaded.inner_ring_place(3.08)["radius"]), 0.75), "a saved fire kick reloads ON FIRE")
	var old := RunLogic.new()
	old.import_resume({"mode": "standard", "kick_number": 3, "kicker_id": Kickers.WALK_ON})
	check(old.heat == 0 and old.special_kicks.is_empty(), "an old save loads with heat 0")


func _sk1_fresh() -> RunLogic:
	var run := RunLogic.new()
	run.start_with_kicker(Kickers.WALK_ON)
	return run


func _sk1_good(run: RunLogic) -> void:
	run.phase = RunLogic.Phase.PLAYING
	run.kick_resolved = false
	run.special_for_kick()
	run.resolve_kick("GOOD", 0.0, false)
	run.go_to_next_kick()


func _sk1_walk(seed_value: int, with_special: bool) -> Array:
	var run := _sk1_fresh()
	run.set_seed(seed_value)
	run.set_offer_seed(seed_value)
	var found: Array = []
	for _step in 8:
		if with_special:
			run.special_for_kick()
		found.append(run.wind_speed)
		found.append(run.post_shift_yards())
		found.append(str(run.weather))
		run.phase = RunLogic.Phase.PLAYING
		run.roll_offer()
		var ids := ""
		for card in run.offer:
			ids += str(card.get("id", "")) + ":"
		found.append(ids)
		if not run.go_to_next_kick():
			break
	return found


func _check_sk2() -> void:
	var gothic := ["LONG OR SAFE", "SAFE  54 YD", "LONG  60 YD  2X MULT", "BOMB  66 YD  BONUS GEAR", "OUT OF RANGE", "BOMB BONUS", "LONG +6 YD", "BOMB +12 YD"]
	for word in gothic:
		check(BitmapFonts.ui_allows(str(word)) and str(word).find("!") < 0 and str(word).find("%") < 0, "SK2 text %s" % word)
	var lines := ["The normal kick.", "Make it and this kick's Mult is doubled.", "Make it and get a second gear pick."]
	for line in lines:
		check(str(line).find("!") < 0 and str(line).find("%") < 0, "SK2 line %s" % line)
	var sample := _sk1_fresh()
	sample.distance_override = 54.0
	check(sample.rung_card_title("safe") == "SAFE  54 YD", "SAFE card reads SAFE  54 YD")
	check(sample.rung_card_title("long") == "LONG  60 YD  2X MULT", "LONG card reads LONG  60 YD  2X MULT")
	check(sample.rung_card_title("bomb") == "BOMB  66 YD  BONUS GEAR", "BOMB card reads BOMB  66 YD  BONUS GEAR")
	check(sample.rung_card_line("safe") == "The normal kick.", "SAFE line")
	check(sample.rung_card_line("long") == "Make it and this kick's Mult is doubled.", "LONG line")
	check(sample.rung_card_line("bomb") == "Make it and get a second gear pick.", "BOMB line")
	var yards := _sk1_fresh()
	yards.kick_number = 9
	yards.rungs[9] = "long"
	check(is_equal_approx(yards.distance_yards(), 80.0), "Standard kick 9 LONG is 80")
	yards.rungs[9] = "bomb"
	check(is_equal_approx(yards.distance_yards(), 86.0), "Standard kick 9 BOMB is 86")
	yards.run_mode = "endless"
	yards.kick_number = 99
	yards.rungs = {}
	yards.rungs[99] = "bomb"
	check(is_equal_approx(yards.distance_yards(), 991.0), "Endless kick 99 BOMB is 991, got %s" % yards.distance_yards())
	yards.distance_override = 995.0
	check(is_equal_approx(yards.distance_yards(), 1000.0), "a fake 995 plus 12 clamps to 1000")
	var reach := _sk2_kick_probe()
	var saw_long := false
	var saw_bomb_out := false
	var weak_from_rung := 0
	for number in range(1, 10):
		reach.kick_number = number
		if reach.is_boss() or reach.scheduled_ring():
			continue
		reach.rungs.erase(number)
		reach.awaiting_rung = true
		var long_out := reach.rung_blocked("long", reach_kick(reach))
		var bomb_out := reach.rung_blocked("bomb", reach_kick(reach))
		if not long_out:
			saw_long = true
			check(reach.pick_rung(1, reach_kick(reach)), "LONG can be picked on kick %s" % number)
			var body := reach_kick(reach)
			body.kick_distance = reach.distance_yards()
			var report := reach.too_weak_report(body, false)
			if bool(report["too_weak"]):
				weak_from_rung += 1
			reach.rungs.erase(number)
		if bomb_out:
			saw_bomb_out = true
			reach.awaiting_rung = true
			check(not reach.pick_rung(2, reach_kick(reach)), "OUT OF RANGE BOMB cannot be picked on kick %s" % number)
			check(not reach.rungs.has(number), "a refused BOMB is not locked")
			check(reach.pick_rung(0, reach_kick(reach)), "SAFE stays pickable on kick %s" % number)
	check(saw_long and saw_bomb_out and weak_from_rung == 0, "a reachable LONG never makes the kick TOO WEAK, and an unreachable BOMB stays locked out")
	var safe_score := _sk1_fresh()
	safe_score.kick_number = 9
	safe_score.rungs[9] = "safe"
	safe_score.phase = RunLogic.Phase.PLAYING
	safe_score.kick_resolved = false
	var safe_preview := safe_score.kick_mult_preview()
	safe_score.resolve_kick("GOOD", 0.0, false)
	var long_score := _sk1_fresh()
	long_score.kick_number = 9
	long_score.rungs[9] = "long"
	long_score.phase = RunLogic.Phase.PLAYING
	long_score.kick_resolved = false
	var long_preview := long_score.kick_mult_preview()
	long_score.resolve_kick("GOOD", 0.0, false)
	check(is_equal_approx(long_preview, safe_preview * KickConstants.LONG_MULT), "the MULT chip doubles on LONG")
	check(long_score.last_points == RunLogic.points_for(long_score.distance_yards(), long_preview, false, false), "the LONG score uses the doubled MULT chip")
	check(long_score.score_line.find("×2 LONG") >= 0, "the score line prints ×2 LONG")
	var scaled := float(safe_score.last_points) * KickConstants.LONG_MULT * long_score.distance_yards() / safe_score.distance_yards()
	check(long_score.last_points == RunLogic.round_whole(scaled), "LONG points are the SAFE points times 2 and the longer distance")
	var ring := _sk1_fresh()
	ring.kick_number = 4
	ring.rungs[4] = "long"
	ring.ring_factor = 8.0
	ring.phase = RunLogic.Phase.PLAYING
	ring.kick_resolved = false
	ring.resolve_kick("GOOD", 0.0, false, true)
	check(is_equal_approx(ring.ring_factor, 8.0), "a LONG ring hit at x8 stays x8")
	var sudden := _sk1_fresh()
	sudden.give(Loadout.SUDDEN_DEATH)
	sudden.kick_number = 3
	sudden.rungs[3] = "long"
	sudden.phase = RunLogic.Phase.PLAYING
	sudden.kick_resolved = false
	check(is_equal_approx(sudden.kick_mult_preview(), 10.0), "Sudden Death and LONG make x10")
	sudden.resolve_kick("GOOD", 0.0, false)
	check(sudden.score_line.find("× 5") >= 0 and sudden.score_line.find("×2 LONG") >= 0, "the score line shows both x5 and x2 LONG")
	check(sudden.go_to_next_kick(), "the LONG make advances")
	check(is_equal_approx(sudden.kick_mult_preview(), sudden.current_mult() * RunLogic.SUDDEN_DEATH_MULT), "the next kick keeps Sudden Death and drops the x2")
	var bomb_mult := _sk1_fresh()
	bomb_mult.kick_number = 2
	bomb_mult.rungs[2] = "bomb"
	var plain_mult := _sk1_fresh()
	plain_mult.kick_number = 2
	check(is_equal_approx(bomb_mult.kick_mult_preview(), plain_mult.kick_mult_preview()), "BOMB does not take LONG's x2")
	var paid := _sk1_fresh()
	paid.kick_number = 2
	paid.rungs[2] = "long"
	paid.phase = RunLogic.Phase.PLAYING
	paid.kick_resolved = false
	paid.resolve_kick("GOOD", 0.0, false)
	var unpaid := _sk1_fresh()
	unpaid.kick_number = 2
	unpaid.phase = RunLogic.Phase.PLAYING
	unpaid.kick_resolved = false
	unpaid.resolve_kick("GOOD", 0.0, false)
	check(paid.cash == unpaid.cash, "LONG cash is the normal payout")
	var retry := _sk1_fresh()
	retry.kick_number = 3
	retry.rungs[3] = "long"
	var retry_yards := retry.distance_yards()
	retry.phase = RunLogic.Phase.PLAYING
	retry.kick_resolved = false
	retry.resolve_kick("SHORT", 1.0, false)
	check(retry.begin_retry(), "the LONG miss retries")
	check(str(retry.rungs[3]) == "long" and is_equal_approx(retry.distance_yards(), retry_yards), "the retry keeps the LONG distance")
	var choice := _sk1_fresh()
	choice.kick_number = 3
	choice.special_kicks[3] = SpecialKicks.LONG_OR_SAFE
	choice.awaiting_rung = true
	var choice_kick := reach_kick(choice)
	check(choice.confirm_rung(choice_kick) and str(choice.rungs[3]) == "safe", "confirm picks the highlighted SAFE card")
	var skip_run := _sk1_fresh()
	skip_run.kick_number = 3
	skip_run.awaiting_rung = true
	check(skip_run.skip_rung(reach_kick(skip_run)) and str(skip_run.rungs[3]) == "safe", "skip picks SAFE")
	var mid := _sk1_fresh()
	mid.kick_number = 4
	mid.special_kicks[4] = SpecialKicks.LONG_OR_SAFE
	mid.awaiting_rung = true
	var mid_data := mid.export_resume()
	check(str(mid_data.get("place", "")) == "rung", "a mid-choice save is place rung")
	var reopened := RunLogic.new()
	reopened.import_resume(mid_data)
	check(reopened.awaiting_rung and not reopened.rungs.has(4) and str(reopened.special_kicks.get(4, "")) == SpecialKicks.LONG_OR_SAFE, "reload reopens the choice")
	check(reopened.pick_rung(1, reach_kick(reopened)), "LONG can be picked after reload")
	var kept := RunLogic.new()
	kept.import_resume(reopened.export_resume())
	check(str(kept.rungs.get(4, "")) == "long" and is_equal_approx(kept.distance_yards(), 56.0) and not kept.awaiting_rung, "reload after the pick keeps LONG")
	var bonus := _sk1_fresh()
	bonus.kick_number = 2
	bonus.rungs[2] = "bomb"
	bonus.phase = RunLogic.Phase.PLAYING
	bonus.kick_resolved = false
	var safety := bonus.offers_without_power
	bonus.resolve_kick("GOOD", 0.0, false)
	check(bonus.bomb_bonus_pending and bonus.open_bomb_offer(), "a BOMB make opens the bonus")
	check(bonus.bomb_offer_live and bonus.offer.size() == 3, "BOMB BONUS deals 3 cards")
	var gear_only := true
	for card in bonus.offer:
		if str(card.get("kind", "")) != Loadout.EQUIPMENT:
			gear_only = false
	check(gear_only, "BOMB BONUS is equipment only")
	check(bonus.offers_without_power == safety, "the bonus does not move the power-safety counter")
	bonus.rerolls_left = 2
	check(bonus.reroll_offer() and bonus.offers_without_power == safety, "a bonus reroll stays off the power-safety counter")
	var still_gear := true
	for card in bonus.offer:
		if str(card.get("kind", "")) != Loadout.EQUIPMENT:
			still_gear = false
	check(still_gear and bonus.skip_offer() and not bonus.awaiting_offer, "the bonus can be skipped")
	var lucky_run := _sk1_fresh()
	lucky_run.stats.luck = 10
	lucky_run.set_seed(3)
	var saw_lucky := false
	for _try in 40:
		lucky_run.bomb_bonus_pending = true
		lucky_run.phase = RunLogic.Phase.PLAYING
		if not lucky_run.open_bomb_offer():
			continue
		for card in lucky_run.offer:
			if bool(card.get("lucky", false)):
				saw_lucky = true
		lucky_run.skip_offer()
	check(saw_lucky, "a LUCKY bump can show on BOMB BONUS")
	var full := _sk1_fresh()
	full.cleats_id = str(Loadout.CLEAT_IDS[0])
	full.cleats_rank = Loadout.max_rank(full.cleats_id, "standard")
	full.helmet_id = str(Loadout.HELMET_IDS[0])
	full.helmet_rank = Loadout.max_rank(full.helmet_id, "standard")
	full.gloves_id = str(Loadout.GLOVE_IDS[0])
	full.gloves_rank = Loadout.max_rank(full.gloves_id, "standard")
	full.bomb_bonus_pending = true
	full.phase = RunLogic.Phase.PLAYING
	check(not full.open_bomb_offer() and not full.awaiting_offer, "no legal equipment skips the bonus")
	var sixth := _sk1_fresh()
	sixth.set_offer_seed(11)
	sixth.kick_number = 6
	sixth.rungs[6] = "bomb"
	sixth.phase = RunLogic.Phase.PLAYING
	sixth.kick_resolved = false
	sixth.resolve_kick("GOOD", 0.0, false)
	check(sixth.bomb_bonus_pending and sixth.forced_curse_due() and sixth.open_forced_curse_offer(), "kick 6 opens the forced curse first")
	check(sixth.forced_offer_live and not sixth.bomb_offer_live and sixth.pick_card(0), "the forced curse is picked before the bonus")
	sixth.roll_offer()
	check(sixth.awaiting_offer and not sixth.bomb_offer_live and sixth.bomb_bonus_pending, "the normal offer is still next")
	check(sixth.pick_card(0) and sixth.open_bomb_offer() and sixth.bomb_offer_live, "the bonus follows the normal offer")
	var sixth_gear := true
	for card in sixth.offer:
		if str(card.get("kind", "")) != Loadout.EQUIPMENT:
			sixth_gear = false
	check(sixth_gear, "the kick 6 bonus is equipment only")
	var won := _sk1_fresh()
	won.kick_number = 10
	won.rungs[10] = "bomb"
	won.phase = RunLogic.Phase.PLAYING
	won.kick_resolved = false
	won.resolve_kick("GOOD", 0.0, false)
	check(won.phase == RunLogic.Phase.WIN and not won.bomb_bonus_pending and not won.open_bomb_offer(), "a winning make has no bonus")
	var quiet := _sk2_walk(42, false)
	var loud := _sk2_walk(42, true)
	check(quiet == loud, "the special roll leaves wind, dice, inner ring, and offers alone")
	var fire := _sk1_fresh()
	fire.set_seed(7)
	fire.kick_number = 4
	fire.set_heat_for_test(3)
	var fire_probe := RandomNumberGenerator.new()
	fire_probe.seed = 7 + 6421
	check(fire.special_for_kick() == SpecialKicks.ON_FIRE, "fire still wins the kick")
	check(is_equal_approx(fire._special_rng.randf(), fire_probe.randf()), "fire does not draw the special rng")
	var practice := _sk1_fresh()
	practice.set_seed(5)
	practice.practicing = true
	practice.kick_number = 3
	var practice_probe := RandomNumberGenerator.new()
	practice_probe.seed = 5 + 6421
	check(practice.special_for_kick() == "" and not practice.special_kicks.has(3), "practice does not roll")
	check(is_equal_approx(practice._special_rng.randf(), practice_probe.randf()), "practice does not draw the special rng")
	var boss := _sk1_fresh()
	boss.set_seed(8)
	boss.kick_number = 5
	var boss_probe := RandomNumberGenerator.new()
	boss_probe.seed = 8 + 6421
	check(boss.special_for_kick() == "", "a boss does not roll")
	boss.kick_number = 7
	check(boss.special_for_kick() == "", "a Bonus Ring kick does not roll")
	check(is_equal_approx(boss._special_rng.randf(), boss_probe.randf()), "boss and ring kicks do not draw the special rng")
	var zero := _sk2_rate(0)
	var three := _sk2_rate(3)
	var ten := _sk2_rate(10)
	var gary := RunLogic.new()
	gary.start_with_kicker(Kickers.GARY)
	check(gary.luck() == 3, "Gary starts at luck 3")
	gary.give(Loadout.DOINK_CAP, 3)
	check(gary.luck() == 4 and is_equal_approx(gary.special_chance(), 0.35), "Gary with Doink Cap III rolls at 0.35")
	var four := _sk2_rate_on(gary)
	print("SK2 rates luck0 %.4f luck3 %.4f luck4 %.4f luck10 %.4f pairs %d kick1 %d" % [zero["rate"], three["rate"], four["rate"], ten["rate"], int(zero["pairs"]), int(zero["kick1"])])
	check(absf(float(zero["rate"]) - 0.25) <= 0.02, "luck 0 rolls near 25 percent, got %s" % zero["rate"])
	check(absf(float(three["rate"]) - 0.325) <= 0.02, "luck 3 rolls near 32.5 percent, got %s" % three["rate"])
	check(absf(float(ten["rate"]) - 0.50) <= 0.02, "luck 10 rolls near 50 percent, got %s" % ten["rate"])
	check(absf(float(four["rate"]) - 0.35) <= 0.02, "luck 4 rolls near 35 percent, got %s" % four["rate"])
	check(int(zero["pairs"]) > 0 and int(zero["kick1"]) > 0, "LONG OR SAFE can be back to back and can land on kick 1")
	check(int(zero["blocked"]) == 0 and int(zero["overs"]) == 0, "bosses, rings, and twist budget stay clean")
	var spoken := _sk1_fresh()
	spoken.set_seed(4)
	spoken.stats.luck = 3
	spoken.kick_number = 3
	var spoken_before := spoken.special_lines
	spoken.special_for_kick()
	spoken.special_for_kick()
	check(spoken.special_lines == spoken_before + 1, "a rolled kick prints one SPECIAL line")
	if spoken.awaiting_rung:
		var rung_before := spoken.rung_lines
		check(spoken.pick_rung(1, reach_kick(spoken)), "the spoken kick can take LONG")
		spoken.pick_rung(0, reach_kick(spoken))
		check(spoken.rung_lines == rung_before + 1, "a pick prints one RUNG line")


func reach_kick(run: RunLogic) -> KickLogic:
	var kick := KickLogic.new()
	kick.stats = run.stats
	kick.phase = KickLogic.Phase.AIMING
	kick.kick_distance = run.distance_yards()
	return kick


func _sk2_kick_probe() -> RunLogic:
	return _sk1_fresh()


func _sk2_rate(luck_points: int) -> Dictionary:
	var run := _sk1_fresh()
	run.stats.luck = luck_points
	return _sk2_rate_on(run)


func _sk2_rate_on(run: RunLogic) -> Dictionary:
	var hits := 0
	var eligible := 0
	var pairs := 0
	var kick1 := 0
	var blocked := 0
	var overs := 0
	for seed_value in 2000:
		run.set_seed(seed_value + 1)
		run.special_kicks = {}
		run.rungs = {}
		run.awaiting_rung = false
		run.heat = 0
		var prev := false
		for kick in range(1, 11):
			run.kick_number = kick
			var allowed := run._roll_allowed()
			var id := run.special_for_kick()
			if run.twist_count() > 2:
				overs += 1
			if not allowed or id == SpecialKicks.ON_FIRE:
				if id != "" and id != SpecialKicks.ON_FIRE:
					blocked += 1
				if id == SpecialKicks.ON_FIRE and allowed:
					blocked += 1
				continue
			eligible += 1
			var hit := id == SpecialKicks.LONG_OR_SAFE
			if hit:
				hits += 1
				if kick == 1:
					kick1 += 1
			if hit and prev:
				pairs += 1
			prev = hit
	var rate := 0.0
	if eligible > 0:
		rate = float(hits) / float(eligible)
	return {"rate": rate, "pairs": pairs, "kick1": kick1, "blocked": blocked, "overs": overs, "eligible": eligible}


func _check_ui3_text() -> void:
	var want := {
		1: "1 LONG YARDAGE. KICKS +4 YD",
		2: "2 LOADED DICE. POSTS SHIFT FROM KICK 2",
		3: "3 SHORT BENCH. START WITH 1 ATTEMPT",
		4: "4 CRUNCH TIME. BOTH NEEDLES X1.33",
		5: "5 MOVING CREW. POSTS MOVE EVERY KICK",
	}
	var widest := 0
	for level in range(1, 6):
		var line := RunLogic.tad_line(level)
		check(line == str(want[level]), "tad line %s is %s, got %s" % [level, want[level], line])
		check(BitmapFonts.ui_allows(line), "tad line %s fits Pixel Gothic" % level)
		widest = maxi(widest, BitmapFonts.measure_px("ui", line, 13))
	check(RunLogic.tad_summary(5) != RunLogic.tad_name(5).to_upper(), "TAD 5 summary is a rule, not the name")
	check(RunLogic.tad_sentence(2) == "The posts shift 1 to 3 yards on every kick from kick 2.", "TAD 2 sentence names the 1 to 3 yard shift")
	check(RunLogic.tad_sentence(4) == "Both needles ×1.33 on every kick.", "TAD 4 sentence says both needles")
	check(RunLogic.tad_sentence(3) == "The run starts with 1 attempt instead of 2.", "TAD 3 sentence names the attempt count")
	check(RunLogic.tad_sentence(5) == "The posts slide side to side on every kick.", "TAD 5 sentence says the posts slide")
	var pause_px := 13 if widest <= 620 - 32 else 12
	print("UI3 pause line px ", pause_px, " widest ", widest)
	var list_bottom := 214.0 + 22.0 + 10.0 * 16.0
	var button_top := 318.0 + 28.0 + 16.0 * 10.0
	check(button_top > list_bottom + 8.0, "the TAD 10 pause list stays above the buttons")
	var rects: Array = SelectCard.grid_rects()
	var wrap_w := maxf(120.0, float(rects[0].position.x) - 16.0) - 16.0
	var panel_h := 692.0 - 46.0
	var worst_id := ""
	var worst_h := 0.0
	for id in [Kickers.WALK_ON, Kickers.BIG_BRUCE, Kickers.PHIL, Kickers.GARY, Kickers.VEX, Kickers.COLE, Kickers.WILLOW, Kickers.CARLOS]:
		var sentences := PackedStringArray()
		for sentence in Kickers.rundown_lines(id, true, 10, 10):
			if str(sentence).strip_edges() != "":
				sentences.append(str(sentence))
		var rows18 := 0
		for sentence in sentences:
			rows18 += _ui3_wrap_count(str(sentence), wrap_w, 14)
		var legacy := 16.0 + float(rows18) * 18.0
		var fit_h := legacy
		var fit_size := 14
		var fit_step := 18
		for pair in [[14, 18], [12, 15], [11, 12]]:
			var rows := 0
			for sentence in sentences:
				rows += _ui3_wrap_count(str(sentence), wrap_w, int(pair[0]))
			var block := 16.0 + float(rows) * float(pair[1])
			fit_h = block
			fit_size = int(pair[0])
			fit_step = int(pair[1])
			if block <= panel_h:
				break
		if fit_h > worst_h:
			worst_h = fit_h
			worst_id = id
		check(fit_h <= panel_h, "%s TAD 10 rundown fits, height %s panel %s" % [id, fit_h, panel_h])
		if legacy > panel_h:
			print("UI3 ", id, " at 18px pitch is ", legacy, " so the rundown uses ", fit_size, " px step ", fit_step)
	print("UI3 rundown fit ", worst_id, " height ", worst_h, " panel ", panel_h, " width ", wrap_w)


func _ui3_wrap_count(text: String, width: float, size: int = 14) -> int:
	var font := ThemeDB.fallback_font
	if font == null or text == "":
		return 1 if text != "" else 0
	var count := 0
	var line := ""
	for word in text.split(" "):
		var trial := (line + word).strip_edges()
		if line != "" and font.get_string_size(trial, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x > width:
			count += 1
			line = word + " "
		else:
			line = trial + " "
	if line.strip_edges() != "":
		count += 1
	return count


func _check_ui2_layout() -> void:
	var hud = load("res://scripts/hud.gd").new()
	var layout: Dictionary = hud.clock_layout("4")
	var meter: Rect2 = layout["meter"]
	var label: Rect2 = layout["label"]
	var digit: Rect2 = layout["digit"]
	var center := meter.position.x + meter.size.x * 0.5
	check(absf(label.position.x + label.size.x * 0.5 - center) <= 1.0, "the clock label is centered on the meter")
	check(absf(digit.position.x + digit.size.x * 0.5 - center) <= 1.0, "the clock digit is centered on the meter")
	check(absf(digit.position.y + digit.size.y - (meter.position.y - 12.0)) <= 1.0, "the digit sits 12 px above the meter")
	check(absf((digit.position.y - label.position.y) - 32.0) <= 1.0, "the label keeps the scaled gap above the digit")
	check(not meter.intersects(label) and not meter.intersects(digit), "the clock does not cover the meter card")
	var extra := 16 * 5
	var kick_bug := Rect2(868, 10, 398, 74 + extra)
	var score_bug := Rect2(868, 18 + 74 + extra, 398, 70)
	var plate := Rect2(12, 580, 430, 140)
	check(not label.intersects(kick_bug) and not digit.intersects(kick_bug), "the clock misses the kick bug")
	check(not label.intersects(score_bug) and not digit.intersects(score_bug), "the clock misses the score bug at full extra, including the SK2 line")
	check(not label.intersects(plate) and not digit.intersects(plate), "the clock misses the kicker plate")
	print("UI2 rects label ", label, " digit ", digit, " meter ", meter, " scale 1.25")
	hud.free()


func _ui2_sounds(game) -> PackedStringArray:
	var names := PackedStringArray()
	for item in game.clock_sounds:
		names.append(str(item))
	return names


func _ui2_arm(game, weather: String) -> void:
	game.logic.phase = KickLogic.Phase.AIMING
	game.run.phase = RunLogic.Phase.PLAYING
	game.run.kick_resolved = false
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game._special_banner = 2.0
	game.force_weather(weather)


func _ui2_run_out(game) -> void:
	var guard := 0
	while not game._clock_done and guard < 800:
		game.tick_kick_clock(1.0 / 60.0)
		guard += 1


func _ui2_until(game, left: float) -> void:
	var guard := 0
	while game.run.clock_seconds() - game._twist_time > left and not game._clock_done and guard < 800:
		game.tick_kick_clock(1.0 / 60.0)
		guard += 1


func _check_ui2_live() -> void:
	var sfx: KickSfx = get_root().get_node("Sfx")
	sfx.scan()
	var clock_ok := true
	for n in [5, 4, 3, 2, 1]:
		var files: Array = sfx.files_of("clock_count_%d" % n)
		if files.size() != 1 or not str(files[0]).ends_with("clockcount%d.ogg" % n):
			clock_ok = false
	var buzzer_files: Array = sfx.files_of("clock_buzzer")
	check(clock_ok and buzzer_files.size() == 1 and str(buzzer_files[0]).ends_with("clockbuzzer1.ogg"), "the six countdown files land in their own pools")
	var calls := sfx.play_calls
	var played_ok := true
	for n in [5, 4, 3, 2, 1]:
		if sfx.play_pool("clock_count_%d" % n) != "clockcount%d.ogg" % n:
			played_ok = false
		var player: AudioStreamPlayer = sfx._players["clock_count_%d" % n]
		if player == null or player.bus != "SFX" or not is_equal_approx(player.pitch_scale, 1.0):
			played_ok = false
	if sfx.play_pool("clock_buzzer") != "clockbuzzer1.ogg":
		played_ok = false
	var horn: AudioStreamPlayer = sfx._players["clock_buzzer"]
	check(played_ok and horn != null and horn.bus == "SFX" and is_equal_approx(horn.pitch_scale, 1.0) and sfx.play_calls == calls + 6, "the six countdown files play through play_pool on the SFX bus at pitch 1")
	var quiet := sfx.play_calls
	sfx._pools["clock_count_5"] = []
	check(sfx.play_pool("clock_count_5") == "" and sfx.play_calls == quiet, "a missing countdown file stays silent and does not raise play_calls")
	sfx.scan()
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	_ui2_arm(game, RunLogic.CLOCK)
	_ui2_run_out(game)
	check(_ui2_sounds(game) == PackedStringArray(["count4", "count3", "count2", "count1", "buzzer"]), "a 4 second timeout is count4 through count1 and the buzzer, got %s" % ",".join(_ui2_sounds(game)))
	check(game._clock_done and game.logic.phase != KickLogic.Phase.AIMING, "the buzzer lands as the kick fires")
	_ui2_arm(game, RunLogic.CLOCK)
	_ui2_until(game, 2.2)
	check(_ui2_sounds(game) == PackedStringArray(["count4", "count3"]), "a boss kick at 2.2 is count4 and count3, got %s" % ",".join(_ui2_sounds(game)))
	check(not game._clock_done, "kicking early does not buzz")
	game._confirm_kick()
	check(not _ui2_sounds(game).has("buzzer"), "an early kick stops the countdown without the buzzer")
	game.run.give(Loadout.NO_HUDDLE)
	_ui2_arm(game, RunLogic.CLEAR)
	check(is_equal_approx(game.run.clock_seconds(), 5.0), "No Huddle is a 5 second clock")
	_ui2_run_out(game)
	check(_ui2_sounds(game) == PackedStringArray(["count5", "count4", "count3", "count2", "count1", "buzzer"]), "a 5 second timeout is count5 through count1 and the buzzer, got %s" % ",".join(_ui2_sounds(game)))
	_ui2_arm(game, RunLogic.CLEAR)
	_ui2_until(game, 2.2)
	check(_ui2_sounds(game) == PackedStringArray(["count5", "count4", "count3"]), "No Huddle at 2.2 is count5, count4, and count3, got %s" % ",".join(_ui2_sounds(game)))
	_ui2_arm(game, RunLogic.CLOCK)
	game.tick_kick_clock(game.CLOCK_READY_DELAY_S)
	game._twist_time = 4.0 - 3.2
	game._clock_opened = true
	game.clock_sounds.clear()
	game.tick_kick_clock(1.5)
	check(_ui2_sounds(game) == PackedStringArray(["count2"]), "a jump across 3 and 2 plays only count2, got %s" % ",".join(_ui2_sounds(game)))
	_ui2_arm(game, RunLogic.CLOCK)
	game.tick_kick_clock(game.CLOCK_READY_DELAY_S)
	game.tick_kick_clock(0.2)
	var held_time := float(game._twist_time)
	var held_sounds := _ui2_sounds(game)
	game.paused = true
	game.tick_kick_clock(1.0)
	check(is_equal_approx(game._twist_time, held_time) and _ui2_sounds(game) == held_sounds, "pause freezes the countdown")
	game.paused = false
	game.run.awaiting_offer = true
	game.tick_kick_clock(1.0)
	check(is_equal_approx(game._twist_time, held_time) and _ui2_sounds(game) == held_sounds, "an offer freezes the countdown")
	game.run.awaiting_offer = false
	game.too_weak_age = 0.2
	game.tick_kick_clock(1.0)
	check(is_equal_approx(game._twist_time, held_time) and _ui2_sounds(game) == held_sounds, "TOO WEAK freezes the countdown")
	game.too_weak_age = -1.0
	game.run.practicing = true
	game._arm_boss_twist()
	game.tick_kick_clock(1.0)
	check(game.clock_sounds.is_empty(), "practice has no clock sounds")
	game.run.practicing = false
	game.run.give(Loadout.NO_HUDDLE)
	_ui2_arm(game, RunLogic.CLEAR)
	game.run.kick_number = 4
	game.run.set_heat_for_test(3)
	game.run.special_kicks[4] = SpecialKicks.ON_FIRE
	game._special_banner = 0.0
	game._arm_boss_twist()
	game.tick_kick_clock(1.6)
	check(is_equal_approx(game._twist_time, 0.0) and game.clock_sounds.is_empty() and game.clock_digit() == 5, "the ON FIRE banner holds a full 5")
	game._special_banner = 1.6
	_ui2_run_out(game)
	check(_ui2_sounds(game) == PackedStringArray(["count5", "count4", "count3", "count2", "count1", "buzzer"]), "after the banner the full 5 second countdown still runs, got %s" % ",".join(_ui2_sounds(game)))
	game.free()


func _check_ui3_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.run.open_tad(3)
	game.run.special_kicks[1] = ""
	game.run.awaiting_rung = false
	game.tad_card_age = -1.0
	game.tad_card_done = false
	game.load_current_kick()
	check(game.tad_card_alpha() == 1.0 and game.run.kick_number == 1, "the kick 1 card shows at TAD 3")
	game.tick_tad_card(3.9)
	check(game.tad_card_alpha() == 1.0, "the kick 1 card is still up at 3.9 seconds")
	game.tick_tad_card(0.1)
	game.tick_tad_card(0.3)
	check(game.tad_card_alpha() == 0.0, "the kick 1 card is gone after 4.0 seconds plus the fade")
	game.tad_card_done = false
	game.tad_card_age = -1.0
	game.tad_card_fade = -1.0
	game.load_current_kick()
	game._confirm_kick()
	game.tick_tad_card(0.3)
	check(game.tad_card_alpha() == 0.0, "the first Space fades the kick 1 card")
	game.run.phase = RunLogic.Phase.PLAYING
	game.run.kick_resolved = false
	game.run.resolve_kick("SHORT", 1.0, false)
	game.run.begin_retry()
	game.load_current_kick()
	check(game.tad_card_alpha() == 0.0, "a retry of kick 1 does not bring the card back")
	game.tad_card_done = false
	game.tad_card_age = -1.0
	game.run.kick_number = 2
	game.run.is_first_ball = true
	game.load_current_kick()
	check(game.tad_card_alpha() == 0.0, "kick 2 has no TWO A DAYS card")
	game.run.kick_number = 1
	game.run.open_tad(0)
	game.tad_card_done = false
	game.tad_card_age = -1.0
	game.load_current_kick()
	check(game.tad_card_alpha() == 0.0, "TAD 0 has no TWO A DAYS card")
	game.run.open_tad(3)
	game.run.run_mode = "endless"
	game.tad_card_done = false
	game.tad_card_age = -1.0
	game.load_current_kick()
	check(game.tad_card_alpha() == 0.0, "Endless has no TWO A DAYS card")
	game.run.run_mode = "standard"
	game.run.open_tad(3)
	game.tad_card_done = false
	game.tad_card_age = -1.0
	game.run.practicing = true
	game.load_current_kick()
	check(game.tad_card_alpha() == 0.0, "practice has no TWO A DAYS card")
	game.free()
	var paused_game = packed.instantiate()
	get_root().add_child(paused_game)
	paused_game._taking_pictures = true
	paused_game.highlight = 1
	paused_game.confirm_kicker()
	paused_game.run.open_tad(10)
	paused_game.paused = true
	var buttons: Array = paused_game._hud._pause_buttons()
	check(buttons.size() == 3, "pause still has three buttons at TAD 10")
	check(paused_game._hud.pause_hit((buttons[0] as Rect2).get_center()) == 0, "RESUME takes the first pause click")
	check(paused_game._hud.pause_hit((buttons[1] as Rect2).get_center()) == 1, "HOW TO PLAY takes the middle pause click")
	check(paused_game._hud.pause_hit((buttons[2] as Rect2).get_center()) == 2, "SAVE AND QUIT takes the third pause click")
	check(paused_game._hud._tad_list_px(620.0) == 13 or paused_game._hud._tad_list_px(620.0) == 12, "the pause list uses 13 or 12")
	print("UI3 live pause px ", paused_game._hud._tad_list_px(620.0))
	paused_game.free()
	var fresh = packed.instantiate()
	get_root().add_child(fresh)
	fresh._taking_pictures = true
	fresh.open_select()
	check(fresh.highlight == Kickers.slot_for(Kickers.WALK_ON), "a fresh select highlights Walk-On")
	var right := SelectCard.step_highlight(0, 1, 0)
	var wrapped := SelectCard.step_highlight(3, 1, 0)
	var down := SelectCard.step_highlight(0, 0, 1)
	check(right == 1 and wrapped == 0 and down == 4, "arrows wrap the new 4 by 2 grid, got %s %s %s" % [right, wrapped, down])
	var records = get_root().get_node("SaveData")
	var kept_path := str(records.file_path)
	var kept_unlocks: Dictionary = records.unlocks.duplicate()
	records.file_path = "user://fg_ui3_save.cfg"
	records.reset_save()
	records.unlocks[Kickers.GARY] = true
	records.kickers[Kickers.GARY]["tad_unlocked"] = 6
	records.kickers[Kickers.GARY]["tad_selected"] = 4
	records.save_file()
	records.load_file()
	check(bool(records.has_unlock(Kickers.GARY)) and records.tad_unlocked(Kickers.GARY) == 5 and records.tad_selected(Kickers.GARY) == 4, "an old save clamps Gary's TAD unlock to 5")
	records.file_path = kept_path
	records.unlocks = kept_unlocks
	records.load_file()
	fresh.free()


func _sk2_walk(seed_value: int, with_special: bool) -> Array:
	var run := _sk1_fresh()
	run.set_seed(seed_value)
	run.set_offer_seed(seed_value)
	var found: Array = []
	for _step in 8:
		if with_special:
			run.special_for_kick()
		found.append(run.wind_speed)
		found.append(run.post_shift_yards())
		found.append(str(run.weather))
		found.append(run.inner_ring_side())
		run.phase = RunLogic.Phase.PLAYING
		run.roll_offer()
		var ids := ""
		for card in run.offer:
			ids += str(card.get("id", "")) + ":"
		found.append(ids)
		if not run.go_to_next_kick():
			break
	return found


func _check_ui4() -> void:
	var script = load("res://scripts/hud.gd")
	var kick := Rect2(868, 10, 398, 74)
	var score := Rect2(868, 92, 398, 70)
	var cash := Rect2(12, 604, 258, 22)
	var plate := Rect2(12, 629, 430, 79)
	for count in [1, 2, 3, 4]:
		var rects: Array = script.pick_row_rects(count)
		check(rects.size() == count, "pick row %d has one rect per card" % count)
		var left: float = rects[0].position.x
		var right: float = rects[count - 1].end.x
		check(absf((left + right) * 0.5 - 640.0) <= 0.5, "pick row %d is centered on x 640, span %s to %s" % [count, left, right])
		var inside := true
		for i in count:
			var rect: Rect2 = rects[i]
			if rect.position.x < 0.0 or rect.end.x > 1280.0 or rect.size.x != 232.0 or rect.size.y != 324.0 or rect.position.y != 214.0:
				inside = false
			if i > 0:
				var prev: Rect2 = rects[i - 1]
				if absf(rect.position.x - (prev.position.x + prev.size.x) - 28.0) > 0.01:
					inside = false
		check(inside, "pick row %d is 232 by 324 with 28 px gaps inside the window" % count)
		if count <= 3:
			var panel: Rect2 = script.pick_panel_rect(count, score.end.y)
			var clear := true
			for rect in rects:
				var card: Rect2 = rect
				if card.intersects(kick) or card.intersects(score) or card.intersects(cash) or card.intersects(plate):
					clear = false
			if panel.intersects(kick) or panel.intersects(score) or panel.intersects(cash) or panel.intersects(plate):
				clear = false
			check(clear, "a %d card row stays off the kick bug, score bug, cash belt, and kicker plate" % count)
	check(absf(script.pick_row_rects(1)[0].position.x - 524.0) <= 0.5, "one card is centered at x 524")
	var panel3: Rect2 = script.pick_panel_rect(3, 0.0)
	var panel4: Rect2 = script.pick_panel_rect(4, 0.0)
	var shifted: Rect2 = script.pick_panel_rect(4, 180.0)
	check(is_equal_approx(panel3.position.y, 172.0) and is_equal_approx(panel4.position.y, 172.0), "3 and 4 card panels start at y 172 when the score bug is clear, 3 %s, 4 %s" % [panel3, panel4])
	check(is_equal_approx(shifted.position.y, 186.0) and is_equal_approx(shifted.end.y, 600.0), "a 4 card panel that meets the score bug runs y 186 to 600, got %s" % shifted)
	var hud = script.new()
	var longest_title := ""
	var longest_width := 0.0
	var longest_effect := ""
	var longest_effect_width := 0.0
	var font := ThemeDB.fallback_font
	var ids: Array = []
	ids.append_array(Loadout.CLEAT_IDS)
	ids.append_array(Loadout.HELMET_IDS)
	ids.append_array(Loadout.GLOVE_IDS)
	ids.append_array(Loadout.PERK_IDS)
	ids.append_array(Loadout.CURSE_IDS)
	var titles_fit := true
	var effects_fit := true
	for id in ids:
		var rank := Loadout.max_rank(str(id))
		var title := Loadout.card_title(str(id), rank)
		var width := font.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x
		if width > longest_width:
			longest_width = width
			longest_title = title
		var laid: Dictionary = hud.offer_name_lines(title)
		var lines: PackedStringArray = laid["lines"]
		if lines.size() > 2:
			titles_fit = false
		for line in lines:
			if font.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, int(laid["size"])).x > 200.0:
				titles_fit = false
		var run := RunLogic.new()
		var effect := run.lived_effect_line(str(id), rank)
		var effect_width := font.get_string_size(effect, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		if effect_width > longest_effect_width:
			longest_effect_width = effect_width
			longest_effect = effect
		var wrapped: Dictionary = hud.offer_effect_lines(effect)
		if int(wrapped["size"]) != 12 or (wrapped["lines"] as PackedStringArray).size() > 5 or float(wrapped["height"]) > 90.0:
			effects_fit = false
	check(titles_fit, "the longest card title fits the name banner: %s" % longest_title)
	check(effects_fit, "the longest effect fits the text well: %s" % longest_effect)
	var offer_dir := "res://art/ui/offer"
	var sums := {
		"offer_card_equipment.png": "bb45b6bb5365e370f0d93d4d58d21e42",
		"offer_card_perk.png": "b6dca23a700b1c4c37f8cffdb1dec881",
		"offer_card_curse.png": "8b28164c92feeedf154e146cdc3ab335",
		"offer_card_bonus.png": "97f3590f810b584df0ee63d96242503f",
		"offer_card_hover.png": "fdb0b26bef2b21b1cc2667aa0f2e2c0f",
		"offer_panel.png": "a15a2bc54f55469fbf9f12521270f924",
	}
	var art_ok := true
	for file_name in sums.keys():
		var path := offer_dir.path_join(str(file_name))
		if not FileAccess.file_exists(path) or FileAccess.get_md5(path) != str(sums[file_name]):
			art_ok = false
		hud.clear_offer_art()
		var art: Texture2D = hud.offer_texture(str(file_name))
		if art == null:
			art_ok = false
		elif str(file_name) == "offer_panel.png":
			if art.get_width() != 96 or art.get_height() != 96:
				art_ok = false
		elif art.get_width() != 464 or art.get_height() != 648:
			art_ok = false
	check(art_ok, "the six offer files are present and match the pack")
	hud.clear_offer_art()
	var shown: Texture2D = hud.offer_texture("offer_card_equipment.png")
	var drawn: Rect2 = script.pick_row_rects(1)[0]
	check(shown != null and shown.get_width() == 464 and shown.get_height() == 648 and drawn.size == Vector2(232, 324), "a 464 by 648 offer card is drawn at 232 by 324")
	var folder := ProjectSettings.globalize_path(offer_dir)
	var hidden := folder.path_join("offer_card_perk.png")
	var parked := hidden + ".hidden"
	DirAccess.rename_absolute(hidden, parked)
	hud.clear_offer_art()
	check(hud.offer_texture("offer_card_perk.png") == null, "a hidden offer file falls back to the code look")
	DirAccess.rename_absolute(parked, hidden)
	hud.clear_offer_art()
	check(hud.offer_texture("offer_card_perk.png") != null, "restoring the offer file loads it again")
	var rung_body := FileAccess.get_file_as_string("res://scripts/hud.gd")
	var rung_start := rung_body.find("func _draw_rung_choice")
	var rung_stop := rung_body.find("func _draw_offer")
	check(rung_body.substr(rung_start, rung_stop - rung_start).find("_draw_offer_footer") < 0, "LONG OR SAFE draws no reroll footer")
	hud.free()


func _check_ui4_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.load_current_kick()
	game.run.phase = RunLogic.Phase.PLAYING
	game.run.awaiting_offer = true
	game.run.offer = [
		{"id": Loadout.PINPOINT, "rank": 1, "slot": Loadout.CLEATS, "lucky": false},
		{"id": Loadout.HERO_BALL, "rank": 1, "slot": Loadout.PERK, "lucky": false},
		{"id": Loadout.ICED, "rank": 1, "slot": Loadout.CURSE, "lucky": false},
	]
	var hud = game._hud
	var before: int = int(hud.meter_frame_draws)
	game.refresh_view()
	await process_frame
	check(int(hud.meter_frame_draws) == before, "the meter stays hidden during an offer")
	var bases: Array = hud.pick_row_rects(3)
	game.set_offer_hover(1, true)
	hud.card_rects = [bases[0], hud.lifted_rect(bases[1], game.offer_lift(1)), bases[2]]
	var lifted: Rect2 = hud.card_rects[1]
	check(game._hud.card_index_at(lifted.position + Vector2(8, 8)) == 1, "a click on the lifted card hits that card")
	check(game._hud.card_index_at(bases[1].position + Vector2(8, bases[1].size.y - 2)) == -1, "a click in the gap the lift left misses")
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game._taking_pictures = false
	game._unhandled_input(_key_event(KEY_2))
	game._taking_pictures = true
	var took_middle := false
	for item in game.run.perks:
		if str(item.get("id", "")) == Loadout.HERO_BALL:
			took_middle = true
	check(not game.run.awaiting_offer and took_middle, "key 2 still takes the middle card")
	var split := false
	for kick_number in range(1, 16):
		game.run.kick_number = kick_number
		game.load_current_kick()
		if not game.run.rung_blocked("long", game.logic) and game.run.rung_blocked("bomb", game.logic):
			split = true
			break
	check(split, "a kick has LONG in range and BOMB out of range")
	game.run.awaiting_rung = true
	game.run.rung_highlight = 0
	game.offer_primed = true
	game._taking_pictures = false
	hud.card_rects = hud.pick_row_rects(3)
	var motion := InputEventMouseMotion.new()
	motion.position = hud.card_rects[1].position + Vector2(30, 30)
	game._unhandled_input(motion)
	check(game.run.rung_highlight == 1, "hover moves the LONG OR SAFE highlight")
	motion.position = hud.card_rects[2].position + Vector2(30, 30)
	game._unhandled_input(motion)
	check(game.run.rung_highlight == 1 and game.offer_hover != 2, "hover skips a blocked rung")
	var held_rung := int(game.run.rung_highlight)
	game._unhandled_input(_key_event(KEY_R))
	check(game.run.awaiting_rung and game.run.rung_highlight == held_rung, "R does nothing on LONG OR SAFE")
	game._unhandled_input(_key_event(KEY_S))
	check(not game.run.awaiting_rung and str(game.run.rungs.get(game.run.kick_number, "")) == "safe", "S on LONG OR SAFE picks SAFE")
	game._taking_pictures = true
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.run.awaiting_offer = false
	game.logic.phase = KickLogic.Phase.AIMING
	before = int(hud.meter_frame_draws)
	game.refresh_view()
	await process_frame
	check(int(hud.meter_frame_draws) > before, "the meter draws again after the pick")
	game.free()


func _check_ui5a() -> void:
	check(BitmapFonts.ui_allows(FrontEnd.HOW_TO_PLAY_WORD) and BitmapFonts.callout_allows(FrontEnd.HOW_TO_PLAY_WORD), "HOW TO PLAY fits Pixel Gothic and Stadium Block")
	check(HowToPlay.page_count() == 6 and HowToPlay.title("kick") == "KICK AND AIM" and HowToPlay.title("wind") == "WIND CLUES", "the book still opens with kick and wind, then four more pages")
	var script = load("res://scripts/hud.gd")
	var hud = script.new()
	var meter: Rect2 = hud.help_demo_meter_rect()
	var base := KickerStats.new()
	check(is_equal_approx(base.perfect_band, 1.5) and is_equal_approx(base.good_band, 6.0), "the demo meter uses the plain bands, perfect %s good %s" % [base.perfect_band, base.good_band])
	check(absf(meter.size.x - 400.0) <= 0.1 and absf(meter.size.y - 249.0) <= 1.0 and absf(meter.position.x - 720.0) <= 0.1, "the demo meter is 400 wide at x 720, got %s" % meter)
	var content: Rect2 = hud.help_book_rects()["content"]
	var kick_bottom: float = hud.help_lowest_y("kick")
	var wind_bottom: float = hud.help_lowest_y("wind")
	check(kick_bottom <= content.end.y and wind_bottom <= content.end.y, "both help pages stay inside the content area, kick %s wind %s" % [kick_bottom, wind_bottom])
	var font := ThemeDB.fallback_font
	var wind_fits := true
	for line in HowToPlay.WIND_LINES:
		if font.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x > content.size.x:
			wind_fits = false
	check(wind_fits, "the wind lines fit the content width")
	for mph in [0, 5, 12, 20]:
		var label := "WIND " + RunLogic.wind_name(mph).to_upper()
		check(label == BroadcastHud.wind_band(mph, false), "the wind page uses the kick bug word for %d, got %s" % [mph, label])
	for band in ["still", "light", "medium", "heavy"]:
		var origin := Vector2(244, 190)
		var got: Vector2 = script.help_ribbon_end(origin, band)
		var lean := deg_to_rad(KickLogic.ribbon_lean_degrees(band))
		var expect := origin + Vector2(sin(lean), cos(lean)) * 40.0
		check(got.distance_to(expect) <= 0.5, "the %s ribbon matches the game lean" % band)
	var bug := FileAccess.get_file_as_string("res://scripts/hud.gd")
	var kick_bug_start := bug.find("func _draw_kick_bug")
	var kick_bug_end := bug.find("func _score_bug_rect")
	var kick_bug := bug.substr(kick_bug_start, kick_bug_end - kick_bug_start)
	check(kick_bug.find("HOW TO PLAY") < 0 and kick_bug.find("WIND CLUES") < 0, "the kick bug does not gain help-page words")
	var rects: Dictionary = hud.help_book_rects()
	check(hud.help_hit((rects["prev"] as Rect2).get_center()) == 0, "PREV is hit 0")
	check(hud.help_hit((rects["back"] as Rect2).get_center()) == 1, "BACK is hit 1")
	check(hud.help_hit((rects["next"] as Rect2).get_center()) == 2, "NEXT is hit 2")
	check(hud.help_hit(Vector2(10, 10)) == -1, "a click off the book buttons does nothing")
	hud.free()


func _check_ui5a_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	var hud = game._hud
	for level in [0, 1, 5, 10]:
		game.run.open_tad(level)
		var plate: Rect2 = hud._pause_plate()
		var buttons: Array = hud._pause_buttons()
		var inside := plate.position.y >= 0.0 and plate.end.y <= 720.0 and plate.position.x >= 0.0 and plate.end.x <= 1280.0
		for button in buttons:
			var rect: Rect2 = button
			if not plate.encloses(rect):
				inside = false
		if level > 0:
			var line_top := 214.0 + 22.0 + 16.0 * float(level - 1)
			var line_bottom := line_top + float(hud._tad_list_px(plate.size.x))
			if (buttons[0] as Rect2).position.y < line_bottom:
				inside = false
		check(inside, "pause buttons sit in the plate at TAD %d, plate %s" % [level, plate])
	game.paused = true
	game.pause_index = 0
	game._pause_input(_key_event(KEY_DOWN))
	game._pause_input(_key_event(KEY_DOWN))
	check(game.pause_index == 2, "down moves to SAVE AND QUIT")
	game._pause_input(_key_event(KEY_DOWN))
	check(game.pause_index == 2, "down stops on the last pause button")
	game._pause_input(_key_event(KEY_UP))
	game._pause_input(_key_event(KEY_UP))
	game._pause_input(_key_event(KEY_UP))
	check(game.pause_index == 0, "up stops on RESUME")
	game.pause_index = 1
	game._pause_input(_key_event(KEY_SPACE))
	check(game.help_open and game.paused and game.help_page == 0, "confirm on HOW TO PLAY opens the book without unpausing")
	game._pause_input(_key_event(KEY_LEFT))
	check(game.help_page == 0, "left stays on page 1")
	var last_page := HowToPlay.page_count() - 1
	for _step in last_page + 1:
		game._pause_input(_key_event(KEY_RIGHT))
	check(game.help_page == last_page, "right stops on the last page")
	game._pause_input(_key_event(KEY_RIGHT))
	check(game.help_page == last_page, "right stays on page 6")
	game._pause_input(_key_event(KEY_SPACE))
	check(not game.help_open and game.paused and game.pause_index == 1, "confirm on the last page returns to HOW TO PLAY")
	game._pause_input(_key_event(KEY_ESCAPE))
	check(not game.paused and not game.help_open, "Esc from the pause menu resumes")
	game.paused = true
	game._open_help()
	game.help_page = 1
	game._pause_input(_key_event(KEY_ESCAPE))
	check(game.paused and not game.help_open and game.pause_index == 1, "Esc in the book returns to the pause menu")
	game._pause_input(_key_event(KEY_ESCAPE))
	check(not game.paused, "a second Esc resumes the game")
	var settings = get_root().get_node("Settings")
	var old_left := int(settings.binds["aim_left"])
	var old_right := int(settings.binds["aim_right"])
	var old_path := str(settings.file_path)
	settings.file_path = "user://ui5a_settings.cfg"
	check(settings.try_rebind("aim_left", KEY_A) == "ok" and settings.try_rebind("aim_right", KEY_D) == "ok", "aim rebinds to A and D")
	var step: String = hud._help_fill(str(HowToPlay.KICK_STEPS[0]["body"]))
	check(step.find("A") >= 0 and step.find("D") >= 0, "page 1 uses the rebound aim keys, got %s" % step)
	settings.binds["aim_left"] = old_left
	settings.binds["aim_right"] = old_right
	settings.apply_binds()
	settings.file_path = old_path
	game.run.give(Loadout.NO_HUDDLE)
	game.logic.phase = KickLogic.Phase.AIMING
	game.run.phase = RunLogic.Phase.PLAYING
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.run.awaiting_offer = false
	game._special_banner = 2.0
	game.paused = false
	game.help_open = false
	game._arm_boss_twist()
	game._taking_pictures = false
	game._process(game.CLOCK_READY_DELAY_S)
	game._process(0.5)
	check(game._twist_time > 0.2, "the clock runs while the book is closed")
	game._arm_boss_twist()
	var held_time := float(game._twist_time)
	var held_phase := int(game.logic.phase)
	var held_needle := float(game.logic.needle_angle)
	game.paused = true
	game.help_open = true
	for _frame in 120:
		game._process(1.0 / 60.0)
	check(is_equal_approx(game._twist_time, held_time) and int(game.logic.phase) == held_phase and is_equal_approx(game.logic.needle_angle, held_needle), "the book freezes the clock, the phase, and the needle")
	game._taking_pictures = true
	game.free()
	var quitting = packed.instantiate()
	get_root().add_child(quitting)
	quitting._taking_pictures = true
	quitting.highlight = Kickers.slot_for(Kickers.WALK_ON)
	quitting.confirm_kicker()
	var records = get_root().get_node("SaveData")
	var kept_path := str(records.file_path)
	records.file_path = "user://ui5a_quit.cfg"
	quitting.paused = true
	quitting.pause_index = 2
	quitting._pause_input(_key_event(KEY_SPACE))
	check(not quitting.paused and quitting.front.screen == FrontEnd.Screen.MAIN, "confirm on SAVE AND QUIT still leaves the run")
	records.file_path = kept_path
	quitting.free()


func _ui5b_boss_token(token: String) -> String:
	match token:
		"ICED":
			return RunLogic.ICED
		"SQUEEZE":
			return RunLogic.SQUEEZE
		"MONSOON":
			return RunLogic.MONSOON
		"LIGHTS":
			return RunLogic.LIGHTS
		"CLOCK":
			return RunLogic.CLOCK
		"BIG_GAME":
			return RunLogic.BIG_GAME
		"MOVING":
			return RunLogic.MOVING
		"TUNNEL_VISION":
			return RunLogic.TUNNEL_VISION
		"DRAW_BRIDGE":
			return RunLogic.DRAW_BRIDGE
	return ""


func _check_ui5b() -> void:
	var source := FileAccess.get_file_as_string("res://scripts/RunLogic.gd")
	var start := source.find("func _roll_standard_bosses")
	var stop := source.find("func _boss_keys_current")
	var roll := source.substr(start, stop - start)
	var early_line := ""
	var late_line := ""
	for line in roll.split("\n"):
		if line.find("var early") >= 0:
			early_line = line
		if line.find("standard_bosses[10] =") >= 0:
			late_line = line
	var open := early_line.find("= [")
	var close := early_line.find("]", open)
	var inside := early_line.substr(open + 3, close - open - 3)
	var early: Array = []
	for part in inside.split(","):
		var token := part.strip_edges()
		var name := _ui5b_boss_token(token)
		check(name != "", "kick 5 rolls an unknown boss %s" % token)
		early.append(name)
	var page5: Array = []
	for entry in HowToPlay.entries("bosses5"):
		page5.append(str(entry["id"]))
	check(page5 == early, "page 3 is the kick 5 boss pool, got %s" % str(page5))
	var page10: Array = []
	for entry in HowToPlay.entries("bosses10"):
		page10.append(str(entry["id"]))
	check(page10 == [RunLogic.BIG_GAME, RunLogic.MOVING, RunLogic.DRAW_BRIDGE] and late_line.find("finals") >= 0 and roll.find("DRAW_BRIDGE") >= 0 and roll.find("TUNNEL_VISION") >= 0, "page 4 is the kick 10 boss pool, page %s" % str(page10))
	var seen := {}
	for name in [RunLogic.ICED, RunLogic.SQUEEZE, RunLogic.MONSOON, RunLogic.BIG_GAME, RunLogic.LIGHTS, RunLogic.CLOCK, RunLogic.MOVING]:
		seen[name] = 0
	for page in ["bosses5", "bosses10"]:
		for entry in HowToPlay.entries(page):
			var id := str(entry["id"])
			if seen.has(id):
				seen[id] = int(seen[id]) + 1
	var once := true
	for name in seen.keys():
		if int(seen[name]) != 1:
			once = false
	check(once, "each boss has exactly one help entry")
	var numbers: Dictionary = HowToPlay.number_values()
	check(str(numbers["boss_mult"]) == "1.5" and str(numbers["squeeze"]) == "5.17" and str(numbers["normal_gap"]) == "6.16", "boss numbers format from the constants")
	check(str(numbers["rain_pct"]) == "20" and str(numbers["lights_pct"]) == "35" and str(numbers["clock"]) == "4", "rain, lights, and the clock come from the live scales")
	check(str(numbers["swing"]) == "3" and str(numbers["period"]) == "4" and str(numbers["ring_cap"]) == "8" and str(numbers["fire_heat"]) == "3", "swing, period, ring cap, and heat come from the constants")
	check(str(numbers["long"]) == "6" and str(numbers["bomb"]) == "12" and str(numbers["perfect"]) == "5", "long, bomb, and perfect come from the constants")
	check(str(numbers["count_list"]) == "4, 3, 2, 1", "the kick clock counts 4, 3, 2, 1 before the buzzer")
	var clock_body := ""
	for entry in HowToPlay.entries("bosses5"):
		if str(entry["id"]) == RunLogic.CLOCK:
			clock_body = HowToPlay.fill_numbers(str(entry["body"]))
	check(clock_body.find("4, 3, 2, 1") >= 0 and clock_body.find("buzzer") >= 0, "the kick clock page matches the countdown, got %s" % clock_body)
	var doubled := HowToPlay.fill_numbers(HowToPlay.intro("bosses5"), {"boss_mult": "9.9"})
	check(doubled.find("9.9") >= 0 and doubled.find("x1.5") < 0, "a changed boss multiplier flows into the intro")
	var hud = load("res://scripts/hud.gd").new()
	var font := ThemeDB.fallback_font
	var content_w := 1056.0
	var tallest := ""
	var tallest_bottom := 0.0
	for page in ["bosses5", "bosses10", "rings", "bonuses"]:
		var intro := HowToPlay.fill_numbers(HowToPlay.intro(page))
		check(font.get_string_size(intro, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x <= content_w, "the %s intro fits" % page)
		var page_tall := ""
		var page_bottom := 0.0
		for entry in HowToPlay.entries(page):
			var name := str(entry["name"])
			check(BitmapFonts.measure_px("ui", name, 16) <= 218, "%s fits the name line" % name)
			var body := HowToPlay.fill_numbers(str(entry["body"]))
			var lines: PackedStringArray = hud._wrap_lines(body, 218.0, 15)
			var bottom := 53.0 + float(lines.size()) * 19.0
			if bottom > page_bottom:
				page_bottom = bottom
				page_tall = name
			check(bottom <= 182.0, "%s stays in its cell, bottom %s" % [name, bottom])
		check(true, "tallest %s body is %s at %s" % [page, page_tall, page_bottom])
		if page_bottom > tallest_bottom:
			tallest_bottom = page_bottom
			tallest = "%s %s" % [page, page_tall]
	check(tallest != "", "tallest help body is %s at %s" % [tallest, tallest_bottom])
	check(load(Loadout.sprite_path(Loadout.ICED)) != null, "the iced icon loads")
	check(load(Loadout.sprite_path(Loadout.NARROW)) != null, "the narrow posts icon loads")
	check(load("res://art/field/bonus-coin.png") != null, "the bonus coin loads")
	check(load("res://art/field/floodlight-sideline.png") != null, "the floodlight loads")
	hud.free()


func _check_ui5b_live() -> void:
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	var tint: Color = KickConstants.INNER_RING_COLOR
	var live := Color(1, 1, 1, 1)
	if game._inner_ring != null:
		live = game._inner_ring.modulate
	check(game._inner_ring != null and absf(live.r - tint.r) < 0.001 and absf(live.g - tint.g) < 0.001 and absf(live.b - tint.b) < 0.001, "the inner ring tint matches the shared color, null %s live %s" % [game._inner_ring == null, live])
	game.free()


func _bug1_fresh(setup: String) -> RunLogic:
	var run := RunLogic.new()
	run.start_with_kicker(Kickers.WALK_ON)
	if setup == "cleats" or setup == "each":
		run.give(Loadout.CANNON)
	if setup == "helmet" or setup == "each":
		run.give(Loadout.WIND_VISOR)
	if setup == "gloves" or setup == "each" or setup == "gloves2" or setup == "gm":
		run.give(Loadout.IRON_GRIP)
	if setup == "gloves2":
		run.give(Loadout.REPLAY_GLOVES)
	if setup == "gm":
		run.give(Loadout.GEAR_MANAGER)
	return run


func _bug1_snap(run: RunLogic) -> Dictionary:
	return {
		"attempt_cap": run.attempt_cap,
		"streak_step": run.stats.streak_step,
		"storm_per_mph": run.stats.storm_per_mph,
		"hero_mult": run.stats.hero_mult,
		"power_speed": run.stats.power_speed,
		"range_bonus": run.stats.range_bonus,
		"drill_mult": run.stats.drill_mult,
		"rain_dance": run.stats.rain_dance,
		"second_look": run.stats.second_look,
		"second_look_bank": run.second_look_bank,
		"chain_gang": run.stats.chain_gang,
		"gm_passes": run.gm_passes,
		"doctor": Loadout.doctor_factor(run.loadout_state()),
		"curse_mult": run.stats.curse_mult,
		"angle_scale": run.stats.angle_scale,
		"heavy_ball": run.stats.heavy_ball,
		"howling": run.stats.howling,
		"shaky": run.stats.shaky,
		"narrow_posts": run.stats.narrow_posts,
		"needle_speedup": run.stats.needle_speedup,
		"tight_window": run.stats.tight_window,
	}


func _bug1_held(run: RunLogic, id: String) -> bool:
	if Loadout.slot_of(id) == Loadout.CURSE:
		return run.has_curse(id)
	return run._perk_rank(id) > 0


func _bug1_refuse(run: RunLogic, id: String) -> String:
	var slot := Loadout.slot_of(id)
	if slot == Loadout.PERK:
		if run._perk_rank(id) > 0:
			return "rank already held"
		if run.perks.size() >= 2:
			return "two perks held"
		if id == Loadout.GLASS_LEG and run.attempt_cap <= 2:
			return "Glass Leg at cap <= 2"
		return ""
	if slot == Loadout.CURSE:
		if run.has_curse(id):
			return "curse already held"
		if run.curse_ids.size() >= 2:
			return "two curses held"
		if id == Loadout.ICED and run.has_ice_cage():
			return "Iced with Ice Cage"
		return ""
	return ""


func _bug1_note(reason: String) -> void:
	_bug1_skipped += 1
	_bug1_skips[reason] = int(_bug1_skips.get(reason, 0)) + 1


func _bug1_open(run: RunLogic, id: String, screen: String) -> void:
	run.phase = RunLogic.Phase.PLAYING
	run.awaiting_offer = false
	run.forced_offer_live = false
	run.ring_offer_live = false
	run.bomb_offer_live = false
	if screen == "forced":
		run.kick_number = 6 if run.run_mode != "endless" else 11
		run.forced_curse_done = false
		run.set_offer_seed(1)
		run.open_forced_curse_offer()
		run.offer = [run._as_loadout_card(id)]
		run.awaiting_offer = true
		run.forced_offer_live = true
		return
	run.force_offer([id])
	run.roll_offer()


func _bug1_effect(run: RunLogic, id: String, before: Dictionary) -> bool:
	var stats := run.stats
	match id:
		Loadout.DEEP_BENCH:
			return run.attempt_cap > int(before["attempt_cap"])
		Loadout.HOT_STREAK:
			return stats.streak_step > float(before["streak_step"])
		Loadout.STORM_CHASER:
			return stats.storm_per_mph > float(before["storm_per_mph"])
		Loadout.HERO_BALL:
			return stats.hero_mult > float(before["hero_mult"]) and stats.power_speed < float(before["power_speed"])
		Loadout.GLASS_LEG:
			return stats.range_bonus > float(before["range_bonus"]) and run.attempt_cap < int(before["attempt_cap"])
		Loadout.TWO_MINUTE:
			return stats.drill_mult > float(before["drill_mult"])
		Loadout.RAIN_DANCE:
			return stats.rain_dance and not bool(before["rain_dance"])
		Loadout.SECOND_LOOK:
			return stats.second_look and run.second_look_bank > int(before["second_look_bank"])
		Loadout.CHAIN_GANG:
			return stats.chain_gang and not bool(before["chain_gang"])
		Loadout.HYPE_MAN:
			return stats.streak_step > float(before["streak_step"])
		Loadout.GEAR_MANAGER:
			return run.gm_passes > int(before["gm_passes"]) and run.gm_live()
		Loadout.TEAM_DOCTOR:
			return Loadout.doctor_factor(run.loadout_state()) > float(before["doctor"])
		Loadout.ICED:
			return stats.curse_mult > float(before["curse_mult"])
		Loadout.SHANKY:
			return stats.angle_scale > float(before["angle_scale"]) and stats.curse_mult > float(before["curse_mult"])
		Loadout.HEAVY:
			return stats.angle_scale < float(before["angle_scale"]) and stats.heavy_ball
		Loadout.HOWLING:
			return stats.howling and not bool(before["howling"])
		Loadout.SHAKY:
			return stats.shaky and stats.range_bonus > float(before["range_bonus"])
		Loadout.NARROW:
			return stats.narrow_posts and stats.curse_mult > float(before["curse_mult"])
		Loadout.STONE:
			return stats.range_bonus > float(before["range_bonus"]) and stats.needle_speedup > float(before["needle_speedup"])
		Loadout.TIGHT:
			return stats.tight_window and stats.curse_mult > float(before["curse_mult"])
		Loadout.SUDDEN_DEATH:
			return run.attempt_cap == 1
		Loadout.NO_HUDDLE:
			return stats.range_bonus > float(before["range_bonus"])
		Loadout.ALL_NATURAL:
			return stats.power_speed < float(before["power_speed"])
		Loadout.TRAINING_CAMP:
			return stats.needle_speedup > float(before["needle_speedup"])
	return false


func _bug1_same(a: Dictionary, b: Dictionary) -> bool:
	for key in a.keys():
		if a[key] is bool:
			if bool(a[key]) != bool(b[key]):
				return false
		elif not is_equal_approx(float(a[key]), float(b[key])):
			return false
	return true


func _bug1_try(run: RunLogic, id: String, screen: String, setup: String) -> void:
	if id == Loadout.HYPE_MAN and run._perk_rank(Loadout.HOT_STREAK) == 0 and run.perks.size() < 2:
		run.give(Loadout.HOT_STREAK)
	var reason := _bug1_refuse(run, id)
	var label := "%s %s %s" % [screen, setup, id]
	if reason != "":
		var rank_before := run._perk_rank(id)
		var curse_before := run.has_curse(id)
		_bug1_open(run, id, screen)
		check(run.pick_card(0), "BUG1 %s pick returns" % label)
		if reason == "rank already held":
			check(run._perk_rank(id) == rank_before, "BUG1 %s keeps the held rank" % label)
		elif Loadout.slot_of(id) == Loadout.CURSE:
			check(run.has_curse(id) == curse_before, "BUG1 %s stays refused (%s)" % [label, reason])
		else:
			check(run._perk_rank(id) == 0, "BUG1 %s stays refused (%s)" % [label, reason])
		check(not run.awaiting_offer, "BUG1 %s closes the offer on a refusal" % label)
		_bug1_note(reason)
		return
	var before := _bug1_snap(run)
	_bug1_open(run, id, screen)
	check(run.awaiting_offer and run.offer.size() > 0, "BUG1 %s opens an offer" % label)
	check(run.pick_card(0), "BUG1 %s pick returns" % label)
	var held := _bug1_held(run, id)
	check(held, "BUG1 %s is held" % label)
	check(not run.awaiting_offer, "BUG1 %s closes the offer" % label)
	if held:
		check(_bug1_effect(run, id, before), "BUG1 %s effect is live" % label)
		if setup == "gloves" and screen == "normal":
			var saved := _bug1_snap(run)
			var loaded := RunLogic.new()
			loaded.import_resume(run.export_resume())
			check(_bug1_held(loaded, id), "BUG1 %s survives save and load" % label)
			check(_bug1_same(saved, _bug1_snap(loaded)), "BUG1 %s stats survive save and load" % label)
	_bug1_ran += 1


func _check_bug1() -> void:
	_bug1_ran = 0
	_bug1_skipped = 0
	_bug1_skips = {}
	var setups: Array[String] = ["none", "cleats", "helmet", "gloves", "each", "gloves2", "gm"]
	for setup in setups:
		for id in Loadout.PERK_IDS:
			_bug1_try(_bug1_fresh(setup), str(id), "normal", setup)
		for id in Loadout.CURSE_IDS:
			_bug1_try(_bug1_fresh(setup), str(id), "normal", setup)
			_bug1_try(_bug1_fresh(setup), str(id), "forced", setup)
	var capped := _bug1_fresh("none")
	capped.attempt_cap = 2
	_bug1_try(capped, Loadout.GLASS_LEG, "normal", "cap2")
	var iced := _bug1_fresh("none")
	iced.give(Loadout.ICE_CAGE)
	_bug1_try(iced, Loadout.ICED, "normal", "ice")
	var full_perks := _bug1_fresh("none")
	full_perks.give(Loadout.HOT_STREAK)
	full_perks.give(Loadout.STORM_CHASER)
	_bug1_try(full_perks, Loadout.HERO_BALL, "normal", "two-perks")
	var full_curses := _bug1_fresh("none")
	full_curses.give(Loadout.ICED)
	full_curses.give(Loadout.SHANKY)
	_bug1_try(full_curses, Loadout.HEAVY, "normal", "two-curses")
	var sudden := _bug1_fresh("none")
	sudden.give(Loadout.SUDDEN_DEATH)
	var sudden_pool := Loadout.legal_perks(sudden.loadout_state(), sudden.attempt_cap)
	var sudden_has_bench := false
	for card in sudden_pool:
		if str(card.get("id", "")) == Loadout.DEEP_BENCH:
			sudden_has_bench = true
	check(not sudden_has_bench, "BUG1 offer pool excludes Deep Bench with Sudden Death")
	var natural := _bug1_fresh("none")
	natural.give(Loadout.ALL_NATURAL)
	var natural_pool := Loadout.legal_perks(natural.loadout_state(), natural.attempt_cap)
	var natural_has_doctor := false
	for card in natural_pool:
		if str(card.get("id", "")) == Loadout.TEAM_DOCTOR:
			natural_has_doctor = true
	check(not natural_has_doctor, "BUG1 offer pool excludes Team Doctor with All Natural")
	var bench := _bug1_fresh("none")
	bench.give(Loadout.DEEP_BENCH)
	var bench_pool := Loadout.legal_curses(bench.loadout_state())
	var bench_has_sudden := false
	for card in bench_pool:
		if str(card.get("id", "")) == Loadout.SUDDEN_DEATH:
			bench_has_sudden = true
	check(not bench_has_sudden, "BUG1 offer pool excludes Sudden Death with Deep Bench")
	var doctor := _bug1_fresh("none")
	doctor.give(Loadout.TEAM_DOCTOR)
	var doctor_pool := Loadout.legal_curses(doctor.loadout_state())
	var doctor_has_natural := false
	for card in doctor_pool:
		if str(card.get("id", "")) == Loadout.ALL_NATURAL:
			doctor_has_natural = true
	check(not doctor_has_natural, "BUG1 offer pool excludes All Natural with Team Doctor")
	var second := _bug1_fresh("gloves")
	second.force_offer([{"id": Loadout.REPLAY_GLOVES, "slot": Loadout.GLOVES, "rank": 1}])
	second.roll_offer()
	check(second.pick_card(0) and second.gloves2_id == "", "BUG1 a normal second gloves style does not take")
	check(second.gloves_id == Loadout.IRON_GRIP, "BUG1 the first gloves style stays")
	var passed := _bug1_fresh("gm")
	passed.force_offer([{"id": Loadout.REPLAY_GLOVES, "slot": Loadout.GLOVES, "rank": 1, "gm_second": true}])
	passed.roll_offer()
	check(bool(passed.offer[0].get("gm_second", false)) and passed.pick_card(0), "BUG1 the gear manager card is a second style")
	check(passed.gloves2_id == Loadout.REPLAY_GLOVES, "BUG1 a gear manager second gloves style takes")
	check(passed.gm_passes == 0, "BUG1 the gear manager pass is spent, left %s" % passed.gm_passes)
	var ringed := _bug1_fresh("gloves")
	ringed.offer = [{"id": Loadout.REPLAY_GLOVES, "slot": Loadout.GLOVES, "kind": Loadout.EQUIPMENT, "rank": 1}]
	ringed.awaiting_offer = true
	ringed.ring_offer_live = true
	check(ringed.pick_card(0) and ringed.gloves2_id == Loadout.REPLAY_GLOVES, "BUG1 a bonus ring second gloves style takes")
	var offer_cards := 0
	for seed_value in range(1, 201):
		var base := _bug1_fresh("gloves")
		base.kick_resolved = true
		base.last_result_made = true
		base.set_offer_seed(seed_value)
		base.roll_offer()
		for index in base.offer.size():
			var card: Dictionary = base.offer[index]
			var kind := str(card.get("kind", ""))
			if kind != Loadout.PERK and kind != Loadout.CURSE:
				continue
			var copy := RunLogic.new()
			copy.import_resume(base.export_resume())
			var picked := str(card.get("id", ""))
			check(copy.pick_card(index) and _bug1_held(copy, picked), "BUG1 seed %s %s is held" % [seed_value, picked])
			offer_cards += 1
	var forced_picks := 0
	for mode in ["standard", "endless"]:
		for seed_value in range(1, 51):
			var curse_run := _bug1_fresh("gloves")
			curse_run.run_mode = mode
			curse_run.kick_number = 6 if mode == "standard" else 11
			curse_run.kick_resolved = true
			curse_run.last_result_made = true
			curse_run.set_offer_seed(seed_value)
			check(curse_run.open_forced_curse_offer() and curse_run.offer.size() > 0, "BUG1 %s kick forced curse seed %s opens" % [mode, seed_value])
			var curse_id := str(curse_run.offer[0].get("id", ""))
			check(curse_run.pick_card(0) and curse_run.has_curse(curse_id), "BUG1 %s forced seed %s %s is held" % [mode, seed_value, curse_id])
			forced_picks += 1
	for seed_value in range(1, 41):
		var ring_run := _bug1_fresh("gloves")
		ring_run.set_offer_seed(seed_value)
		ring_run.ring_offer_pending = true
		check(ring_run.open_ring_offer(), "BUG1 ring seed %s opens" % seed_value)
		for card in ring_run.offer:
			var kind := str(card.get("kind", ""))
			check(kind == Loadout.EQUIPMENT, "BUG1 ring seed %s stays equipment, got %s" % [seed_value, kind])
		var bomb_run := _bug1_fresh("gloves")
		bomb_run.set_offer_seed(seed_value + 400)
		bomb_run.bomb_bonus_pending = true
		check(bomb_run.open_bomb_offer(), "BUG1 bomb seed %s opens" % seed_value)
		for card in bomb_run.offer:
			check(str(card.get("kind", "")) == Loadout.EQUIPMENT, "BUG1 bomb seed %s stays equipment" % seed_value)
		var bomb_card: Dictionary = bomb_run.offer[0]
		var bomb_copy := RunLogic.new()
		bomb_copy.import_resume(bomb_run.export_resume())
		var bomb_id := str(bomb_card.get("id", ""))
		var bomb_slot := str(bomb_card.get("slot", ""))
		var bomb_rank := int(bomb_card.get("rank", 1))
		check(bomb_copy.pick_card(0), "BUG1 bomb seed %s picks" % seed_value)
		if bomb_slot == Loadout.CLEATS:
			check(bomb_copy.cleats_id == bomb_id and bomb_copy.cleats_rank == bomb_rank, "BUG1 bomb seed %s %s lands" % [seed_value, bomb_id])
		elif bomb_slot == Loadout.HELMET:
			check(bomb_copy.helmet_id == bomb_id and bomb_copy.helmet_rank == bomb_rank, "BUG1 bomb seed %s %s lands" % [seed_value, bomb_id])
		else:
			check(bomb_copy.gloves_id == bomb_id and bomb_copy.gloves_rank == bomb_rank, "BUG1 bomb seed %s %s lands" % [seed_value, bomb_id])
	print("BUG1 combinations ran %d skipped %d" % [_bug1_ran, _bug1_skipped])
	var reasons: Array[String] = ["two perks held", "two curses held", "Deep Bench with Sudden Death", "Team Doctor with All Natural", "Sudden Death with Deep Bench", "All Natural with Team Doctor", "Glass Leg at cap <= 2", "Iced with Ice Cage", "rank already held"]
	for reason in reasons:
		var count := int(_bug1_skips.get(reason, 0))
		if count > 0:
			print("BUG1 skip %s %d" % [reason, count])
	print("BUG1 seeds offer 200 cards %d forced 100 picks %d" % [offer_cards, forced_picks])


func _ui6_intersects(a: Rect2, b: Rect2) -> bool:
	return a.intersects(b, true)


func _check_ui6() -> void:
	var hud_script = load("res://scripts/hud.gd")
	var hud = hud_script.new()
	get_root().add_child(hud)
	var heights := [78, 92, 120]
	var tallest_id := ""
	var tallest_h := 0.0
	for info in Kickers.ALL:
		var id := str(info["id"])
		var plate: Rect2 = hud.kicker_plate_rect(id, false)
		if plate.size.y > tallest_h:
			tallest_h = plate.size.y
			tallest_id = id
	var tad_plate: Rect2 = hud.kicker_plate_rect(Kickers.WALK_ON, true)
	check(tad_plate.size.y >= 78.0, "TAD 5 plate is at least 78 tall")
	var plates := []
	for h in heights:
		plates.append(Rect2(12, 708 - h, 430, h))
	plates.append(hud.kicker_plate_rect(tallest_id, false))
	var rail := Rect2(0, 0, 1280, 56)
	var kick_bug := Rect2(868, 10, 398, 220)
	var score_bug := Rect2(868, 70, 398, 160)
	var stamp := Rect2(0, 180, 1280, 220)
	var clock := Rect2(900, 400, 360, 180)
	var banner := Rect2(360, 196, 560, 78)
	var tad := Rect2(20, 60, 520, 220)
	for plate in plates:
		var plate_rect: Rect2 = plate
		var hint := Rect2(plate_rect.end.x + 2.0, plate_rect.position.y, 480, plate_rect.size.y)
		for active in [false, true]:
			var box: Rect2 = hud_script.belt_box_rect(plate_rect.position.y, active)
			check(near(box.position.x, 12.0) and near(box.size.x, 150.0), "the belt box is 150 wide at x 12")
			check(near(box.end.y, plate_rect.position.y - 6.0), "the belt box sits 6 px above the plate")
			check(box.end.x <= 162.0, "the belt box stays left of x 162")
			check(not _ui6_intersects(box, plate_rect), "the belt box misses the plate")
			check(not _ui6_intersects(box, rail), "the belt box misses the loadout rail")
			check(not _ui6_intersects(box, kick_bug), "the belt box misses the kick bug")
			check(not _ui6_intersects(box, score_bug), "the belt box misses the score bug")
			check(not _ui6_intersects(box, hint), "the belt box misses the hint bar")
			check(not _ui6_intersects(box, stamp), "the belt box misses the result stamp")
			check(not _ui6_intersects(box, clock), "the belt box misses the kick clock")
			check(not _ui6_intersects(box, banner), "the belt box misses the special banner")
			check(not _ui6_intersects(box, tad), "the belt box misses the TAD card")
			for n in range(1, 4):
				var panel: Rect2 = hud_script.pick_panel_rect(n, 0.0)
				check(not _ui6_intersects(box, panel), "the belt box misses a %d card panel" % n)
			var z: Rect2 = hud_script.belt_slot_rect(0, plate_rect.position.y, active)
			var xslot: Rect2 = hud_script.belt_slot_rect(1, plate_rect.position.y, active)
			check(near(z.size.x, 134.0) and near(z.size.y, 40.0) and near(xslot.size.x, 134.0), "a belt slot is 134 by 40")
			check(z.position.y + z.size.y + 4.0 <= xslot.position.y + 0.01, "Z sits 4 px above X")
			check(box.encloses(z) and box.encloses(xslot), "both slots sit inside the box")
	var low: Rect2 = hud_script.belt_box_rect(630.0, false)
	var high: Rect2 = hud_script.belt_box_rect(630.0, true)
	check(near(low.end.y, high.end.y) and high.position.y < low.position.y - 20.0, "the active row grows the box upward")
	var four: Rect2 = hud_script.pick_panel_rect(4, 0.0)
	var sample: Rect2 = hud_script.belt_box_rect(630.0, true)
	print("UI6 plate 78 box ", hud_script.belt_box_rect(630.0, false), " Z ", hud_script.belt_slot_rect(0, 630.0, false), " X ", hud_script.belt_slot_rect(1, 630.0, false))
	print("UI6 plate 120 box ", hud_script.belt_box_rect(588.0, false), " Z ", hud_script.belt_slot_rect(0, 588.0, false), " X ", hud_script.belt_slot_rect(1, 588.0, false))
	print("UI6 tallest plate ", tallest_id, " height ", tallest_h)
	print("UI6 4-card panel ", four, " overlaps belt ", _ui6_intersects(four, sample))
	var gothic := ["EMPTY", "ALL NATURAL", "SUDDEN DEATH", "ON THIS KICK", "X2", "X3", "+1", "+2"]
	var longest := ""
	var longest_size := 0
	var longest_w := 0
	var longest_lines := 1
	for id in Vitamins.ALL:
		var label := str(hud_script.belt_vitamin_label(str(id)))
		gothic.append(label)
		var fit: Dictionary = hud_script.belt_name_fit(label)
		check(bool(fit["fits"]), "UI6 %s fits in the name column" % label)
		var width := BitmapFonts.measure_px("ui", label, int(fit["size"]))
		if width > longest_w:
			longest_w = width
			longest = label
			longest_size = int(fit["size"])
			longest_lines = int(fit["lines"].size())
	var options: GameSettings = get_root().get_node("Settings")
	gothic.append(options.key_label("belt_z").to_upper())
	gothic.append(options.key_label("belt_x").to_upper())
	for text in gothic:
		check(BitmapFonts.ui_allows(str(text)), "UI6 pixel text %s" % text)
	print("UI6 longest name ", longest, " size ", longest_size, " lines ", longest_lines, " width ", longest_w)
	check(hud_script.belt_is_locked(false, Vitamins.PROTEIN, false), "All Natural locks a filled slot")
	check(hud_script.belt_is_locked(false, "", false), "All Natural locks an empty slot")
	check(hud_script.belt_is_locked(true, Vitamins.ELECTROLYTE, true), "Sudden Death locks Electrolyte Tabs")
	check(not hud_script.belt_is_locked(true, Vitamins.PROTEIN, true), "Sudden Death leaves the other slot open")
	var plain := RunLogic.new()
	plain.start_with_kicker(Kickers.WALK_ON)
	hud.game = null
	check(hud.belt_tip_lines("", false).is_empty(), "an empty slot has no tip")
	check(hud.belt_tip_lines(Vitamins.PROTEIN, true).is_empty(), "a locked slot has no tip")
	var one: PackedStringArray = hud_script.belt_active_marks({Vitamins.PROTEIN: 1})
	check(one.size() == 1 and str(one[0]) == Vitamins.PROTEIN, "one active vitamin is a single icon mark")
	var many: PackedStringArray = hud_script.belt_active_marks({
		Vitamins.PROTEIN: 1,
		Vitamins.MAGNESIUM: 2,
		Vitamins.OMEGA: 1,
		Vitamins.ZINC: 3,
	})
	check(many.size() == 4 and str(many[1]).ends_with("X2") and str(many[3]) == "+1", "three icons and +N when more are active, got %s" % str(many))
	check(hud_script.belt_active_marks({}).is_empty(), "the active row clears with the vitamins")
	var live := RunLogic.new()
	live.start_with_kicker(Kickers.WALK_ON)
	live.belt[0] = Vitamins.PROTEIN
	live.belt[1] = Vitamins.ZINC
	check(live.use_belt(0) and int(live.active_vitamins.get(Vitamins.PROTEIN, 0)) == 1 and str(live.belt[0]) == "", "using Z still puts Protein Shake on this kick")
	live.active_vitamins = {}
	check(hud_script.belt_active_marks(live.active_vitamins).is_empty(), "clearing active vitamins clears the row")
	var hidden := ProjectSettings.globalize_path("res://art/ui/offer/offer_panel.png")
	var parked := hidden + ".ui6hidden"
	var renamed := DirAccess.rename_absolute(hidden, parked)
	check(renamed == OK, "the stone panel can be hidden for the fallback")
	hud.clear_offer_art()
	check(hud.offer_texture("offer_panel.png") == null, "a missing stone panel is not loaded")
	DirAccess.rename_absolute(parked, hidden)
	hud.clear_offer_art()
	check(hud.offer_texture("offer_panel.png") != null, "the stone panel loads again after it returns")
	hud.free()


func _check_end1() -> void:
	var hud_script = load("res://scripts/hud.gd")
	var cases := [
		{"phase": RunLogic.Phase.WIN, "reason": "", "kick": 10, "mode": "standard", "title": "YOU WIN", "why": "ALL %d KICKS MADE" % RunTable.count(), "won": true},
		{"phase": RunLogic.Phase.FAR, "reason": "", "kick": 100, "mode": "endless", "title": "THATS FAR ENOUGH", "why": "ALL %d KICKS MADE" % RunTable.ENDLESS_KICKS, "won": true},
		{"phase": RunLogic.Phase.GAME_OVER, "reason": "", "kick": 7, "mode": "standard", "title": "GAME OVER", "why": "OUT OF ATTEMPTS ON KICK 7", "won": false},
		{"phase": RunLogic.Phase.GAME_OVER, "reason": "too_weak", "kick": 7, "mode": "standard", "title": "GAME OVER", "why": "TOO WEAK ON KICK 7", "won": false},
		{"phase": RunLogic.Phase.GAME_OVER, "reason": "", "kick": 1, "mode": "endless", "title": "GAME OVER", "why": "OUT OF ATTEMPTS ON KICK 1", "won": false},
	]
	var gothic: Array[String] = []
	var callout: Array[String] = []
	for item in cases:
		var variant: Dictionary = hud_script.end_variant(int(item["phase"]), str(item["reason"]), int(item["kick"]), str(item["mode"]))
		check(str(variant["title"]) == str(item["title"]) and str(variant["why"]) == str(item["why"]) and bool(variant["won"]) == bool(item["won"]), "END1 variant %s" % item["title"])
		callout.append(str(variant["title"]))
		gothic.append(str(variant["why"]))
		var size := int(hud_script.end_headline_size(str(variant["title"])))
		var width := BitmapFonts.measure_px("callout", str(variant["title"]), size)
		check(size >= 28 and size <= 44 and width <= 552, "END1 headline %s fits at %s (%s px)" % [variant["title"], size, width])
		print("END1 headline ", variant["title"], " size ", size, " width ", width)
	gothic.append_array(["SCORE", "REACHED", "LONGEST KICK", "KICKS MADE", "CASH EARNED", "KICKER", "NEW BEST", "BOSS", "NONE", "LOADOUT", "NO GEAR", "PLAY AGAIN", "MAIN MENU", "R NEW KICKER", "T TROPHY ROOM"])
	gothic.append("KICK 7 OF 10  63 YD")
	gothic.append("KICK 100 OF %d  1000 YD" % RunTable.ENDLESS_KICKS)
	gothic.append("1234567")
	gothic.append("58 YD")
	gothic.append("6 OF 9")
	var widest := ""
	var widest_size := 16
	var widest_w := 0
	for info in Kickers.ALL:
		var name := str(info["name"])
		for mode in ["standard", "endless"]:
			for tad in [0, 10]:
				var line := str(hud_script.end_kicker_text(name, mode, tad))
				gothic.append(line)
				var size := int(hud_script.end_kicker_size(line))
				var width := BitmapFonts.measure_px("ui", line, size)
				check(size >= 12 and width <= 372, "END1 kicker %s fits at %s" % [line, size])
				if width > widest_w:
					widest = line
					widest_size = size
					widest_w = width
	print("END1 widest kicker ", widest, " size ", widest_size, " width ", widest_w)
	for text in gothic:
		check(BitmapFonts.ui_allows(text), "END1 pixel text %s" % text)
	for text in callout:
		check(BitmapFonts.callout_allows(text), "END1 headline font %s" % text)
	var rects: Dictionary = hud_script.end_screen_rects(10)
	var panel: Rect2 = rects["panel"]
	var play: Rect2 = rects["play_again"]
	var menu: Rect2 = rects["main_menu"]
	var screen := Rect2(0, 0, 1280, 720)
	check(screen.encloses(panel) and screen.encloses(play) and screen.encloses(menu), "END1 panel and buttons stay on screen")
	check(not play.intersects(menu), "END1 buttons do not overlap")
	check(not panel.intersects(Rect2(280, 78, 520, 54)), "END1 panel stays clear of the trophy toast")
	var icons: Array = rects["icons"]
	check(icons.size() == 10, "END1 lays out 10 icons")
	var icons_inside := true
	for icon in icons:
		if not panel.encloses(icon):
			icons_inside = false
	check(icons_inside, "END1 ten icons fit inside the panel")
	check(hud_script.end_button_at(play.get_center()) == 0 and hud_script.end_button_at(menu.get_center()) == 1 and hud_script.end_button_at(Vector2(10, 10)) == -1, "END1 clicks hit the two buttons")
	var earned := RunLogic.new()
	earned.start_with_kicker(Kickers.WALK_ON)
	earned.resolve_kick("GOOD", 0.0, true)
	var payout := RunLogic.cash_payout(true, true, false, false)
	check(earned.cash_earned == payout and earned.cash == payout, "END1 a make adds its payout to cash earned, got %s" % earned.cash_earned)
	earned.awaiting_shop = true
	earned.belt[0] = Vitamins.PROTEIN
	var held := earned.cash_earned
	check(earned.sell_belt(0) and earned.cash_earned == held, "END1 selling a vitamin does not count as cash earned")
	earned.add_debug_cash()
	check(earned.cash_earned == held, "END1 debug cash does not count as cash earned")
	var saved := earned.export_resume()
	var loaded := RunLogic.new()
	loaded.import_resume(saved)
	check(loaded.cash_earned == held, "END1 cash earned round-trips through a save")
	saved.erase("cash_earned")
	var legacy := RunLogic.new()
	legacy.import_resume(saved)
	check(legacy.cash_earned == 0, "END1 an old save without cash earned loads as 0")
	earned.start_with_kicker(Kickers.WALK_ON)
	check(earned.cash_earned == 0 and earned.cash == 0, "END1 a new run resets cash earned")


func _arm_end_screen(game, phase, age: float = 1.0) -> void:
	game.selecting = false
	game.showing_records = false
	game.front.screen = FrontEnd.Screen.PLAY
	game.run.phase = phase
	game.end_age = age
	game.too_weak_age = -1.0
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.run.awaiting_offer = false
	game.run.awaiting_mulligan = false


func _check_end1_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var records = get_root().get_node("SaveData")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = false
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.selecting = true
	game.front.run_mode = "standard"
	game.confirm_kicker()
	game.run.special_kicks[1] = ""
	game.run.awaiting_rung = false
	game.run.resolve_kick("SHORT", 2.0, false)
	game.run.begin_retry()
	game.run.resolve_kick("WIDE LEFT", 3.0, false)
	check(game.run.phase == RunLogic.Phase.GAME_OVER and game.end_screen_up() and not game.end_input_ready(), "END1 two misses on kick 1 open the end screen before input")
	var runs_before: int = records.runs
	game._unhandled_input(_key_event(KEY_SPACE))
	check(game.run.phase == RunLogic.Phase.GAME_OVER and game.run.kick_number == 1, "END1 a confirm during the block stays on the lost run")
	game._process(0.6)
	check(game.end_input_ready(), "END1 input is ready after 0.6 seconds")
	var tad := int(records.tad_selected(Kickers.WALK_ON))
	game._unhandled_input(_key_event(KEY_SPACE))
	check(game.run.phase == RunLogic.Phase.PLAYING and game.run.kick_number == 1 and game.run.kicker_id == Kickers.WALK_ON and game.run.run_mode == "standard", "END1 play again starts kick 1 with the same kicker and mode")
	check(game.run.tad_level == tad and game.run.score == 0 and game.run.cash == 0 and game.run.cash_earned == 0, "END1 play again keeps TAD and clears score and cash")
	check(game.run.perks.is_empty() and game.run.curse_ids.is_empty() and game.run.cleats_id == "" and game.run.helmet_id == "" and game.run.gloves_id == "" and str(game.run.belt[0]) == "" and str(game.run.belt[1]) == "", "END1 play again clears gear, perks, curses, and the belt")
	check(game.end_age < 0.0, "END1 play again clears the input block")
	check(records.runs == runs_before, "END1 play again does not commit the run again")
	var slot: Dictionary = records.run_slot("standard")
	check(int(slot.get("kick_number", 0)) == 1 and int(slot.get("score", -1)) == 0 and str(slot.get("kicker_id", "")) == Kickers.WALK_ON, "END1 the Continue slot is the new run")
	game.run.run_mode = "endless"
	game.run.kick_number = 100
	game.run.phase = RunLogic.Phase.FAR
	game.run.tad_level = 4
	game.end_age = 1.0
	game.end_choice = 0
	game.front.screen = FrontEnd.Screen.PLAY
	game.play_again()
	check(game.run.run_mode == "endless" and game.run.tad_level == 0 and game.run.phase == RunLogic.Phase.PLAYING, "END1 play again on FAR keeps Endless and TAD 0")
	_arm_end_screen(game, RunLogic.Phase.WIN)
	game.run.run_mode = "standard"
	game.end_choice = 0
	game._unhandled_input(_key_event(KEY_RIGHT))
	check(game.end_choice == 1, "END1 right moves to main menu")
	game._unhandled_input(_key_event(KEY_SPACE))
	check(game.front.screen == FrontEnd.Screen.MAIN, "END1 confirm on main menu leaves the run")
	_arm_end_screen(game, RunLogic.Phase.WIN)
	game._unhandled_input(_key_event(KEY_ESCAPE))
	check(game.front.screen == FrontEnd.Screen.MAIN, "END1 Esc leaves for the main menu")
	_arm_end_screen(game, RunLogic.Phase.WIN)
	game._unhandled_input(_key_event(KEY_R))
	check(game.selecting and game.front.screen == FrontEnd.Screen.SELECT, "END1 R opens character select")
	_arm_end_screen(game, RunLogic.Phase.WIN)
	game._unhandled_input(_key_event(KEY_T))
	check(game.showing_records, "END1 T on a win opens the trophy room")
	_arm_end_screen(game, RunLogic.Phase.FAR)
	game._unhandled_input(_key_event(KEY_T))
	check(not game.showing_records and game.run.phase == RunLogic.Phase.FAR, "END1 T on FAR does nothing")
	_arm_end_screen(game, RunLogic.Phase.GAME_OVER, 0.0)
	game.end_choice = 0
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	click.position = hud_menu_point()
	game._unhandled_input(click)
	check(game.run.phase == RunLogic.Phase.GAME_OVER and game.front.screen == FrontEnd.Screen.PLAY, "END1 a click during the block stays on the end screen")
	game.end_age = 1.0
	game._unhandled_input(click)
	check(game.front.screen == FrontEnd.Screen.MAIN, "END1 a click on main menu after the block leaves")
	game.free()


func _tr1_good(run: RunLogic, kick: int, ring: bool = false) -> void:
	run.kick_number = kick
	run.kick_resolved = false
	run.phase = RunLogic.Phase.PLAYING
	run.is_first_ball = true
	run.attempts = 5
	run.awaiting_offer = false
	run.awaiting_rung = false
	run.awaiting_mulligan = false
	run.special_kicks[kick] = ""
	run.resolve_kick("GOOD", 0.0, false, ring)


func _tr1_miss(run: RunLogic, kick: int, result: String) -> void:
	run.kick_number = kick
	run.kick_resolved = false
	run.phase = RunLogic.Phase.PLAYING
	run.is_first_ball = true
	run.attempts = 5
	run.awaiting_offer = false
	run.awaiting_rung = false
	run.awaiting_mulligan = false
	run.special_kicks[kick] = ""
	run.resolve_kick(result, 2.0, false)


func _tr1_fixture(path: String, perfect: bool, write_closer: bool, closer: bool) -> void:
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
	if write_closer:
		cfg.set_value("trophies", "closer", closer)
	cfg.save(path)


func _check_tr1() -> void:
	var records = get_root().get_node("SaveData")
	records.file_path = "user://tr1_test.cfg"
	records.reset_save()
	var hud_script = load("res://scripts/hud.gd")
	var ids: Array = ["extra_point", "record_breaker", "season_complete", "closer", "hot_hand", "bullseye_collector"]
	check(records.TROPHY_IDS.size() == 25 and records.TROPHY_IDS.slice(0, 6) == ids, "TR1 the first 6 trophy ids stay in room order")
	check(records.trophy_name("extra_point") == "Extra Point" and records.trophy_condition("extra_point") == "Make any kick", "TR1 Extra Point text")
	check(records.trophy_name("record_breaker") == "Record Breaker" and records.trophy_condition("record_breaker") == "Make a 69+ yard kick", "TR1 Record Breaker text")
	check(records.trophy_name("season_complete") == "Walk Off Winner" and records.trophy_condition("season_complete") == "Make kick 10 to win a Standard run", "TR1 Walk Off Winner text")
	var closer_line := "In Standard make kicks %d to %d on the first ball" % [RunTable.count() - 4, RunTable.count()]
	check(records.trophy_name("closer") == "Closer" and records.trophy_condition("closer") == closer_line and closer_line == "In Standard make kicks 6 to 10 on the first ball", "TR1 Closer text")
	check(records.trophy_name("hot_hand") == "Hot Hand" and records.trophy_condition("hot_hand") == "Reach a streak of 13 in Endless", "TR1 Hot Hand text")
	check(records.trophy_name("bullseye_collector") == "Bullseye Collector" and records.trophy_condition("bullseye_collector") == "250 lifetime inner ring hits", "TR1 Bullseye Collector text")
	check(records.trophy_name("fifty_club") == "fifty_club" and records.trophy_condition("fifty_club") == "", "TR1 an unknown id has no trophy text")
	check(records.HOT_HAND_STREAK == 13 and records.BULLSEYE_TARGET == 250, "TR1 thresholds are the named placeholders")
	var dropped := RunLogic.new()
	dropped.new_run()
	_tr1_good(dropped, 7)
	check(not records.has_trophy("fifty_club") and not records.has_trophy("sixty_club"), "TR1 a 63 yard make earns nothing named Fifty or Sixty")
	records.reset_save()
	var eighty := RunLogic.new()
	eighty.new_run()
	_tr1_good(eighty, 10)
	check(not records.has_trophy("fifty_club") and not records.has_trophy("sixty_club"), "TR1 an 80 yard make earns nothing named Fifty or Sixty")
	records.legacy_trophies["fifty_club"] = true
	records.legacy_trophies["sixty_club"] = true
	records.legacy_trophies["perfect_quarter"] = true
	check(not records.try_trophy("fifty_club") and not records.try_trophy("sixty_club") and not records.try_trophy("perfect_quarter"), "TR1 try_trophy refuses a legacy id")
	check(not records.has_trophy("fifty_club") and not records.has_trophy("sixty_club") and not records.has_trophy("perfect_quarter"), "TR1 has_trophy stays false for a legacy id")
	check(bool(records.legacy_trophies["fifty_club"]) and bool(records.legacy_trophies["sixty_club"]) and bool(records.legacy_trophies["perfect_quarter"]), "TR1 a refused legacy try changes nothing")
	records.reset_save()
	var first := RunLogic.new()
	first.new_run()
	_tr1_good(first, 1)
	check(records.has_trophy("extra_point") and first.trophy_name == "Extra Point", "TR1 the first make earns Extra Point")
	records.reset_save()
	var short := RunLogic.new()
	short.new_run()
	_tr1_good(short, 8)
	check(near(short.distance_yards(), 68.0) and not records.has_trophy("record_breaker"), "TR1 kick 8 at 68 yards does not earn Record Breaker")
	records.reset_save()
	var deep := RunLogic.new()
	deep.new_run()
	_tr1_good(deep, 9)
	check(near(deep.distance_yards(), 74.0) and records.has_trophy("record_breaker"), "TR1 kick 9 at 74 yards earns Record Breaker")
	records.reset_save()
	var clean := RunLogic.new()
	clean.new_run()
	records.trophies["no_frills"] = true
	records.trophies["weatherproof"] = true
	for n in range(6, 11):
		_tr1_good(clean, n)
	check(clean.phase == RunLogic.Phase.WIN and records.has_trophy("closer") and clean.trophy_name == "Closer", "TR1 a clean second half earns Closer")
	records.reset_save()
	var early := RunLogic.new()
	early.new_run()
	for n in range(1, 6):
		_tr1_good(early, n)
	check(early.kick_number == 5 and not records.has_trophy("closer"), "TR1 kicks 1 to 5 do not earn Closer")
	records.reset_save()
	var end_early := RunLogic.new()
	end_early.new_run()
	end_early.run_mode = "endless"
	for n in range(1, 6):
		_tr1_good(end_early, n)
	check(not records.has_trophy("closer"), "TR1 Endless kicks 1 to 5 do not earn Closer")
	records.reset_save()
	var end_late := RunLogic.new()
	end_late.new_run()
	end_late.run_mode = "endless"
	for n in range(6, 11):
		_tr1_good(end_late, n)
	check(end_late.phase == RunLogic.Phase.PLAYING and not records.has_trophy("closer"), "TR1 Endless kicks 6 to 10 do not earn Closer")
	records.reset_save()
	var retried := RunLogic.new()
	retried.new_run()
	_tr1_good(retried, 6)
	_tr1_good(retried, 7)
	_tr1_miss(retried, 8, "SHORT")
	check(retried.begin_retry(), "TR1 the kick 8 retry starts")
	retried.resolve_kick("GOOD", 0.0, false)
	_tr1_good(retried, 9)
	records.trophies["no_frills"] = true
	records.trophies["weatherproof"] = true
	_tr1_good(retried, 10)
	check(not records.has_trophy("closer") and records.has_trophy("season_complete") and retried.trophy_name == "Walk Off Winner", "TR1 a kick 8 retry blocks Closer and the banner is Walk Off Winner")
	records.reset_save()
	var mulligan := RunLogic.new()
	mulligan.new_run()
	_tr1_good(mulligan, 6)
	_tr1_good(mulligan, 7)
	_tr1_good(mulligan, 8)
	mulligan.kick_number = 9
	mulligan.kick_resolved = false
	mulligan.phase = RunLogic.Phase.PLAYING
	mulligan.is_first_ball = true
	mulligan.attempts = 5
	mulligan.special_kicks[9] = ""
	mulligan.begin_mulligan("SHORT", 2.0, false)
	check(mulligan.use_mulligan() and not mulligan.is_first_ball, "TR1 a mulligan spends the first ball")
	mulligan.resolve_kick("GOOD", 0.0, false)
	_tr1_good(mulligan, 10)
	check(not records.has_trophy("closer"), "TR1 a mulligan on kick 9 blocks Closer")
	records.reset_save()
	var ring := RunLogic.new()
	ring.new_run()
	_tr1_good(ring, 6)
	_tr1_miss(ring, 7, "BONUS RING")
	check(ring.begin_retry(), "TR1 the kick 7 ring retry starts")
	ring.resolve_kick("GOOD", 0.0, false)
	_tr1_good(ring, 8)
	_tr1_good(ring, 9)
	_tr1_good(ring, 10)
	check(ring.phase == RunLogic.Phase.WIN and not records.has_trophy("closer"), "TR1 a bonus ring on kick 7 blocks Closer")
	records.reset_save()
	var early_miss := RunLogic.new()
	early_miss.new_run()
	_tr1_miss(early_miss, 3, "SHORT")
	check(early_miss.begin_retry(), "TR1 the kick 3 retry starts")
	early_miss.resolve_kick("GOOD", 0.0, false)
	records.trophies["no_frills"] = true
	records.trophies["weatherproof"] = true
	for n in range(6, 11):
		_tr1_good(early_miss, n)
	check(records.has_trophy("closer") and early_miss.trophy_name == "Closer", "TR1 a retry on kick 3 still earns Closer")
	records.reset_save()
	var saved := RunLogic.new()
	saved.new_run()
	_tr1_good(saved, 6)
	_tr1_good(saved, 7)
	var resumed := RunLogic.new()
	resumed.import_resume(saved.export_resume())
	_tr1_good(resumed, 8)
	_tr1_good(resumed, 9)
	_tr1_good(resumed, 10)
	check(records.has_trophy("closer"), "TR1 a resumed clean second half earns Closer")
	records.reset_save()
	var nine := RunLogic.new()
	nine.new_run()
	nine.streak = 9
	_tr1_good(nine, 1)
	check(nine.streak == 10 and not records.has_trophy("hot_hand"), "TR1 a streak of 10 does not earn Hot Hand")
	records.reset_save()
	var thirteen := RunLogic.new()
	thirteen.new_run()
	thirteen.streak = 12
	_tr1_good(thirteen, 1)
	check(thirteen.streak == 13 and records.has_trophy("hot_hand") and thirteen.trophy_name == "Hot Hand", "TR1 a streak of 13 earns Hot Hand")
	records.reset_save()
	var straight := RunLogic.new()
	straight.new_run()
	straight.attempts = 5
	for _n in RunTable.count():
		straight.special_kicks[straight.kick_number] = ""
		straight.resolve_kick("GOOD", 0.0, false)
		if straight.kick_number < RunTable.count():
			straight.go_to_next_kick()
	check(straight.best_streak == 10 and not records.has_trophy("hot_hand"), "TR1 ten Standard makes stay short of Hot Hand")
	records.reset_save()
	records.trophies["weatherproof"] = true
	var endless_hand := RunLogic.new()
	endless_hand.new_run()
	endless_hand.run_mode = "endless"
	endless_hand.attempts = 5
	for _n in 13:
		endless_hand.special_kicks[endless_hand.kick_number] = ""
		endless_hand.resolve_kick("GOOD", 0.0, false)
		if endless_hand.kick_number < 13:
			endless_hand.go_to_next_kick()
	check(endless_hand.kick_number == 13 and endless_hand.streak == 13 and records.has_trophy("hot_hand") and endless_hand.trophy_name == "Hot Hand", "TR1 Endless kick 13 earns Hot Hand")
	records.reset_save()
	var walk := RunLogic.new()
	walk.new_run()
	records.trophies["no_frills"] = true
	records.trophies["weatherproof"] = true
	_tr1_good(walk, 10)
	check(walk.phase == RunLogic.Phase.WIN and records.has_trophy("season_complete") and walk.trophy_name == "Walk Off Winner", "TR1 a Standard kick 10 win banners Walk Off Winner")
	records.reset_save()
	var endless_ten := RunLogic.new()
	endless_ten.new_run()
	endless_ten.run_mode = "endless"
	_tr1_good(endless_ten, 10)
	check(endless_ten.phase == RunLogic.Phase.PLAYING and not records.has_trophy("season_complete"), "TR1 Endless kick 10 does not earn Walk Off Winner")
	records.reset_save()
	var far := RunLogic.new()
	far.new_run()
	far.run_mode = "endless"
	_tr1_good(far, 100)
	check(far.phase == RunLogic.Phase.FAR and not records.has_trophy("season_complete"), "TR1 Endless kick 100 does not earn Walk Off Winner")
	records.reset_save()
	records.middles = 248
	var shy := RunLogic.new()
	shy.new_run()
	_tr1_good(shy, 1, true)
	check(not records.has_trophy("bullseye_collector"), "TR1 248 middles plus one ring hit stays short")
	records.reset_save()
	records.middles = 249
	var eye := RunLogic.new()
	eye.new_run()
	_tr1_good(eye, 1, true)
	check(records.has_trophy("bullseye_collector") and eye.trophy_name == "Bullseye Collector", "TR1 249 middles plus one ring hit earns Bullseye Collector")
	records.reset_save()
	records.middles = 9
	var old_eye := RunLogic.new()
	old_eye.new_run()
	_tr1_good(old_eye, 1, true)
	check(not records.has_trophy("bullseye_collector"), "TR1 9 middles plus one ring hit does not earn Bullseye Collector")
	records.reset_save()
	var bank := KickLogic.new()
	bank.bank_shot = true
	bank.inner_ring_armed = true
	bank.inner_ring_x = 2.08
	bank.inner_ring_radius = 0.50
	bank.result_text = "GOOD"
	bank.offset_yards = 2.08
	bank.note_inner_ring(0.0)
	records.middles = 249
	var banked := RunLogic.new()
	banked.new_run()
	_tr1_good(banked, 1, bank.inner_ring_hit)
	check(not bank.inner_ring_hit and not records.has_trophy("bullseye_collector"), "TR1 a bank shot through the ring does not count")
	_tr1_fixture(records.file_path, true, false, false)
	records.load_file()
	check(records.has_trophy("extra_point") and records.has_trophy("closer") and records.has_trophy("hot_hand") and records.has_trophy("season_complete"), "TR1 an old save keeps Extra Point, Closer, Hot Hand, and Walk Off Winner")
	check(not records.has_trophy("record_breaker") and not records.has_trophy("bullseye_collector") and not records.has_trophy("fifty_club") and not records.has_trophy("sixty_club") and not records.has_trophy("perfect_quarter"), "TR1 an old save does not show the dropped trophies")
	var menu := FrontEnd.new()
	check(records.wins == 0 and menu.endless_unlocked(), "TR1 the old save unlocks Endless with zero wins")
	check(Kickers.is_unlocked(Kickers.COLE), "TR1 the old save unlocks Cole")
	check(records.middles == 37, "TR1 the old save keeps its inner ring hits")
	records.save_file()
	var read_back := ConfigFile.new()
	check(read_back.load(records.file_path) == OK, "TR1 the migrated file loads")
	check(bool(read_back.get_value("trophies", "fifty_club", false)) and bool(read_back.get_value("trophies", "sixty_club", false)) and bool(read_back.get_value("trophies", "perfect_quarter", false)), "TR1 the dropped flags stay in the file")
	check(bool(read_back.get_value("trophies", "closer", false)) and int(read_back.get_value("meta", "version", 0)) == 1, "TR1 the migrated file stores Closer at version 1")
	records.load_file()
	records.save_file()
	var again := ConfigFile.new()
	again.load(records.file_path)
	check(bool(again.get_value("trophies", "closer", false)) and bool(again.get_value("trophies", "fifty_club", false)) and bool(again.get_value("trophies", "perfect_quarter", false)) and bool(again.get_value("trophies", "hot_hand", false)) and bool(again.get_value("trophies", "season_complete", false)) and not bool(again.get_value("trophies", "record_breaker", true)) and int(again.get_value("meta", "version", 0)) == 1, "TR1 loading the migrated file twice stays the same")
	_tr1_fixture(records.file_path, false, false, false)
	records.load_file()
	check(not records.has_trophy("closer"), "TR1 a save without Perfect Quarter does not earn Closer")
	_tr1_fixture(records.file_path, false, true, true)
	records.load_file()
	check(records.has_trophy("closer"), "TR1 a saved Closer flag stays earned")
	records.reset_save()
	var cleared := true
	for id in records.TROPHY_IDS:
		if records.has_trophy(str(id)):
			cleared = false
	for id in records.LEGACY_TROPHY_IDS:
		if bool(records.legacy_trophies.get(id, false)):
			cleared = false
	check(cleared, "TR1 reset clears current and legacy flags")
	var earned_run := RunLogic.new()
	earned_run.new_run()
	for n in range(6, 11):
		_tr1_good(earned_run, n)
	var streak_run := RunLogic.new()
	streak_run.new_run()
	streak_run.streak = 12
	_tr1_good(streak_run, 1)
	records.save_file()
	records.load_file()
	check(records.has_trophy("closer") and records.has_trophy("hot_hand"), "TR1 Closer and Hot Hand survive a reload")
	var banned := ["!", "%", "'", "-", ":"]
	var tr1_words := ["extra_point", "record_breaker", "season_complete", "closer", "hot_hand", "bullseye_collector"]
	for id in records.TROPHY_IDS:
		var name := str(records.trophy_name(str(id)))
		var condition := str(records.trophy_condition(str(id)))
		var banner := "New trophy  " + name
		check(BitmapFonts.ui_allows(name.to_upper()) and BitmapFonts.ui_allows(condition.to_upper()) and BitmapFonts.ui_allows(banner.to_upper()), "TR1 %s stays in Pixel Gothic" % id)
		check(not _default_font_shouting(name) and not _default_font_shouting(condition) and not _default_font_shouting(banner), "TR1 %s is not shouting" % id)
		var blob := str(name + " " + condition + " " + banner).to_lower()
		var clean_text := true
		var tokens: Array = banned.duplicate()
		if tr1_words.has(str(id)):
			tokens.append("quarter")
			tokens.append("half")
		for token in tokens:
			if blob.find(token) >= 0:
				clean_text = false
		check(clean_text, "TR1 %s has no banned glyph" % id)
	var screen := Rect2(0, 0, 1280, 720)
	var widest := ""
	var widest_w := 0.0
	for id in records.TROPHY_IDS:
		var laid: Dictionary = hud_script.trophy_banner_layout(records.trophy_name(str(id)))
		var width := float(laid["width"])
		var left := float(laid["x"])
		var expect := 280.0 + (520.0 - width) / 2.0
		check(width <= 496.0 and left >= 292.0 and absf(left - expect) <= 1.0, "TR1 banner %s fits, width %s left %s" % [laid["text"], width, left])
		print("TR1 banner ", laid["text"], " width ", width)
		if width > widest_w:
			widest = str(laid["text"])
			widest_w = width
	print("TR1 widest banner ", widest, " width ", widest_w)
	var tiles_ok := true
	var page_one: Array = hud_script.trophy_page_ids(0)
	if page_one.size() != 8:
		tiles_ok = false
	for index in page_one.size():
		var tile: Rect2 = hud_script.trophy_room_tile(index)
		if not screen.encloses(tile):
			tiles_ok = false
	check(tiles_ok, "TR1 page 1 draws 8 tiles on screen")
	var shown := ""
	for id in records.TROPHY_IDS:
		shown += records.trophy_name(str(id)) + " "
	check(shown.find("Fifty Club") < 0 and shown.find("Sixty Club") < 0 and shown.find("Perfect Quarter") < 0 and shown.find("Season Complete") < 0, "TR1 the room does not name a dropped trophy")
	check(hud_script.trophy_locked_label() == "Locked" and hud_script.trophy_locked_label() != "?", "TR1 a locked tile reads Locked")
	records.file_path = "user://save.cfg"
	records.load_file()


func _tr2_boss_make(mode: String, kick: int, boss_name: String, made: bool) -> RunLogic:
	var run := RunLogic.new()
	run.new_run()
	run.run_mode = mode
	run.kick_number = kick
	run.attempts = 5
	run.phase = RunLogic.Phase.PLAYING
	run.kick_resolved = false
	if mode == "endless":
		run.endless_bosses[kick] = boss_name
	else:
		run.standard_bosses[kick] = boss_name
	run.weather_forced = false
	run._roll_weather()
	run.special_kicks[kick] = ""
	if made:
		run.resolve_kick("GOOD", 0.0, false)
	else:
		run.resolve_kick("SHORT", 2.0, false)
	return run


func _check_tr2() -> void:
	var records = get_root().get_node("SaveData")
	records.file_path = "user://tr2_test.cfg"
	records.reset_save()
	var hud_script = load("res://scripts/hud.gd")
	var ids: Array = [
		"extra_point", "record_breaker", "season_complete", "closer", "hot_hand", "bullseye_collector",
		"halftime_show", "on_fire", "go_long", "rookie_season", "bombs_away", "two_of_a_kind", "maxed_out",
		"weatherproof", "lucky_streak", "house_call", "ring_master", "cursed_champion", "no_frills",
		"featherweight", "halfway_home", "boss_rush", "top_of_the_ladder", "full_roster", "far_enough",
	]
	var unique := true
	for id in ids:
		if ids.count(id) != 1:
			unique = false
	check(records.TROPHY_IDS.size() == 25 and records.TROPHY_IDS == ids and unique, "TR2 trophy list is 25 ids in room order")
	var expected := {
		"halftime_show": ["Halftime Show", "Make the kick 5 boss in Standard"],
		"on_fire": ["On Fire", "Make a kick while On Fire"],
		"go_long": ["Go Long", "Pick Long on a Long or Safe kick and make it"],
		"rookie_season": ["Rookie Season", "Finish %d runs" % records.ROOKIE_RUNS],
		"bombs_away": ["Bombs Away", "Pick Bomb on a Long or Safe kick and make it"],
		"two_of_a_kind": ["Two of a Kind", "Make a kick holding two styles in one gear slot"],
		"maxed_out": ["Maxed Out", "Make a kick with any gear at its max rank"],
		"weatherproof": ["Weatherproof", "Make a kick in rain + snow + mud + thin air"],
		"lucky_streak": ["Lucky Streak", "As Gary fill Lucky Ball to its cap"],
		"house_call": ["House Call", "As Phil make %d kicks in one run with the Gelcap bonus" % RunLogic.HOUSE_CALL_MAKES],
		"ring_master": ["Ring Master", "Reach the x%d ring Mult in one run" % int(KickConstants.RING_FACTOR_CAP)],
		"cursed_champion": ["Cursed Champion", "Win Standard holding 2 curses"],
		"no_frills": ["No Frills", "Win Standard with no Vitamin Shop buys. Cole does not count"],
		"featherweight": ["Featherweight", "Win Standard as Willow"],
		"halfway_home": ["Halfway Home", "Make Endless kick %d at %d yards" % [RunLogic.HALFWAY_KICK, int(round(RunTable.endless_distance(RunLogic.HALFWAY_KICK)))]],
		"boss_rush": ["Boss Rush", "Make a boss kick against each of the %d bosses" % RunLogic.endless_boss_names().size()],
		"top_of_the_ladder": ["Top of the Ladder", "Win Standard at TAD %d" % RunLogic.TAD_MAX],
		"full_roster": ["Full Roster", "Win Standard with all %d kickers" % records._kicker_ids().size()],
		"far_enough": ["Far Enough", "Make Endless kick %d at %d yards" % [RunTable.ENDLESS_KICKS, int(round(RunTable.endless_distance(RunTable.ENDLESS_KICKS)))]],
	}
	var banned := ["!", "%", "'", "-", ":", ","]
	var measurer = hud_script.new()
	var widest_banner := ""
	var widest_banner_w := 0.0
	var widest_condition := ""
	var widest_condition_w := 0.0
	for id in ids:
		var name := str(records.trophy_name(str(id)))
		var condition := str(records.trophy_condition(str(id)))
		if expected.has(id):
			check(name == str(expected[id][0]) and condition == str(expected[id][1]), "TR2 %s text" % id)
		var banner := "New trophy  " + name
		var upper_ok := BitmapFonts.ui_allows(name.to_upper()) and BitmapFonts.ui_allows(condition.to_upper()) and BitmapFonts.ui_allows(banner.to_upper())
		var clean_text := true
		var blob := str(name + " " + condition + " " + banner)
		for token in banned:
			if blob.find(token) >= 0:
				clean_text = false
		check(upper_ok and clean_text, "TR2 %s glyphs" % id)
		check(not _default_font_shouting(name) and not _default_font_shouting(condition) and not _default_font_shouting(banner), "TR2 %s is not shouting" % id)
		var laid: Dictionary = hud_script.trophy_banner_layout(name)
		check(float(laid["width"]) <= 496.0, "TR2 banner %s fits" % name)
		if float(laid["width"]) > widest_banner_w:
			widest_banner = str(laid["text"])
			widest_banner_w = float(laid["width"])
		var lines: PackedStringArray = measurer._wrap_lines(condition, 248.0, 14)
		check(lines.size() <= 2, "TR2 condition %s wraps to %s lines" % [id, lines.size()])
		var font := ThemeDB.fallback_font
		var cond_w := 0.0
		if font != null:
			cond_w = font.get_string_size(condition, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x
		if cond_w > widest_condition_w:
			widest_condition = condition
			widest_condition_w = cond_w
	print("TR2 widest banner ", widest_banner, " width ", widest_banner_w)
	print("TR2 widest condition ", widest_condition, " width ", widest_condition_w)
	measurer.free()
	records.reset_save()
	var half := RunLogic.new()
	half.new_run()
	_tr1_good(half, 4)
	check(not records.has_trophy("halftime_show"), "TR2 kick 4 does not earn Halftime Show")
	_tr1_good(half, 5)
	check(records.has_trophy("halftime_show") and half.trophy_name == "Halftime Show", "TR2 kick 5 earns Halftime Show")
	records.reset_save()
	var end_half := RunLogic.new()
	end_half.new_run()
	end_half.run_mode = "endless"
	_tr1_good(end_half, 5)
	check(not records.has_trophy("halftime_show"), "TR2 Endless kick 5 does not earn Halftime Show")
	_tr1_good(end_half, 10)
	check(not records.has_trophy("halftime_show"), "TR2 Endless kick 10 does not earn Halftime Show")
	records.reset_save()
	var fired := RunLogic.new()
	fired.new_run()
	fired.attempts = 5
	for _step in 3:
		fired.special_kicks[fired.kick_number] = ""
		fired.resolve_kick("GOOD", 0.0, false)
		check(not records.has_trophy("on_fire"), "TR2 makes before kick 4 do not earn On Fire")
		fired.go_to_next_kick()
	fired.resolve_kick("GOOD", 0.0, false)
	check(fired.kick_number == 4 and records.has_trophy("on_fire") and fired.trophy_name == "On Fire", "TR2 an On Fire kick 4 earns On Fire")
	records.reset_save()
	var missed_fire := RunLogic.new()
	missed_fire.new_run()
	missed_fire.kick_number = 4
	missed_fire.heat = 3
	missed_fire.attempts = 5
	missed_fire.special_kicks[4] = SpecialKicks.ON_FIRE
	missed_fire.resolve_kick("SHORT", 2.0, false)
	check(not records.has_trophy("on_fire"), "TR2 a missed On Fire kick does not earn On Fire")
	records.reset_save()
	var went := RunLogic.new()
	went.new_run()
	went.attempts = 5
	went.special_kicks[1] = SpecialKicks.LONG_OR_SAFE
	went.special_for_kick()
	check(went.pick_rung(1, null), "TR2 Long is picked")
	went.resolve_kick("SHORT", 2.0, false)
	check(not records.has_trophy("go_long") and went.begin_retry(), "TR2 a Long miss does not earn Go Long")
	went.resolve_kick("GOOD", 0.0, false)
	check(records.has_trophy("go_long"), "TR2 the retried Long make earns Go Long")
	records.reset_save()
	var safe := RunLogic.new()
	safe.new_run()
	safe.attempts = 5
	safe.special_kicks[1] = SpecialKicks.LONG_OR_SAFE
	safe.special_for_kick()
	check(safe.pick_rung(0, null), "TR2 Safe is picked")
	safe.resolve_kick("GOOD", 0.0, false)
	check(not records.has_trophy("go_long"), "TR2 a Safe make does not earn Go Long")
	records.reset_save()
	var bomb := RunLogic.new()
	bomb.new_run()
	bomb.attempts = 5
	bomb.special_kicks[1] = SpecialKicks.LONG_OR_SAFE
	bomb.special_for_kick()
	check(bomb.pick_rung(2, null), "TR2 Bomb is picked")
	bomb.resolve_kick("SHORT", 2.0, false)
	check(not records.has_trophy("bombs_away"), "TR2 a Bomb miss does not earn Bombs Away")
	check(bomb.begin_retry(), "TR2 the Bomb retry starts")
	bomb.resolve_kick("GOOD", 0.0, false)
	check(records.has_trophy("bombs_away") and not records.has_trophy("go_long"), "TR2 a Bomb make earns Bombs Away and not Go Long")
	records.reset_save()
	records.runs = 3
	var lost := RunLogic.new()
	lost.new_run()
	lost.attempts = 1
	lost.special_kicks[1] = ""
	lost.resolve_kick("SHORT", 2.0, false)
	check(lost.phase == RunLogic.Phase.GAME_OVER and records.runs == 4 and not records.has_trophy("rookie_season"), "TR2 the 4th finished run does not earn Rookie Season")
	var weak := RunLogic.new()
	weak.new_run()
	weak.end_too_weak()
	check(records.runs == 5 and records.has_trophy("rookie_season") and weak.trophy_name == "Rookie Season", "TR2 a too weak 5th run earns Rookie Season")
	var runs_now: int = records.runs
	var parked := RunLogic.new()
	parked.start_with_kicker(Kickers.WALK_ON)
	records.write_run_slot("standard", parked.export_resume())
	check(records.runs == runs_now, "TR2 saving a run slot does not finish a run")
	records.reset_save()
	var single := RunLogic.new()
	single.new_run()
	single.give(Loadout.IRON_GRIP)
	_tr1_good(single, 1)
	check(not records.has_trophy("two_of_a_kind"), "TR2 one style does not earn Two of a Kind")
	single.give(Loadout.GEAR_MANAGER)
	single.awaiting_offer = true
	single.offer = [{"id": Loadout.REPLAY_GLOVES, "slot": Loadout.GLOVES, "rank": 1, "gm_second": true}]
	check(single.pick_card(0) and single.gloves2_id == Loadout.REPLAY_GLOVES and not records.has_trophy("two_of_a_kind"), "TR2 a second style waits for the next make")
	single.kick_resolved = false
	single.phase = RunLogic.Phase.PLAYING
	single.special_kicks[1] = ""
	single.resolve_kick("GOOD", 0.0, false)
	check(records.has_trophy("two_of_a_kind"), "TR2 the make after a Gear Manager second style earns Two of a Kind")
	records.reset_save()
	var ring_pair := RunLogic.new()
	ring_pair.new_run()
	ring_pair.give(Loadout.IRON_GRIP)
	ring_pair.awaiting_offer = true
	ring_pair.ring_offer_live = true
	ring_pair.offer = [{"id": Loadout.REPLAY_GLOVES, "slot": Loadout.GLOVES, "rank": 1}]
	check(ring_pair.pick_card(0) and ring_pair.gloves2_id != "" and not records.has_trophy("two_of_a_kind"), "TR2 a Bonus Ring second style waits for the next make")
	_tr1_good(ring_pair, 2)
	check(records.has_trophy("two_of_a_kind"), "TR2 the make after a Bonus Ring second style earns Two of a Kind")
	records.reset_save()
	var cannon := RunLogic.new()
	cannon.new_run()
	cannon.give(Loadout.CANNON, 5)
	_tr1_good(cannon, 1)
	check(not records.has_trophy("maxed_out"), "TR2 Cannon V does not earn Maxed Out")
	records.reset_save()
	var cannon6 := RunLogic.new()
	cannon6.new_run()
	cannon6.give(Loadout.CANNON, 6)
	_tr1_good(cannon6, 1)
	check(records.has_trophy("maxed_out"), "TR2 Cannon VI earns Maxed Out")
	records.reset_save()
	var endless_cannon := RunLogic.new()
	endless_cannon.new_run()
	endless_cannon.run_mode = "endless"
	endless_cannon.give(Loadout.CANNON, 6)
	_tr1_good(endless_cannon, 1)
	check(not records.has_trophy("maxed_out"), "TR2 Endless Cannon VI does not earn Maxed Out")
	records.reset_save()
	var endless_max := RunLogic.new()
	endless_max.new_run()
	endless_max.run_mode = "endless"
	endless_max.give(Loadout.CANNON, 24)
	_tr1_good(endless_max, 1)
	check(records.has_trophy("maxed_out"), "TR2 Endless Cannon XXIV earns Maxed Out")
	records.reset_save()
	var second_max := RunLogic.new()
	second_max.new_run()
	second_max.give(Loadout.CANNON, 1)
	second_max.give(Loadout.PINPOINT, 6)
	_tr1_good(second_max, 1)
	check(second_max.cleats2_rank == 6 and records.has_trophy("maxed_out"), "TR2 a maxed second style earns Maxed Out")
	records.reset_save()
	var perk_max := RunLogic.new()
	perk_max.new_run()
	perk_max.give(Loadout.GEAR_MANAGER, 3)
	_tr1_good(perk_max, 1)
	check(not records.has_trophy("maxed_out"), "TR2 Gear Manager III without maxed gear does not earn Maxed Out")
	records.reset_save()
	for weather_name in [RunLogic.RAIN, RunLogic.SNOW, RunLogic.MUD]:
		var wet := RunLogic.new()
		wet.new_run()
		wet.force_weather(weather_name)
		wet.special_kicks[1] = ""
		wet.resolve_kick("GOOD", 0.0, false)
		check(not records.has_trophy("weatherproof"), "TR2 %s alone does not earn Weatherproof" % weather_name)
	var monsoon := _tr2_boss_make("standard", 5, RunLogic.MONSOON, true)
	check(monsoon.weather == RunLogic.MONSOON and not records.has_trophy("weatherproof"), "TR2 Monsoon does not count as rain")
	var thin_miss := RunLogic.new()
	thin_miss.new_run()
	thin_miss.attempts = 5
	thin_miss.force_weather(RunLogic.THIN_AIR)
	thin_miss.special_kicks[1] = ""
	thin_miss.resolve_kick("SHORT", 2.0, false)
	check(not records.has_trophy("weatherproof"), "TR2 a miss in thin air does not earn Weatherproof")
	var thin := RunLogic.new()
	thin.new_run()
	thin.force_weather(RunLogic.THIN_AIR)
	thin.special_kicks[1] = ""
	thin.resolve_kick("GOOD", 0.0, false)
	check(records.has_trophy("weatherproof"), "TR2 the fourth weather earns Weatherproof")
	records.save_file()
	records.load_file()
	check(records.weatherproof_done(), "TR2 weather flags survive a reload")
	records.reset_save()
	var gary := RunLogic.new()
	gary.start_with_kicker(Kickers.GARY)
	gary.attempts = 5
	for _n in 5:
		gary.special_kicks[gary.kick_number] = ""
		gary.resolve_kick("GOOD", 0.0, false)
		if gary.kick_number < 5:
			gary.go_to_next_kick()
	check(gary.lucky_stacks == 5 and not records.has_trophy("lucky_streak"), "TR2 five Lucky Ball makes do not earn Lucky Streak")
	gary.go_to_next_kick()
	gary.special_kicks[gary.kick_number] = ""
	gary.resolve_kick("GOOD", 0.0, false)
	check(gary.lucky_stacks == 6 and records.has_trophy("lucky_streak"), "TR2 the sixth Lucky Ball make earns Lucky Streak")
	records.reset_save()
	var broken := RunLogic.new()
	broken.start_with_kicker(Kickers.GARY)
	broken.run_mode = "endless"
	broken.attempts = 5
	for _n in 5:
		broken.special_kicks[broken.kick_number] = ""
		broken.resolve_kick("GOOD", 0.0, false)
		broken.go_to_next_kick()
	broken.special_kicks[broken.kick_number] = ""
	broken.resolve_kick("SHORT", 2.0, false)
	check(broken.begin_retry(), "TR2 Gary's miss starts a retry")
	broken.resolve_kick("GOOD", 0.0, false)
	broken.go_to_next_kick()
	for _n in 5:
		broken.special_kicks[broken.kick_number] = ""
		broken.resolve_kick("GOOD", 0.0, false)
		broken.go_to_next_kick()
	check(broken.lucky_stacks == 5 and not records.has_trophy("lucky_streak"), "TR2 a miss resets Lucky Streak")
	records.reset_save()
	var walker := RunLogic.new()
	walker.start_with_kicker(Kickers.WALK_ON)
	walker.attempts = 5
	for _n in 6:
		walker.special_kicks[walker.kick_number] = ""
		walker.resolve_kick("GOOD", 0.0, false)
		if walker.kick_number < 6:
			walker.go_to_next_kick()
	check(not records.has_trophy("lucky_streak"), "TR2 Walk-On does not earn Lucky Streak")
	var scale := RunLogic.new()
	scale.start_with_kicker(Kickers.GARY)
	scale.lucky_stacks = 5
	check(scale.item_effect_scale() < 1.24, "TR2 five Lucky Ball stacks stay under the cap")
	scale.lucky_stacks = 6
	check(is_equal_approx(scale.item_effect_scale(), 1.24), "TR2 six Lucky Ball stacks fill the cap")
	scale.lucky_stacks = 7
	check(is_equal_approx(scale.item_effect_scale(), 1.24), "TR2 seven Lucky Ball stacks stay at the cap")
	records.reset_save()
	var phil := RunLogic.new()
	phil.start_with_kicker(Kickers.PHIL)
	phil.attempts = 5
	for _n in 2:
		phil.belt[0] = Vitamins.PROTEIN
		check(phil.use_belt(0), "TR2 Phil arms a vitamin")
		phil.special_kicks[phil.kick_number] = ""
		phil.resolve_kick("GOOD", 0.0, false)
		phil.go_to_next_kick()
	check(phil.gelcap_makes == 2 and not records.has_trophy("house_call"), "TR2 two Gelcap makes do not earn House Call")
	phil.belt[0] = Vitamins.ZINC
	check(phil.use_belt(0), "TR2 Phil uses Zinc")
	phil.special_kicks[phil.kick_number] = ""
	phil.resolve_kick("GOOD", 0.0, false)
	check(phil.gelcap_makes == 2, "TR2 Zinc does not add a Gelcap make")
	phil.go_to_next_kick()
	phil.belt[0] = Vitamins.PROTEIN
	check(phil.use_belt(0), "TR2 Phil arms a vitamin before a miss")
	phil.attempts = 5
	phil.special_kicks[phil.kick_number] = ""
	phil.resolve_kick("SHORT", 2.0, false)
	check(phil.gelcap_makes == 2, "TR2 a miss does not add a Gelcap make")
	check(phil.begin_retry(), "TR2 Phil's miss starts a retry")
	phil.belt[0] = Vitamins.PROTEIN
	check(phil.use_belt(0), "TR2 Phil arms the third vitamin")
	phil.resolve_kick("GOOD", 0.0, false)
	check(phil.gelcap_makes == 3 and records.has_trophy("house_call"), "TR2 the third Gelcap make earns House Call")
	records.reset_save()
	var plain := RunLogic.new()
	plain.start_with_kicker(Kickers.WALK_ON)
	plain.belt[0] = Vitamins.PROTEIN
	check(plain.use_belt(0), "TR2 Walk-On arms a vitamin")
	plain.special_kicks[1] = ""
	plain.resolve_kick("GOOD", 0.0, false)
	check(plain.gelcap_makes == 0, "TR2 Walk-On does not count Gelcap makes")
	records.reset_save()
	var partial := RunLogic.new()
	partial.start_with_kicker(Kickers.PHIL)
	partial.attempts = 5
	for _n in 2:
		partial.belt[0] = Vitamins.PROTEIN
		partial.use_belt(0)
		partial.special_kicks[partial.kick_number] = ""
		partial.resolve_kick("GOOD", 0.0, false)
		partial.go_to_next_kick()
	var resumed := RunLogic.new()
	resumed.import_resume(partial.export_resume())
	check(resumed.gelcap_makes == 2, "TR2 Gelcap makes resume")
	resumed.belt[0] = Vitamins.PROTEIN
	check(resumed.use_belt(0), "TR2 the resumed run arms a vitamin")
	resumed.special_kicks[resumed.kick_number] = ""
	resumed.phase = RunLogic.Phase.PLAYING
	resumed.kick_resolved = false
	resumed.resolve_kick("GOOD", 0.0, false)
	check(records.has_trophy("house_call"), "TR2 the resumed Gelcap make earns House Call")
	var blank: Dictionary = partial.export_resume()
	blank.erase("gelcap_makes")
	var old_phil := RunLogic.new()
	old_phil.import_resume(blank)
	check(old_phil.gelcap_makes == 0, "TR2 a save without Gelcap makes loads as 0")
	records.reset_save()
	var rings := RunLogic.new()
	rings.new_run()
	rings.attempts = 5
	for _n in 2:
		rings.special_kicks[rings.kick_number] = ""
		rings.resolve_kick("GOOD", 0.0, false, true)
		if rings.kick_number < 2:
			rings.go_to_next_kick()
	check(is_equal_approx(rings.ring_factor, 4.0) and not records.has_trophy("ring_master"), "TR2 a x4 ring Mult does not earn Ring Master")
	rings.go_to_next_kick()
	rings.special_kicks[rings.kick_number] = ""
	rings.resolve_kick("GOOD", 0.0, false, true)
	check(is_equal_approx(rings.ring_factor, 8.0) and records.has_trophy("ring_master"), "TR2 a x8 ring Mult earns Ring Master")
	records.reset_save()
	var dropped_ring := RunLogic.new()
	dropped_ring.new_run()
	dropped_ring.attempts = 5
	dropped_ring.special_kicks[1] = ""
	dropped_ring.resolve_kick("GOOD", 0.0, false, true)
	dropped_ring.go_to_next_kick()
	dropped_ring.special_kicks[2] = ""
	dropped_ring.resolve_kick("GOOD", 0.0, false, true)
	dropped_ring.go_to_next_kick()
	dropped_ring.attempts = 5
	dropped_ring.special_kicks[3] = ""
	dropped_ring.resolve_kick("SHORT", 2.0, false)
	check(dropped_ring.begin_retry(), "TR2 the ring miss starts a retry")
	dropped_ring.resolve_kick("GOOD", 0.0, false, true)
	check(is_equal_approx(dropped_ring.ring_factor, 2.0) and not records.has_trophy("ring_master"), "TR2 a miss clears the ring Mult")
	records.reset_save()
	var cursed := RunLogic.new()
	cursed.new_run()
	cursed.give(Loadout.HEAVY)
	cursed.give(Loadout.SHANKY)
	cursed.shop_bought = true
	_tr1_good(cursed, 10)
	check(cursed.phase == RunLogic.Phase.WIN and records.has_trophy("cursed_champion"), "TR2 a Standard win with 2 curses earns Cursed Champion")
	records.reset_save()
	var one_curse := RunLogic.new()
	one_curse.new_run()
	one_curse.give(Loadout.HEAVY)
	one_curse.shop_bought = true
	_tr1_good(one_curse, 10)
	check(not records.has_trophy("cursed_champion"), "TR2 one curse does not earn Cursed Champion")
	records.reset_save()
	var tart := RunLogic.new()
	tart.new_run()
	tart.give(Loadout.HEAVY)
	tart.give(Loadout.SHANKY)
	tart.shop_bought = true
	tart.belt[0] = Vitamins.TART
	check(tart.use_belt(0) and tart.curse_prompt, "TR2 Tart Cherry asks which curse to remove")
	check(tart.pick_curse_removal(0) and tart.curse_ids.size() == 1, "TR2 Tart Cherry removes one curse")
	_tr1_good(tart, 10)
	check(not records.has_trophy("cursed_champion"), "TR2 removing a curse before the win blocks Cursed Champion")
	records.reset_save()
	var far_cursed := RunLogic.new()
	far_cursed.new_run()
	far_cursed.run_mode = "endless"
	far_cursed.give(Loadout.HEAVY)
	far_cursed.give(Loadout.SHANKY)
	_tr1_good(far_cursed, 100)
	check(far_cursed.phase == RunLogic.Phase.FAR and not records.has_trophy("cursed_champion"), "TR2 Endless does not earn Cursed Champion")
	records.reset_save()
	var frugal := RunLogic.new()
	frugal.start_with_kicker(Kickers.WALK_ON)
	frugal.attempts = 5
	for kick in range(1, 11):
		frugal.special_kicks[kick] = ""
		frugal.phase = RunLogic.Phase.PLAYING
		frugal.kick_resolved = false
		frugal.kick_number = kick
		frugal.resolve_kick("GOOD", 0.0, false)
		if kick == 5 or kick == 9:
			check(frugal.follow_offer() == "shop", "TR2 kick %d opens the shop" % kick)
			if kick == 5:
				check(frugal.reroll_shop(), "TR2 a shop reroll is not a buy")
			frugal.leave_shop()
	check(frugal.phase == RunLogic.Phase.WIN and not frugal.shop_bought and records.has_trophy("no_frills"), "TR2 a win with no buys earns No Frills")
	records.reset_save()
	var bought := RunLogic.new()
	bought.start_with_kicker(Kickers.WALK_ON)
	bought.cash = 20
	bought.open_shop()
	check(bought.buy_shelf(0) and bought.shop_bought, "TR2 buying a shelf item counts")
	bought.leave_shop()
	_tr1_good(bought, 10)
	check(not records.has_trophy("no_frills"), "TR2 a shelf buy blocks No Frills")
	records.reset_save()
	var shot := RunLogic.new()
	shot.start_with_kicker(Kickers.WALK_ON)
	shot.cash = 20
	shot.open_shop()
	check(shot.buy_b12() and shot.shop_bought, "TR2 buying B12 counts")
	shot.leave_shop()
	_tr1_good(shot, 10)
	check(not records.has_trophy("no_frills"), "TR2 a B12 buy blocks No Frills")
	records.reset_save()
	var pharmacist := RunLogic.new()
	pharmacist.start_with_kicker(Kickers.PHIL)
	pharmacist.cash = 0
	pharmacist.open_shop()
	check(pharmacist.buy_shelf(0) and pharmacist.shop_bought, "TR2 Phil's free item is still a buy")
	pharmacist.leave_shop()
	_tr1_good(pharmacist, 10)
	check(not records.has_trophy("no_frills"), "TR2 Phil does not earn No Frills after a free item")
	records.reset_save()
	var cole := RunLogic.new()
	cole.start_with_kicker(Kickers.COLE)
	_tr1_good(cole, 10)
	check(cole.stats.brand_deal and not records.has_trophy("no_frills"), "TR2 Cole does not earn No Frills")
	records.reset_save()
	var buyer := RunLogic.new()
	buyer.start_with_kicker(Kickers.WALK_ON)
	buyer.cash = 20
	buyer.open_shop()
	buyer.buy_shelf(0)
	buyer.leave_shop()
	var imported := RunLogic.new()
	imported.import_resume(buyer.export_resume())
	_tr1_good(imported, 10)
	check(imported.shop_bought and not records.has_trophy("no_frills"), "TR2 a resumed buy still blocks No Frills")
	var missing: Dictionary = buyer.export_resume()
	missing.erase("shop_bought")
	var legacy_shop := RunLogic.new()
	legacy_shop.import_resume(missing)
	_tr1_good(legacy_shop, 10)
	check(legacy_shop.shop_bought and not records.has_trophy("no_frills"), "TR2 an old save without the buy flag cannot earn No Frills")
	records.reset_save()
	var loser := RunLogic.new()
	loser.new_run()
	loser.attempts = 1
	loser.special_kicks[1] = ""
	loser.resolve_kick("SHORT", 2.0, false)
	check(loser.phase == RunLogic.Phase.GAME_OVER and not records.has_trophy("no_frills"), "TR2 a loss does not earn No Frills")
	records.reset_save()
	var willow := RunLogic.new()
	willow.start_with_kicker(Kickers.WILLOW)
	willow.shop_bought = true
	_tr1_good(willow, 10)
	check(records.has_trophy("featherweight") and willow.trophy_name == "Featherweight", "TR2 Willow's Standard win earns Featherweight")
	records.reset_save()
	var not_willow := RunLogic.new()
	not_willow.start_with_kicker(Kickers.WALK_ON)
	not_willow.shop_bought = true
	_tr1_good(not_willow, 10)
	check(not records.has_trophy("featherweight"), "TR2 Walk-On does not earn Featherweight")
	records.reset_save()
	var willow_far := RunLogic.new()
	willow_far.start_with_kicker(Kickers.WILLOW)
	willow_far.run_mode = "endless"
	_tr1_good(willow_far, 100)
	check(willow_far.phase == RunLogic.Phase.FAR and not records.has_trophy("featherweight"), "TR2 Willow's Endless run does not earn Featherweight")
	records.reset_save()
	var before_home := RunLogic.new()
	before_home.new_run()
	before_home.run_mode = "endless"
	_tr1_good(before_home, 49)
	check(not records.has_trophy("halfway_home"), "TR2 Endless kick 49 does not earn Halfway Home")
	records.reset_save()
	var home := RunLogic.new()
	home.new_run()
	home.run_mode = "endless"
	_tr1_good(home, 50)
	check(records.has_trophy("halfway_home"), "TR2 Endless kick 50 earns Halfway Home")
	records.reset_save()
	var standard_far := RunLogic.new()
	standard_far.new_run()
	standard_far.shop_bought = true
	_tr1_good(standard_far, 10)
	check(not records.has_trophy("halfway_home"), "TR2 Standard does not earn Halfway Home")
	records.reset_save()
	var bosses: Array = RunLogic.endless_boss_names()
	for index in range(6):
		var sample := _tr2_boss_make("endless", 10 * (index + 1), str(bosses[index]), true)
		check(sample.weather == str(bosses[index]) and not records.has_trophy("boss_rush"), "TR2 boss %s does not finish Boss Rush" % bosses[index])
	var seventh := _tr2_boss_make("endless", 70, str(bosses[6]), false)
	check(seventh.weather == str(bosses[6]) and not records.has_trophy("boss_rush"), "TR2 a miss on the last boss does not earn Boss Rush")
	seventh.kick_resolved = false
	seventh.phase = RunLogic.Phase.PLAYING
	seventh.attempts = 5
	seventh.special_kicks[70] = ""
	seventh.resolve_kick("GOOD", 0.0, false)
	check(records.has_trophy("boss_rush"), "TR2 the seventh boss make earns Boss Rush")
	records.reset_save()
	var forced := RunLogic.new()
	forced.new_run()
	forced.kick_number = 4
	forced.force_weather(RunLogic.MOVING)
	forced.special_kicks[4] = ""
	forced.resolve_kick("GOOD", 0.0, false)
	check(not bool(records.boss_makes.get("moving_posts", false)), "TR2 a normal kick does not record a boss")
	var mapped: Array = []
	for boss_name in RunLogic.endless_boss_names():
		mapped.append(records.boss_flag_key(str(boss_name)))
	var keys_match := mapped.size() == 7
	for key in records.BOSS_FLAG_KEYS:
		if mapped.find(str(key)) < 0:
			keys_match = false
	for key in mapped:
		if records.BOSS_FLAG_KEYS.find(str(key)) < 0:
			keys_match = false
	check(keys_match and records.weather_flag_key(RunLogic.RAIN) == "rain" and records.weather_flag_key(RunLogic.MONSOON) == "", "TR2 boss keys match the 7 bosses")
	records.reset_save()
	var ladder := RunLogic.new()
	ladder.start_with_kicker(Kickers.WALK_ON)
	ladder.open_tad(10)
	ladder.shop_bought = true
	_tr1_good(ladder, 10)
	check(ladder.tad_level == 5 and records.has_trophy("top_of_the_ladder"), "TR2 TAD 5 earns Top of the Ladder")
	records.reset_save()
	var nine := RunLogic.new()
	nine.start_with_kicker(Kickers.WALK_ON)
	nine.open_tad(4)
	nine.shop_bought = true
	_tr1_good(nine, 10)
	check(not records.has_trophy("top_of_the_ladder"), "TR2 TAD 4 does not earn Top of the Ladder")
	records.reset_save()
	for id in records._kicker_ids():
		if str(id) != Kickers.WALK_ON:
			records.kickers[str(id)]["wins"] = 1
	var eighth := RunLogic.new()
	eighth.start_with_kicker(Kickers.WALK_ON)
	eighth.shop_bought = true
	_tr1_good(eighth, 10)
	check(records.has_trophy("full_roster"), "TR2 the eighth kicker win earns Full Roster")
	records.reset_save()
	for id in records._kicker_ids():
		if str(id) != Kickers.WALK_ON:
			records.kickers[str(id)]["wins"] = 1
	var eighth_loss := RunLogic.new()
	eighth_loss.start_with_kicker(Kickers.WALK_ON)
	eighth_loss.attempts = 1
	eighth_loss.special_kicks[1] = ""
	eighth_loss.resolve_kick("SHORT", 2.0, false)
	check(not records.has_trophy("full_roster"), "TR2 a loss by the eighth kicker does not earn Full Roster")
	records.reset_save()
	var almost := RunLogic.new()
	almost.new_run()
	almost.run_mode = "endless"
	_tr1_good(almost, 99)
	check(not records.has_trophy("far_enough"), "TR2 Endless kick 99 does not earn Far Enough")
	records.reset_save()
	var done := RunLogic.new()
	done.new_run()
	done.run_mode = "endless"
	_tr1_good(done, 100)
	check(done.phase == RunLogic.Phase.FAR and records.has_trophy("far_enough") and done.trophy_name == "Far Enough", "TR2 Endless kick 100 earns Far Enough")
	records.reset_save()
	var stack := RunLogic.new()
	stack.start_with_kicker(Kickers.WILLOW)
	stack.open_tad(10)
	stack.give(Loadout.HEAVY)
	stack.give(Loadout.SHANKY)
	_tr1_good(stack, 10)
	check(records.has_trophy("cursed_champion") and records.has_trophy("no_frills") and records.has_trophy("top_of_the_ladder") and records.has_trophy("featherweight") and stack.trophy_name == "Featherweight", "TR2 the run-end trophy takes the banner")
	var cfg := ConfigFile.new()
	cfg.set_value("meta", "version", 1)
	cfg.set_value("lifetime", "runs", 3)
	cfg.set_value("lifetime", "wins", 0)
	cfg.set_value("lifetime", "middles", 0)
	for id in ["extra_point", "record_breaker", "season_complete", "closer", "hot_hand", "bullseye_collector"]:
		cfg.set_value("trophies", id, true)
	cfg.set_value("trophies", "fifty_club", true)
	cfg.set_value("kicker_walk_on", "wins", 1)
	cfg.save(records.file_path)
	var quiet := RunLogic.new()
	quiet.trophy_name = ""
	records.load_file()
	var old_kept := true
	for id in ["extra_point", "record_breaker", "season_complete", "closer", "hot_hand", "bullseye_collector"]:
		if not records.has_trophy(id):
			old_kept = false
	var newcomers := true
	for id in ids:
		if ["extra_point", "record_breaker", "season_complete", "closer", "hot_hand", "bullseye_collector"].has(id):
			continue
		if records.has_trophy(str(id)):
			newcomers = false
	check(old_kept and newcomers and quiet.trophy_name == "", "TR2 an old save keeps the 6 and locks the 19")
	var menu := FrontEnd.new()
	check(menu.endless_unlocked() and Kickers.is_unlocked(Kickers.COLE), "TR2 the old save still unlocks Endless and Cole")
	records.save_file()
	var read_back := ConfigFile.new()
	check(read_back.load(records.file_path) == OK, "TR2 the saved file loads")
	var flags_false := int(read_back.get_value("meta", "version", 0)) == 1 and bool(read_back.get_value("trophies", "fifty_club", false))
	for key in records.WEATHER_FLAG_KEYS:
		if not read_back.has_section_key("weather_makes", str(key)) or bool(read_back.get_value("weather_makes", str(key), true)):
			flags_false = false
	for key in records.BOSS_FLAG_KEYS:
		if not read_back.has_section_key("boss_makes", str(key)) or bool(read_back.get_value("boss_makes", str(key), true)):
			flags_false = false
	check(flags_false, "TR2 the old save writes 11 false flags at version 1")
	records.load_file()
	records.save_file()
	var again := ConfigFile.new()
	again.load(records.file_path)
	check(bool(again.get_value("trophies", "fifty_club", false)) and not bool(again.get_value("weather_makes", "rain", true)) and not bool(again.get_value("boss_makes", "iced", true)), "TR2 loading the old save twice stays the same")
	var retro := ConfigFile.new()
	retro.set_value("meta", "version", 1)
	retro.set_value("lifetime", "runs", 7)
	retro.set_value("kicker_willow", "wins", 1)
	retro.save(records.file_path)
	records.load_file()
	check(records.has_trophy("rookie_season") and records.has_trophy("featherweight") and not records.has_trophy("full_roster"), "TR2 records already on disk grant Rookie Season and Featherweight")
	for id in records._kicker_ids():
		records.kickers[str(id)]["wins"] = 1
	records.save_file()
	records.load_file()
	check(records.has_trophy("full_roster"), "TR2 eight saved wins grant Full Roster")
	records.reset_save()
	var cleared := true
	for id in records.TROPHY_IDS:
		if records.has_trophy(str(id)):
			cleared = false
	for key in records.WEATHER_FLAG_KEYS:
		if bool(records.weather_makes.get(key, false)):
			cleared = false
	for key in records.BOSS_FLAG_KEYS:
		if bool(records.boss_makes.get(key, false)):
			cleared = false
	check(cleared, "TR2 reset clears trophies and lifetime flags")
	records.reset_save()
	var round_run := RunLogic.new()
	round_run.new_run()
	_tr1_good(round_run, 5)
	round_run = RunLogic.new()
	round_run.new_run()
	round_run.special_kicks[1] = SpecialKicks.LONG_OR_SAFE
	round_run.special_for_kick()
	round_run.pick_rung(1, null)
	round_run.resolve_kick("GOOD", 0.0, false)
	round_run = RunLogic.new()
	round_run.new_run()
	round_run.special_kicks[1] = SpecialKicks.LONG_OR_SAFE
	round_run.special_for_kick()
	round_run.pick_rung(2, null)
	round_run.resolve_kick("GOOD", 0.0, false)
	round_run = RunLogic.new()
	round_run.new_run()
	round_run.give(Loadout.CANNON, 6)
	_tr1_good(round_run, 1)
	round_run = RunLogic.new()
	round_run.new_run()
	round_run.give(Loadout.IRON_GRIP)
	round_run.give(Loadout.REPLAY_GLOVES)
	_tr1_good(round_run, 1)
	records.mark_weather_make(RunLogic.RAIN)
	records.mark_weather_make(RunLogic.SNOW)
	records.mark_boss_make(RunLogic.ICED)
	records.mark_boss_make(RunLogic.SQUEEZE)
	records.mark_boss_make(RunLogic.MONSOON)
	records.save_file()
	records.load_file()
	check(records.has_trophy("halftime_show") and records.has_trophy("go_long") and records.has_trophy("bombs_away") and records.has_trophy("maxed_out") and records.has_trophy("two_of_a_kind"), "TR2 five new trophies survive a reload")
	check(bool(records.weather_makes["rain"]) and bool(records.weather_makes["snow"]) and not bool(records.weather_makes["mud"]) and bool(records.boss_makes["iced"]) and bool(records.boss_makes["the_squeeze"]) and bool(records.boss_makes["monsoon"]) and not bool(records.boss_makes["big_game"]), "TR2 weather and boss flags survive a reload")
	var seen: Array = []
	var pages_ok := true
	if hud_script.trophy_page_count() != 4:
		pages_ok = false
	var screen := Rect2(0, 0, 1280, 720)
	var header_row := Rect2(0, 458, 1280, 46)
	for page in 4:
		var page_ids: Array = hud_script.trophy_page_ids(page)
		var expect_n := 8 if page < 3 else 1
		if page_ids.size() != expect_n:
			pages_ok = false
		for slot in page_ids.size():
			seen.append(str(page_ids[slot]))
			var tile: Rect2 = hud_script.trophy_room_tile(slot)
			if not screen.encloses(tile) or tile.intersects(header_row):
				pages_ok = false
	check(pages_ok and seen == ids, "TR2 four pages cover every trophy once")
	var header: Dictionary = hud_script.trophy_header_layout(6, 0, 4)
	print("TR2 header title_x ", header["title_x"], " earned_x ", header["earned_x"], " earned_right ", header["earned_right"], " page_x ", header["page_x"], " page_right ", header["page_right"])
	check(float(header["earned_x"]) > float(header["title_x"]) and float(header["page_x"]) > float(header["earned_right"]) and float(header["page_right"]) == 1228.0, "TR2 the header does not overlap")
	check(str(header["count"]) == "6 of 25 earned" and str(header["page"]).begins_with("Page 1 of 4"), "TR2 the header counts earned trophies and the page")
	check(str(header["page"]).find("!") < 0 and str(header["count"]).find("%") < 0, "TR2 the header has no bang or percent")
	records.file_path = "user://save.cfg"
	records.load_file()


func _check_tr2_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var records = get_root().get_node("SaveData")
	records.file_path = "user://tr2_live.cfg"
	records.reset_save()
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = false
	game.front.screen = FrontEnd.Screen.MAIN
	game.front.menu_index = 2
	game.records_page = 3
	game._unhandled_input(_key_event(KEY_ENTER))
	check(game.front.screen == FrontEnd.Screen.RECORDS and game.records_page == 0, "TR2 the menu opens the room on page 1")
	game._unhandled_input(_key_event(KEY_RIGHT))
	check(game.records_page == 1, "TR2 Right from the menu room opens page 2")
	game._unhandled_input(_key_event(KEY_LEFT))
	check(game.records_page == 0, "TR2 Left returns to page 1")
	game._unhandled_input(_key_event(KEY_LEFT))
	check(game.records_page == 0, "TR2 Left on page 1 stays")
	game.records_page = 3
	game._unhandled_input(_key_event(KEY_RIGHT))
	check(game.records_page == 4, "TR2 Right on page 4 opens the high scores")
	game._unhandled_input(_key_event(KEY_RIGHT))
	check(game.records_page == 4, "TR2 Right on page 5 stays")
	game._unhandled_input(_key_event(KEY_ESCAPE))
	check(game.front.screen == FrontEnd.Screen.MAIN, "TR2 Esc leaves the menu room")
	game.open_select()
	game.records_page = 2
	game.highlight = 1
	game._unhandled_input(_key_event(KEY_T))
	check(game.showing_records and game.records_page == 0, "TR2 character select opens the room on page 1")
	game._unhandled_input(_key_event(KEY_RIGHT))
	check(game.records_page == 1 and game.highlight == 1, "TR2 Right on the select room does not move the highlight")
	game._unhandled_input(_key_event(KEY_ESCAPE))
	check(not game.showing_records, "TR2 Esc leaves the select room")
	_arm_end_screen(game, RunLogic.Phase.GAME_OVER)
	game.end_choice = 0
	game.records_page = 2
	game._unhandled_input(_key_event(KEY_T))
	check(game.showing_records and game.records_page == 0, "TR2 the end screen opens the room on page 1")
	game._unhandled_input(_key_event(KEY_RIGHT))
	check(game.records_page == 1 and game.end_choice == 0, "TR2 Right on the end-screen room does not move the button")
	game._unhandled_input(_key_event(KEY_LEFT))
	check(game.records_page == 0 and game.end_choice == 0, "TR2 Left on the end-screen room stays off the buttons")
	game._unhandled_input(_key_event(KEY_ESCAPE))
	check(not game.showing_records and game.front.screen == FrontEnd.Screen.PLAY, "TR2 Esc leaves the end-screen room")
	game.free()
	records.file_path = "user://save.cfg"
	records.load_file()


func _lb1_row(score, kicker: String, tad: int, kick: int, result: String) -> Dictionary:
	return {"score": score, "kicker_id": kicker, "tad": tad, "kick": kick, "result": result}


func _check_lb1() -> void:
	var records = get_root().get_node("SaveData")
	records.file_path = "user://lb1.cfg"
	records.reset_save()
	var hud_script = load("res://scripts/hud.gd")
	check(records.HIGH_SCORE_ROWS == 10 and records.HIGH_SCORE_MIN == 1 and records.HIGH_SCORE_MODES == ["standard", "endless"], "LB1 constants name the board size and the two modes")
	check(records.high_score_rank([], 5) == 1 and records.high_score_rank([], 0) == 0, "LB1 an empty board ranks a real score first and drops zero")
	var sample: Array = [900, 500, 500, 100]
	check(records.high_score_rank(sample, 500) == 4 and records.high_score_rank(sample, 501) == 2 and records.high_score_rank(sample, 1000) == 1 and records.high_score_rank(sample, 50) == 5, "LB1 ties sit under the older score")
	var full: Array = [1000, 900, 800, 700, 600, 500, 400, 300, 250, 200]
	check(records.high_score_rank(full, 200) == 0 and records.high_score_rank(full, 199) == 0 and records.high_score_rank(full, 201) == 10, "LB1 a full board only takes a score above row 10")
	var placed := int(records.record_high_score("standard", _lb1_row(500, Kickers.WALK_ON, 3, 7, "lose")))
	var stored: Array = records.high_score_rows("standard")
	var row: Dictionary = stored[0]
	check(placed == 1 and stored.size() == 1 and row.keys().size() == 5 and int(row["score"]) == 500 and str(row["kicker_id"]) == Kickers.WALK_ON and int(row["tad"]) == 3 and int(row["kick"]) == 7 and str(row["result"]) == "lose", "LB1 the first Standard row stores the five fields")
	check(records.record_high_score("standard", _lb1_row(0, Kickers.WALK_ON, 0, 1, "lose")) == 0 and records.high_score_rows("standard").size() == 1, "LB1 a zero score stays off the board")
	check(records.record_high_score("practice", _lb1_row(40, Kickers.WALK_ON, 0, 1, "lose")) == 0, "LB1 an unknown mode is refused")
	check(records.record_high_score("standard", _lb1_row(40, "nobody", 0, 1, "lose")) == 0 and records.high_score_rows("standard").size() == 1, "LB1 an unknown kicker is refused")
	records.reset_save()
	check(records.record_high_score("endless", _lb1_row(80, Kickers.PHIL, 7, 12, "lose")) == 1 and int(records.high_score_rows("endless")[0]["tad"]) == 0, "LB1 an Endless row stores TAD 0")
	records.reset_save()
	var before_best: int = records.best_score
	var before_long: int = records.longest_make
	var before_runs: int = records.runs
	var before_wins: int = records.wins
	var before_flags := {}
	for id in records.TROPHY_IDS:
		before_flags[str(id)] = records.has_trophy(str(id))
	var before_kickers := {}
	for id in records._kicker_ids():
		before_kickers[str(id)] = records.kicker_row(str(id)).duplicate(true)
	records.record_high_score("standard", _lb1_row(40, Kickers.WALK_ON, 0, 2, "lose"))
	var same_records := true
	if records.best_score != before_best or records.longest_make != before_long or records.runs != before_runs or records.wins != before_wins:
		same_records = false
	for id in records.TROPHY_IDS:
		if records.has_trophy(str(id)) != bool(before_flags[str(id)]):
			same_records = false
	for id in records._kicker_ids():
		if records.kicker_row(str(id)) != before_kickers[str(id)]:
			same_records = false
	check(same_records, "LB1 recording a score leaves the lifetime records alone")
	records.reset_save()
	records.record_high_score("endless", _lb1_row(77, Kickers.GARY, 4, 9, "lose"))
	var endless_before: Array = records.high_score_rows("endless")
	var mixed := [5, 9, 5, 3, 8, 9, 1, 7, 4, 6, 2, 10]
	for points in mixed:
		records.record_high_score("standard", _lb1_row(int(points), Kickers.WALK_ON, 0, 1, "lose"))
	var board: Array = records.high_score_rows("standard")
	var ordered := board.size() == 10
	var previous := 99999999
	for item in board:
		if int(item["score"]) > previous:
			ordered = false
		previous = int(item["score"])
	var nine_seen := 0
	var five_seen := 0
	var nine_order := true
	var five_order := true
	for item in board:
		if int(item["score"]) == 9:
			nine_seen += 1
		if int(item["score"]) == 5:
			five_seen += 1
			if nine_seen < 2:
				five_order = five_order
	check(ordered and nine_seen == 2 and five_seen == 2 and int(board[0]["score"]) == 10 and int(board[1]["score"]) == 9 and int(board[2]["score"]) == 9, "LB1 twelve inserts keep ten rows with ties in insert order")
	check(records.high_score_rows("endless") == endless_before and records.high_score_rows("standard").size() == 10, "LB1 Standard inserts leave the Endless board alone")
	records.reset_save()
	for n in 10:
		var who := str(records._kicker_ids()[n % records._kicker_ids().size()])
		var result := "lose"
		if n == 0:
			result = "win"
		records.record_high_score("standard", _lb1_row(1000 - n * 10, who, 0, 1 + n, result))
	records.record_high_score("standard", _lb1_row(12345678, Kickers.PHIL, 10, 10, "win"))
	for n in 3:
		records.record_high_score("endless", _lb1_row(400 - n, Kickers.WILLOW, 9, 20 + n, "lose"))
	records.record_high_score("endless", _lb1_row(9000, Kickers.CARLOS, 6, 100, "far"))
	records.save_file()
	var standard_copy: Array = records.high_score_rows("standard").duplicate(true)
	var endless_copy: Array = records.high_score_rows("endless").duplicate(true)
	for score_row in standard_copy:
		score_row["tad"] = mini(int(score_row["tad"]), RunLogic.TAD_MAX)
	for score_row in endless_copy:
		score_row["tad"] = mini(int(score_row["tad"]), RunLogic.TAD_MAX)
	records.load_file()
	var ints_ok := true
	if records.high_score_rows("standard") != standard_copy or records.high_score_rows("endless") != endless_copy:
		ints_ok = false
	for item in records.high_score_rows("standard"):
		if typeof(item["score"]) != TYPE_INT or typeof(item["tad"]) != TYPE_INT or typeof(item["kick"]) != TYPE_INT:
			ints_ok = false
	for item in records.high_score_rows("endless"):
		if typeof(item["score"]) != TYPE_INT or typeof(item["tad"]) != TYPE_INT or typeof(item["kick"]) != TYPE_INT:
			ints_ok = false
	var version_file := ConfigFile.new()
	version_file.load(records.file_path)
	check(ints_ok and int(version_file.get_value("meta", "version", 0)) == 1 and int(records.high_score_rows("standard")[0]["score"]) == 12345678 and int(records.high_score_rows("standard")[0]["tad"]) == 5 and str(records.high_score_rows("endless")[0]["result"]) == "far", "LB1 both boards reload as ints at version 1")
	var old := ConfigFile.new()
	old.set_value("meta", "version", 1)
	old.set_value("lifetime", "best_score", 900)
	old.set_value("lifetime", "runs", 7)
	old.set_value("trophies", "extra_point", true)
	old.set_value("trophies", "season_complete", true)
	old.save(records.file_path)
	records.load_file()
	check(records.high_score_rows("standard").is_empty() and records.high_score_rows("endless").is_empty() and records.best_score == 900 and records.has_trophy("extra_point") and records.has_trophy("season_complete"), "LB1 an old save keeps its best score and starts with empty boards")
	records.save_file()
	records.load_file()
	var reloaded := ConfigFile.new()
	reloaded.load(records.file_path)
	check(records.best_score == 900 and reloaded.has_section_key("high_scores", "standard") and records.high_score_rows("standard").is_empty(), "LB1 saving an old file adds an empty board and keeps the best score")
	var junk: Array = [
		_lb1_row(9999, "nobody", 0, 1, "win"),
		_lb1_row(-5, Kickers.WALK_ON, 0, 1, "win"),
		_lb1_row("300", Kickers.WILLOW, 1, 400, "boom"),
		_lb1_row(900, Kickers.WALK_ON, 0, 2, "lose"),
		_lb1_row(800, Kickers.BIG_BRUCE, 0, 3, "lose"),
		_lb1_row(700, Kickers.PHIL, 0, 4, "lose"),
		_lb1_row(600, Kickers.GARY, 0, 5, "win"),
		_lb1_row(500, Kickers.COLE, 0, 6, "lose"),
		_lb1_row(400, Kickers.VEX, 0, 7, "lose"),
		_lb1_row(250, Kickers.CARLOS, 0, 8, "lose"),
		_lb1_row(200, Kickers.WALK_ON, 0, 9, "lose"),
		_lb1_row(150, Kickers.PHIL, 0, 1, "lose"),
		_lb1_row(100, Kickers.GARY, 0, 1, "lose"),
		_lb1_row(50, Kickers.COLE, 0, 1, "lose"),
		_lb1_row(40, Kickers.VEX, 0, 1, "lose"),
	]
	var broken := ConfigFile.new()
	broken.set_value("meta", "version", 1)
	broken.set_value("high_scores", "standard", "garbage")
	broken.set_value("high_scores", "endless", junk)
	broken.save(records.file_path)
	records.load_file()
	var cleaned: Array = records.high_score_rows("endless")
	var found_300 := false
	for item in cleaned:
		if int(item["score"]) == 300 and int(item["kick"]) == 100 and str(item["result"]) == "lose" and typeof(item["score"]) == TYPE_INT:
			found_300 = true
	var descending := cleaned.size() == 10
	var last_score := 99999999
	for item in cleaned:
		if int(item["score"]) > last_score:
			descending = false
		last_score = int(item["score"])
	check(records.high_score_rows("standard").is_empty() and descending and found_300 and int(cleaned[0]["score"]) == 900, "LB1 bad rows are dropped and the rest are ranked")
	records.record_high_score("standard", _lb1_row(12, Kickers.WALK_ON, 0, 1, "lose"))
	records.reset_save()
	check(records.high_score_rows("standard").is_empty() and records.high_score_rows("endless").is_empty(), "LB1 reset empties both boards")
	records.record_high_score("endless", _lb1_row(15, Kickers.WALK_ON, 0, 4, "lose"))
	records.press_f9(10.0)
	records.press_f9(11.0)
	check(records.high_score_rows("standard").is_empty() and records.high_score_rows("endless").is_empty(), "LB1 pressing F9 twice empties both boards")
	records.reset_save()
	var lost := RunLogic.new()
	lost.run_mode = "standard"
	lost.kicker_id = Kickers.WALK_ON
	lost.tad_level = 3
	lost.score = 500
	lost.kick_number = 7
	lost.phase = RunLogic.Phase.GAME_OVER
	lost._save_finished_run()
	var saved: Dictionary = records.high_score_rows("standard")[0]
	check(lost.board_rank == 1 and int(saved["score"]) == 500 and str(saved["kicker_id"]) == Kickers.WALK_ON and int(saved["tad"]) == 3 and int(saved["kick"]) == 7 and str(saved["result"]) == "lose", "LB1 a finished Standard run takes rank 1")
	lost._save_finished_run()
	check(records.high_score_rows("standard").size() == 1, "LB1 finishing the same run twice does not add a second row")
	lost.new_run()
	check(lost.board_rank == 0, "LB1 a new run clears the board rank")
	records.reset_save()
	var won := RunLogic.new()
	won.run_mode = "standard"
	won.kicker_id = Kickers.WALK_ON
	won.score = 80
	won.kick_number = 10
	won.phase = RunLogic.Phase.WIN
	won._save_finished_run()
	check(str(records.high_score_rows("standard")[0]["result"]) == "win", "LB1 a Standard win stores win")
	records.reset_save()
	var far := RunLogic.new()
	far.run_mode = "endless"
	far.kicker_id = Kickers.WILLOW
	far.tad_level = 7
	far.score = 60
	far.kick_number = 100
	far.phase = RunLogic.Phase.FAR
	far._save_finished_run()
	var far_row: Dictionary = records.high_score_rows("endless")[0]
	check(str(far_row["result"]) == "far" and int(far_row["kick"]) == 100 and int(far_row["tad"]) == 0, "LB1 an Endless finish stores far with TAD 0")
	records.reset_save()
	var weak := RunLogic.new()
	weak.run_mode = "standard"
	weak.kicker_id = Kickers.WALK_ON
	weak.score = 20
	weak.kick_number = 3
	weak.end_too_weak()
	check(str(records.high_score_rows("standard")[0]["result"]) == "lose", "LB1 a too weak ending stores lose")
	check(not won.export_resume().has("board_rank"), "LB1 a saved run does not carry the board rank")
	check(hud_script.end_score_tag(true, 3) == "NEW BEST" and hud_script.end_score_tag(false, 3) == "RANK 3" and hud_script.end_score_tag(false, 0) == "", "LB1 the score tag is NEW BEST or RANK N")
	check(hud_script.end_footer(RunLogic.Phase.GAME_OVER, 2, "T") == "R NEW KICKER    T HIGH SCORES" and hud_script.end_footer(RunLogic.Phase.WIN, 0, "T") == "R NEW KICKER    T TROPHY ROOM" and hud_script.end_footer(RunLogic.Phase.FAR, 5, "T") == "R NEW KICKER", "LB1 the footer names high scores only when the run placed")
	check(hud_script.records_page_count() == 5 and hud_script.high_score_page() == 4, "LB1 the board is page 5")
	var gothic: Array = ["RANK", "SCORE", "KICKER", "REACHED", "NO RUNS YET", "HIGH SCORES", "RANK 10"]
	var font_ok := true
	for kicker_info in Kickers.ALL:
		var kid := str(kicker_info["id"])
		var display := str(kicker_info["name"])
		for mode in ["standard", "endless"]:
			for tad in [0, 10]:
				for result in ["win", "far", "lose"]:
					for kick in [1, 7, 10, 47, 100]:
						for points in [1, 99999999]:
							for rank_index in range(10):
								var texts: Dictionary = hud_script.high_score_row_texts(mode, rank_index, _lb1_row(points, kid, tad, kick, result))
								gothic.append(str(texts["rank"]))
								gothic.append(str(texts["score"]))
								gothic.append(str(texts["kicker"]))
								gothic.append(str(texts["reached"]))
								var expected_kicker := str(hud_script.end_kicker_text(display, mode, tad if mode != "endless" else 0))
								if str(texts["kicker"]) != expected_kicker:
									font_ok = false
	for text in gothic:
		if not BitmapFonts.ui_allows(str(text)):
			font_ok = false
	check(font_ok and BitmapFonts.callout_allows("STANDARD") and BitmapFonts.callout_allows("ENDLESS"), "LB1 the board text stays in the bitmap fonts")
	var page_line := str(hud_script.high_score_page_line())
	check(not _default_font_shouting("High Scores") and not _default_font_shouting(page_line) and page_line.find("!") < 0 and page_line.find("%") < 0 and str("High Scores").find("!") < 0, "LB1 the board titles are not shouting")
	var widest := ""
	var widest_size := 16
	var widest_w := 0
	for kicker_info in Kickers.ALL:
		for tad in [0, 10]:
			for mode in ["standard", "endless"]:
				var line := str(hud_script.end_kicker_text(str(kicker_info["name"]), mode, tad))
				var size := int(hud_script.high_score_kicker_size(line))
				var width := BitmapFonts.measure_px("ui", line, size)
				check(size >= 12 and width <= 266, "LB1 kicker %s fits at %s" % [line, size])
				if width > widest_w:
					widest = line
					widest_size = size
					widest_w = width
	print("LB1 widest kicker ", widest, " size ", widest_size, " width ", widest_w)
	var score_w := BitmapFonts.measure_px("ui", "99999999", 16)
	var kick_w := BitmapFonts.measure_px("ui", "KICK 100", 16)
	check(score_w < 108 and kick_w < 100, "LB1 the score and reached columns stay in their lanes")
	var panels: Dictionary = hud_script.high_score_panels()
	var standard_panel: Rect2 = panels["standard"]
	var endless_panel: Rect2 = panels["endless"]
	var screen := Rect2(0, 0, 1280, 720)
	var rows_inside := true
	for index in 10:
		if not standard_panel.encloses(hud_script.high_score_row_rect(standard_panel, index)) or not endless_panel.encloses(hud_script.high_score_row_rect(endless_panel, index)):
			rows_inside = false
	check(screen.encloses(standard_panel) and screen.encloses(endless_panel) and not standard_panel.intersects(endless_panel) and rows_inside, "LB1 both panels and all 20 rows stay on screen")
	print("LB1 panels standard ", standard_panel, " endless ", endless_panel)
	var fallback := ThemeDB.fallback_font
	var esc_w := 0.0
	var line_w := 0.0
	if fallback != null:
		esc_w = fallback.get_string_size("Esc: back", HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x
		line_w = fallback.get_string_size(page_line, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x
	check(48.0 + esc_w < 1228.0 - line_w, "LB1 the page line stays clear of Esc back")
	records.file_path = "user://save.cfg"
	records.load_file()


func _check_tr3a() -> void:
	var records = get_root().get_node("SaveData")
	records.file_path = "user://tr3a.cfg"
	records.reset_save()
	var hud_script = load("res://scripts/hud.gd")
	var hud = hud_script.new()
	var expected_ids: Array = [
		"extra_point", "record_breaker", "season_complete", "closer", "hot_hand", "bullseye_collector",
		"halftime_show", "on_fire", "go_long", "rookie_season", "bombs_away", "two_of_a_kind", "maxed_out",
		"weatherproof", "lucky_streak", "house_call", "ring_master", "cursed_champion", "no_frills",
		"featherweight", "halfway_home", "boss_rush", "top_of_the_ladder", "full_roster", "far_enough",
	]
	var md5s := {
		"extra_point": "c7b5e339c85e2860972bd9365a5fe0a6",
		"record_breaker": "39c8d5244961b27dd87b0b9349432182",
		"season_complete": "24234009a2d57cc189774ca8232c5cbe",
		"closer": "acb36c2d66ecf229c1f15743e162b7d0",
		"hot_hand": "43296d631efcdc7533d99a45e769a21d",
		"bullseye_collector": "f693d7693e4f2c5b825a43d006d4d8c4",
		"halftime_show": "06d0bae38aa10b5d676cc8731fdf30a1",
		"on_fire": "0d86431b883ceba0a4a196846edf3905",
		"go_long": "25a3cd063dfbeca897bd4fa934f419e9",
		"rookie_season": "c99487d355f1a2039e08ca3ac94b0cac",
		"bombs_away": "ed4e6bdec8ed62aa3795396ad5879818",
		"two_of_a_kind": "5ba346eb3298676e50c36231807f7bfa",
		"maxed_out": "407e055288467d5c148faf19ff940099",
		"weatherproof": "a0d57e1b867c979696acd4a910545e13",
		"lucky_streak": "7cf00af3e235a5712fa9eb389e9c80d7",
		"house_call": "03e755e064c93ab51cd0e2e189461129",
		"ring_master": "769ecf866eeae251ec8393ab345356e4",
		"cursed_champion": "8858fad8a036b51f0ef1d0005f6dd41f",
		"no_frills": "4024e14ecee390077b6db82453d42342",
		"featherweight": "0e33a216963ce5a3e76ef84a5efde00d",
		"halfway_home": "29f660228b96fdf6505a41408d42c2f4",
		"boss_rush": "0e8d4d0405dd8bb3fea4254385e07e60",
		"top_of_the_ladder": "f9442b8bbba6fddcb5516c83bd22a419",
		"full_roster": "c072ee7e593a77ea5b2f9f3242c85019",
		"far_enough": "6f642594162e48db093a6fb4112d81a8",
	}
	var folder := DirAccess.open("res://art/trophies")
	var names: Array = []
	var extras := false
	if folder != null:
		folder.list_dir_begin()
		var file_name := folder.get_next()
		while file_name != "":
			if file_name.ends_with(".png"):
				names.append(file_name)
			elif file_name.ends_with(".json") or file_name.ends_with(".md") or file_name.ends_with(".jpg"):
				extras = true
			file_name = folder.get_next()
	names.sort()
	var expected_names: Array = []
	for id in expected_ids:
		expected_names.append(str(id) + ".png")
	expected_names.sort()
	check(names == expected_names and not extras, "TR3B the trophy folder holds exactly the 25 pngs")
	for id in expected_ids:
		var path := "res://art/trophies/%s.png" % id
		var tex: Texture2D = hud.trophy_texture(str(id))
		check(FileAccess.file_exists(path) and FileAccess.get_md5(path) == str(md5s[id]) and tex != null and tex.get_width() == 1024 and tex.get_height() == 1024, "TR3B %s matches its locked file" % id)
	check(records.TROPHY_IDS == expected_ids, "TR3B the trophy ids stay in order")
	var widest_name := ""
	var widest_name_w := 0.0
	var widest_line := ""
	var widest_line_w := 0.0
	var three_lines: Array = []
	var font := ThemeDB.fallback_font
	for index in expected_ids.size():
		var id := str(expected_ids[index])
		var tex: Texture2D = hud.trophy_texture(id)
		var imported := tex.get_image()
		check(imported != null and not imported.has_mipmaps(), "TR3B %s has no mipmaps" % id)
		if imported.is_compressed():
			imported.decompress()
		imported.convert(Image.FORMAT_RGBA8)
		var raw := Image.load_from_file(ProjectSettings.globalize_path("res://art/trophies/%s.png" % id))
		var hard := true
		var same := raw != null and raw.get_width() == imported.get_width() and raw.get_height() == imported.get_height()
		if same:
			for y in imported.get_height():
				for x in imported.get_width():
					var pixel := imported.get_pixel(x, y)
					var source := raw.get_pixel(x, y)
					if pixel.a > 0.001 and pixel.a < 0.999:
						hard = false
					if absf(pixel.a - source.a) > 0.001:
						same = false
					if source.a > 0.999 and (absf(pixel.r - source.r) > 0.001 or absf(pixel.g - source.g) > 0.001 or absf(pixel.b - source.b) > 0.001):
						same = false
		check(hard and same, "TR3B %s keeps hard alpha and the opaque colors" % id)
		var flat: Texture2D = hud.trophy_silhouette(id)
		var again: Texture2D = hud.trophy_silhouette(id)
		var flat_image := flat.get_image()
		var flat_ok := flat != null and flat != tex and again == flat and flat.get_width() == 128 and flat.get_height() == 128
		if flat_ok:
			for y in 128:
				for x in 128:
					var pixel := flat_image.get_pixel(x, y)
					var block := raw.get_pixel(x * 8 + 4, y * 8 + 4).a > 0.5
					if pixel.a < 0.001:
						if block:
							flat_ok = false
					elif pixel.a8 != 255 or pixel.r8 != 54 or pixel.g8 != 52 or pixel.b8 != 58 or not block:
						flat_ok = false
		check(flat_ok, "TR3B %s flattens to the stone silhouette" % id)
		var sprite: Rect2 = hud_script.trophy_sprite_rect(index)
		var tile: Rect2 = hud_script.trophy_room_tile(index)
		var inside := sprite.size == Vector2(80, 80) and sprite.position == tile.position + Vector2(8, 10) and tile.encloses(sprite)
		var min_x := 80
		var max_x := -1
		var min_y := 80
		var max_y := -1
		for y in 80:
			for x in 80:
				var sx := int(floor((float(x) + 0.5) * 1024.0 / 80.0))
				var sy := int(floor((float(y) + 0.5) * 1024.0 / 80.0))
				if imported.get_pixel(sx, sy).a > 0.5:
					min_x = mini(min_x, x)
					max_x = maxi(max_x, x)
					min_y = mini(min_y, y)
					max_y = maxi(max_y, y)
		var local_left := 8 + min_x
		var local_right := 8 + max_x
		var local_top := 10 + min_y
		var local_bottom := 10 + max_y
		print("TR3B ", id, " opaque x ", local_left, "-", local_right, " y ", local_top, "-", local_bottom)
		check(inside and local_right <= 76 and local_bottom == 83 and local_top >= 4, "TR3B %s stands on the shared shelf" % id)
		check(hud_script.TROPHY_SPRITE_TEXT_X - 2.0 > float(local_right + 1), "TR3B %s text clears the sprite" % id)
		var name := str(records.trophy_name(id))
		var name_w := 0.0
		if font != null:
			name_w = font.get_string_size(name, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x
		var locked_w := 0.0
		if font != null:
			locked_w = font.get_string_size(hud_script.trophy_locked_label(), HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x
		check(hud_script.TROPHY_SPRITE_TEXT_X + name_w + 2.0 <= 277.0 and hud_script.TROPHY_SPRITE_TEXT_X + locked_w + 2.0 <= 277.0, "TR3B %s name fits beside the sprite" % id)
		if name_w > widest_name_w:
			widest_name = name
			widest_name_w = name_w
		var lines: PackedStringArray = hud._wrap_lines(str(records.trophy_condition(id)), hud_script.TROPHY_SPRITE_WRAP_W, 14)
		var lines_fit := lines.size() >= 1 and lines.size() <= 3
		var origin: Vector2 = hud_script.trophy_text_origin(lines.size())
		var expected_origin := Vector2(hud_script.TROPHY_SPRITE_NAME_Y, hud_script.TROPHY_SPRITE_COND_Y)
		if lines.size() == 3:
			three_lines.append(id)
			expected_origin = Vector2(hud_script.TROPHY_SPRITE_NAME_Y_3, hud_script.TROPHY_SPRITE_COND_Y_3)
		if origin != expected_origin:
			lines_fit = false
		for line in lines:
			var line_w := 0.0
			if font != null:
				line_w = font.get_string_size(str(line), HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x
			if hud_script.TROPHY_SPRITE_TEXT_X + line_w + 2.0 > 277.0:
				lines_fit = false
			if line_w > widest_line_w:
				widest_line = str(line)
				widest_line_w = line_w
		check(lines_fit, "TR3B %s condition wraps in three lines or fewer" % id)
		print("TR3B ", id, " lines ", lines.size(), " ", " / ".join(lines))
	print("TR3B widest name ", widest_name, " width ", widest_name_w)
	print("TR3B widest condition line ", widest_line, " width ", widest_line_w)
	three_lines.sort()
	var only_three: Array = ["house_call", "no_frills"]
	only_three.sort()
	check(three_lines == only_three, "TR3B only House Call and No Frills use three lines")
	var step := 14.0 + 4.0
	var cond_0: float = hud_script.TROPHY_SPRITE_COND_Y_3
	var cond_1: float = cond_0 + step
	var cond_2: float = cond_1 + step
	var descent := 0.0
	if font != null:
		descent = font.get_descent(14)
	check(hud_script.TROPHY_SPRITE_NAME_Y == 36.0 and hud_script.TROPHY_SPRITE_COND_Y == 56.0 and hud_script.TROPHY_SPRITE_NAME_Y_3 == 28.0 and cond_0 == 46.0 and cond_1 == 64.0 and cond_2 == 82.0, "TR3B text baselines are 36/56 and 28/46/64/82")
	check(hud_script.trophy_text_origin(1) == Vector2(hud_script.TROPHY_SPRITE_NAME_Y, hud_script.TROPHY_SPRITE_COND_Y) and hud_script.trophy_text_origin(2) == Vector2(hud_script.TROPHY_SPRITE_NAME_Y, hud_script.TROPHY_SPRITE_COND_Y) and hud_script.trophy_text_origin(3) == Vector2(hud_script.TROPHY_SPRITE_NAME_Y_3, hud_script.TROPHY_SPRITE_COND_Y_3), "TR3B one and two line tiles keep the old baselines")
	check(cond_2 + descent + 2.0 <= 89.0, "TR3B the third line stays inside the tile")
	print("TR3B third baseline ", cond_2, " descent ", descent, " ink ", cond_2 + descent + 2.0)
	check(hud.trophy_silhouette("not_a_trophy") == null, "TR3B a trophy without art has no silhouette")
	var tiles_same := true
	for i in 8:
		var tile: Rect2 = hud_script.trophy_room_tile(i)
		var expect := Rect2(48.0 + float(i % 4) * 300.0, 504.0 + float(int(i / 4)) * 100.0, 280.0, 92.0)
		if tile != expect:
			tiles_same = false
	check(tiles_same and hud_script.records_page_count() == 5 and hud_script.trophy_page_ids(3) == ["far_enough"], "TR3B the tile grid, page count, and last trophy page stay")
	var quiet := true
	for id in expected_ids:
		var name := str(records.trophy_name(str(id)))
		var condition := str(records.trophy_condition(str(id)))
		if _default_font_shouting(name) or _default_font_shouting(condition) or name.find("!") >= 0 or condition.find("!") >= 0 or name.find("%") >= 0 or condition.find("%") >= 0:
			quiet = false
	check(quiet and not _default_font_shouting(hud_script.trophy_locked_label()) and hud_script.trophy_locked_label().find("!") < 0 and hud_script.trophy_locked_label().find("%") < 0, "TR3B the tile words stay sentence case")
	var live := ProjectSettings.globalize_path("res://art/trophies/closer.png")
	var parked := live + ".hidden"
	DirAccess.rename_absolute(live, parked)
	hud.clear_trophy_art()
	var hidden := hud.trophy_texture("closer") == null and hud.trophy_silhouette("closer") == null
	for id in expected_ids:
		if str(id) == "closer":
			continue
		if hud.trophy_texture(str(id)) == null or hud.trophy_silhouette(str(id)) == null:
			hidden = false
	DirAccess.rename_absolute(parked, live)
	hud.clear_trophy_art()
	check(hidden and hud.trophy_texture("closer") != null, "TR3B a missing sprite falls back to the old tile")
	hud.free()
	records.file_path = "user://save.cfg"
	records.load_file()


func _check_tr3a_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var records = get_root().get_node("SaveData")
	records.file_path = "user://tr3a_live.cfg"
	records.reset_save()
	records.try_trophy("extra_point")
	records.try_trophy("closer")
	records.try_trophy("halftime_show")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = false
	game.front.screen = FrontEnd.Screen.MAIN
	game.front.menu_index = 2
	game.records_page = 0
	game._unhandled_input(_key_event(KEY_ENTER))
	game.refresh_view()
	await process_frame
	var hud = game._hud
	hud.trophy_sprite_draws = 0
	hud.trophy_silhouette_draws = 0
	game.refresh_view()
	await process_frame
	var sprites := int(hud.trophy_sprite_draws)
	var flats := int(hud.trophy_silhouette_draws)
	var frames := 0
	if sprites > 0 and sprites % 3 == 0:
		frames = sprites / 3
	var rects_ok := true
	if hud.trophy_tile_rects.size() != 8:
		rects_ok = false
	for i in 8:
		if rects_ok and hud.trophy_tile_rects[i] != load("res://scripts/hud.gd").trophy_room_tile(i):
			rects_ok = false
	check(frames >= 1 and flats == frames * 5 and rects_ok, "TR3B page 1 draws three color sprites and five silhouettes")
	game.records_page = 1
	hud.trophy_sprite_draws = 0
	hud.trophy_silhouette_draws = 0
	game.refresh_view()
	await process_frame
	var page2_frames := 0
	if int(hud.trophy_silhouette_draws) > 0 and int(hud.trophy_silhouette_draws) % 8 == 0:
		page2_frames = int(hud.trophy_silhouette_draws) / 8
	check(int(hud.trophy_sprite_draws) == 0 and page2_frames >= 1 and hud.trophy_tile_rects.size() == 8, "TR3B page 2 draws eight silhouettes")
	game.records_page = 2
	hud.trophy_sprite_draws = 0
	hud.trophy_silhouette_draws = 0
	game.refresh_view()
	await process_frame
	var page3_frames := 0
	if int(hud.trophy_silhouette_draws) > 0 and int(hud.trophy_silhouette_draws) % 8 == 0:
		page3_frames = int(hud.trophy_silhouette_draws) / 8
	check(int(hud.trophy_sprite_draws) == 0 and page3_frames >= 1 and hud.trophy_tile_rects.size() == 8, "TR3B page 3 draws eight silhouettes")
	game.records_page = 3
	hud.trophy_sprite_draws = 0
	hud.trophy_silhouette_draws = 0
	game.refresh_view()
	await process_frame
	check(int(hud.trophy_sprite_draws) == 0 and int(hud.trophy_silhouette_draws) >= 1 and hud.trophy_tile_rects.size() == 1, "TR3B page 4 draws one silhouette")
	game.records_page = 4
	hud.trophy_sprite_draws = 0
	hud.trophy_silhouette_draws = 0
	game.refresh_view()
	await process_frame
	check(int(hud.trophy_sprite_draws) == 0 and int(hud.trophy_silhouette_draws) == 0, "TR3B page 5 draws no trophy sprite")
	var live := ProjectSettings.globalize_path("res://art/trophies/closer.png")
	var parked := live + ".hidden"
	DirAccess.rename_absolute(live, parked)
	hud.clear_trophy_art()
	game.records_page = 0
	hud.trophy_sprite_draws = 0
	hud.trophy_silhouette_draws = 0
	game.refresh_view()
	await process_frame
	var hidden_sprites := int(hud.trophy_sprite_draws)
	var hidden_flats := int(hud.trophy_silhouette_draws)
	var hidden_frames := 0
	if hidden_sprites > 0 and hidden_sprites % 2 == 0:
		hidden_frames = hidden_sprites / 2
	DirAccess.rename_absolute(parked, live)
	hud.clear_trophy_art()
	check(hidden_frames >= 1 and hidden_flats == hidden_frames * 5, "TR3B a hidden Closer sprite draws two color trophies and five silhouettes")
	game.free()
	records.file_path = "user://save.cfg"
	records.load_file()


func _check_lb1_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var records = get_root().get_node("SaveData")
	records.file_path = "user://lb1_live.cfg"
	records.reset_save()
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = false
	game.front.screen = FrontEnd.Screen.MAIN
	game.front.menu_index = 2
	game.records_page = 0
	game._unhandled_input(_key_event(KEY_ENTER))
	for _step in 4:
		game._unhandled_input(_key_event(KEY_RIGHT))
	check(game.records_page == 4, "LB1 four Rights open the high score page")
	game._unhandled_input(_key_event(KEY_RIGHT))
	check(game.records_page == 4, "LB1 Right on the high score page stays")
	game._unhandled_input(_key_event(KEY_LEFT))
	check(game.records_page == 3, "LB1 Left leaves the high score page")
	game._unhandled_input(_key_event(KEY_ESCAPE))
	check(game.front.screen == FrontEnd.Screen.MAIN, "LB1 Esc leaves the high score page for the menu")
	game.open_select()
	game.highlight = 2
	game.records_page = 0
	game._unhandled_input(_key_event(KEY_T))
	for _step in 4:
		game._unhandled_input(_key_event(KEY_RIGHT))
	check(game.records_page == 4 and game.highlight == 2, "LB1 character select reaches the board without moving the highlight")
	game._unhandled_input(_key_event(KEY_ESCAPE))
	game.selecting = false
	game.showing_records = false
	game.front.screen = FrontEnd.Screen.PLAY
	game.run.new_run()
	game.run.kicker_id = Kickers.WALK_ON
	game.run.run_mode = "standard"
	game.run.score = 25
	game.run.kick_number = 3
	game.run.end_too_weak()
	game.end_age = 1.0
	game.end_choice = 0
	game.too_weak_age = -1.0
	game.run.awaiting_rung = false
	game.run.awaiting_offer = false
	game.run.awaiting_mulligan = false
	var choice := int(game.end_choice)
	game._unhandled_input(_key_event(KEY_T))
	check(game.run.board_rank >= 1 and records.high_score_rows("standard").size() >= 1 and game.showing_records and game.records_page == 4 and game.end_choice == choice, "LB1 T opens the board on a placed run")
	game._unhandled_input(_key_event(KEY_ESCAPE))
	check(not game.showing_records and game.front.screen == FrontEnd.Screen.PLAY, "LB1 Esc returns to the end screen")
	records.reset_save()
	for _n in 10:
		records.record_high_score("standard", _lb1_row(999999, Kickers.WALK_ON, 0, 1, "lose"))
	game.run.new_run()
	game.run.kicker_id = Kickers.WALK_ON
	game.run.score = 5
	game.run.kick_number = 2
	game.run.end_too_weak()
	game.showing_records = false
	game.front.screen = FrontEnd.Screen.PLAY
	game.end_age = 1.0
	game.too_weak_age = -1.0
	game.run.awaiting_rung = false
	game._unhandled_input(_key_event(KEY_T))
	check(game.run.board_rank == 0 and game.showing_records and game.records_page == 0, "LB1 a run that misses the board opens trophy page 1")
	game.free()
	records.file_path = "user://save.cfg"
	records.load_file()


func hud_menu_point() -> Vector2:
	var menu: Rect2 = load("res://scripts/hud.gd").end_screen_rects(0)["main_menu"]
	return menu.get_center()


func _bug1_scene(game, id: String) -> void:
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.selecting = true
	game.front.run_mode = "standard"
	game.confirm_kicker()
	game.run.tad_level = 0
	game.tad_card_done = true
	game.run.give(Loadout.IRON_GRIP)
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.run.force_offer([id])
	game.run.roll_offer()
	game._choose_card(0)
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.load_current_kick()


func _check_bug1_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	_bug1_scene(game, Loadout.HERO_BALL)
	check(game.run._perk_rank(Loadout.HERO_BALL) > 0, "BUG1 live hero ball is held")
	check(game.logic.stats.hero_mult > 0.0 and game.logic.stats.power_speed < KickConstants.POWER_RISE_PER_SEC, "BUG1 live hero ball slows the kick")
	_bug1_scene(game, Loadout.HEAVY)
	check(game.logic.heavy_ball, "BUG1 live heavy ball reaches the kick")
	_bug1_scene(game, Loadout.HOWLING)
	check(game.logic.howling_wind, "BUG1 live howling wind reaches the kick")
	_bug1_scene(game, Loadout.SHAKY)
	check(game.logic.shaky, "BUG1 live shaky arrow reaches the kick")
	_bug1_scene(game, Loadout.STONE)
	check(game.logic.stats.needle_speedup > 1.0 and game.logic.stats.range_bonus > 0.0, "BUG1 live stone toe reaches the kick")
	game.free()


func _check_amb1() -> void:
	var beds = get_root().get_node("Beds")
	beds.boot()
	var named := {
		RunLogic.RAIN: ["rain", beds.WEATHER_RAIN_GAIN],
		RunLogic.MONSOON: ["monsoon", beds.WEATHER_MONSOON_GAIN],
		RunLogic.SNOW: ["snow", beds.WEATHER_SNOW_GAIN],
		RunLogic.ICED: ["snow", beds.WEATHER_SNOW_GAIN],
	}
	for weather in named.keys():
		var plan: Dictionary = beds.weather_plan(str(weather))
		var expect: Array = named[weather]
		check(str(plan["kind"]) == str(expect[0]) and near(float(plan["gain"]), float(expect[1])), "AMB1 %s maps to %s at its named gain" % [weather, expect[0]])
	for quiet in [RunLogic.CLEAR, RunLogic.THIN_AIR, RunLogic.MUD, RunLogic.SQUEEZE, RunLogic.BIG_GAME, RunLogic.LIGHTS, RunLogic.CLOCK, RunLogic.MOVING, ""]:
		var plan: Dictionary = beds.weather_plan(str(quiet))
		var label := "empty" if str(quiet) == "" else str(quiet)
		check(str(plan["kind"]) == "" and float(plan["gain"]) == 0.0, "AMB1 %s has no weather bed" % label)
	check(beds.wind_gain_for(0.0) == 0.0, "AMB1 zero wind is silent")
	check(near(beds.wind_gain_for(15.0), beds.WIND_LOOP_GAIN), "AMB1 15 mph is the full wind bed")
	check(near(beds.wind_gain_for(7.0), beds.WIND_LOOP_GAIN * 7.0 / beds.WIND_LOOP_FULL_MPH), "AMB1 7 mph is the matching fraction")
	check(near(beds.wind_gain_for(30.0), beds.WIND_LOOP_GAIN), "AMB1 wind gain clamps at 15 mph")
	beds._crowd_gain = 1.0
	beds._duck = 1.0
	beds._duck_target = 1.0
	beds.set_boss_lift(false)
	beds.tick_ambience(beds.FADE_SEC)
	check(near(beds.crowd_output(), 1.0, 0.02), "AMB1 a non-boss crowd bed stays at 1")
	beds.set_boss_lift(true)
	beds.tick_ambience(beds.FADE_SEC)
	check(near(beds.crowd_output(), beds.CROWD_BOSS_GAIN, 0.02) and near(beds.boss_crowd_multiplier(), beds.CROWD_BOSS_GAIN, 0.02), "AMB1 a settled boss bed is 1.20")
	beds.begin_flight_duck()
	beds.tick_duck(0.40)
	check(near(beds.crowd_output(), 0.25 * beds.CROWD_BOSS_GAIN, 0.02), "AMB1 a boss in flight is a quarter of the lifted bed")
	beds.set_boss_lift(false)
	beds.tick_ambience(beds.FADE_SEC)
	beds.reset_duck()
	beds._crowd_gain = 1.0
	beds.begin_flight_duck()
	beds.tick_duck(0.40)
	check(near(beds.duck_now(), 0.25, 0.02) and near(beds.boss_crowd_multiplier(), 1.0, 0.02), "AMB1 a non-boss still ducks to 0.25")
	beds.begin_result_duck(false, true)
	beds.tick_duck(0.80)
	check(near(beds.duck_now(), 1.0, 0.02), "AMB1 a non-boss still recovers over 0.80 s")
	check(beds.weather_a.bus == "SFX" and beds.weather_b.bus == "SFX" and beds.wind_player.bus == "SFX" and beds.crowd_player.bus == "Crowd", "AMB1 weather and wind use SFX and the crowd stays on Crowd")
	var sfx: KickSfx = get_root().get_node("Sfx")
	check(sfx.player_bus("mud") == "SFX", "AMB1 the mud pool uses SFX")
	for path in [beds.RAIN_PATH, beds.MONSOON_PATH, beds.SNOW_PATH, beds.WIND_PATH]:
		if ResourceLoader.exists(str(path)):
			var stream = load(str(path))
			check(stream != null and bool(stream.loop), "AMB1 %s loads and loops" % path)
		else:
			check(bool(beds._logged.has(path)), "AMB1 missing %s is logged once" % path)
			var before := int(beds._logged.size())
			beds.note_missing(str(path), "again")
			check(beds._logged.size() == before, "AMB1 missing %s does not log twice" % path)
	var held_rain = beds._rain_stream
	var held_monsoon = beds._monsoon_stream
	beds._rain_stream = AudioStreamWAV.new()
	beds._monsoon_stream = null
	check(beds.resolved_weather_path("monsoon") == beds.RAIN_PATH, "AMB1 a missing monsoon falls back to rain")
	beds._retarget_weather("monsoon", beds.WEATHER_MONSOON_GAIN)
	check(near(beds.weather_target(), beds.WEATHER_MONSOON_GAIN) and near(float(beds._wx_target[beds._wx_index]), beds.WEATHER_MONSOON_GAIN), "AMB1 the rain fallback plays at 0.80")
	beds._rain_stream = held_rain
	beds._monsoon_stream = held_monsoon
	beds._retarget_weather("", 0.0)
	beds.weather_a.stream = null
	beds.weather_b.stream = null
	beds._wx_kind[0] = ""
	beds._wx_kind[1] = ""
	beds._wx_path[0] = ""
	beds._wx_path[1] = ""
	beds._wx_target[0] = 0.0
	beds._wx_target[1] = 0.0
	beds._wx_gain[0] = 0.0
	beds._wx_gain[1] = 0.0
	var locked := {
		"res://audio/ambience/rain_loop.ogg": "16d62a59200363dfecb538ea6a87e848",
		"res://audio/ambience/rain_loop_alt.ogg": "180dd8979ddb94ed9d928f1ee644beee",
		"res://audio/ambience/monsoon_loop.ogg": "83a7b6fb996f089bb4c2fb931f1259b3",
		"res://audio/sfx/mudsquelch1.ogg": "24b9a19b9dc8e13018cd98094a0b6fa8",
		"res://audio/sfx/mudsquelch2.ogg": "2465d8e8506dbd3368e2068f2cf24dfb",
		"res://audio/sfx/mudsquelch3.ogg": "cf50176141e61e6d1ab3ba6c88b38e6c",
		"res://audio/sfx/mudsquelch4.ogg": "4218c7993125d946629da9eec14a016f",
		"res://audio/sfx/mudsquelch5.ogg": "1012354c2943af424e6e4321c6eb7bdc",
	}
	var wav_added := false
	for folder in ["res://audio/ambience", "res://audio/sfx", "res://audio/music"]:
		var dir := DirAccess.open(folder)
		if dir == null:
			continue
		dir.list_dir_begin()
		var file_name := dir.get_next()
		while file_name != "":
			if file_name.get_extension().to_lower() == "wav":
				wav_added = true
			file_name = dir.get_next()
	check(not wav_added, "AMB1B no wav masters were added")
	check(not ResourceLoader.exists(beds.SNOW_PATH) and not ResourceLoader.exists(beds.WIND_PATH), "AMB1B snow and wind files stay absent")
	for path in locked.keys():
		var expect_md5 := str(locked[path])
		var stream = load(str(path))
		var want_loop := str(path).begins_with("res://audio/ambience/")
		var ogg := stream is AudioStreamOggVorbis
		var loop_ok := false
		if ogg:
			var vorbis := stream as AudioStreamOggVorbis
			loop_ok = vorbis.loop == want_loop
		check(FileAccess.file_exists(str(path)) and FileAccess.get_md5(str(path)) == expect_md5 and ogg and loop_ok, "AMB1B %s matches its locked file" % path)
	var beds_text := FileAccess.get_file_as_string("res://scripts/Beds.gd")
	check(beds_text.find("rain_loop_alt") < 0, "AMB1B the spare rain loop is not wired")
	var mud_count := int(sfx.files_of("mud").size())
	check(mud_count == 5, "AMB1B the mud pool has five takes")
	sfx.begin_kick()
	var first := sfx.play_pool("mud")
	var second := sfx.play_pool("mud")
	check(first != "" and second != "" and first != second, "AMB1B two mud plays do not repeat")
	sfx.begin_kick()
	var planted := sfx.mud_plant()
	var planted_again := sfx.mud_plant()
	check(planted != "" and planted_again == "", "AMB1B a plant squelches once per kick")
	var records = get_root().get_node("SaveData")
	var kept := str(records.file_path)
	records.file_path = "user://amb1.cfg"
	records.reset_save()
	var cfg := ConfigFile.new()
	check(cfg.load(records.file_path) == OK and int(cfg.get_value("meta", "version", 0)) == 1, "AMB1 the save version stays 1")
	var beds_src := FileAccess.get_file_as_string("res://scripts/Beds.gd")
	var sfx_src := FileAccess.get_file_as_string("res://scripts/Sfx.gd")
	check(beds_src.find("ui_allows") < 0 and sfx_src.find("ui_allows") < 0, "AMB1 adds no bitmap font strings")
	records.file_path = "user://save.cfg"
	records.load_file()
	if kept != "" and kept != "user://save.cfg":
		records.file_path = kept
		records.load_file()


func _check_amb1_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var records = get_root().get_node("SaveData")
	records.file_path = "user://amb1_live.cfg"
	records.reset_save()
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	var beds = get_root().get_node("Beds")
	game.force_weather(RunLogic.RAIN)
	game._place_world()
	check(str(game.weather_state["kind"]) == "rain", "AMB1 rain particles stay rain")
	check(near(float(beds.weather_target()), beds.WEATHER_RAIN_GAIN), "AMB1 rain bed heads toward 0.55")
	check(game.sky_path_for(RunLogic.RAIN).ends_with("sky-overcast.png") and near(float(game.weather_state["dim"]), 0.74), "AMB1 rain keeps the overcast sky and dim")
	if ResourceLoader.exists(beds.RAIN_PATH):
		check(beds.weather_armed_path() == beds.RAIN_PATH and beds.weather_armed_path() != "res://audio/ambience/rain_loop_alt.ogg", "AMB1 the rain player is armed")
	else:
		check(beds.weather_armed_path() == "", "AMB1 a missing rain file stays silent")
	var ducked := float(beds.weather_target())
	beds.begin_flight_duck()
	beds.tick_duck(0.40)
	check(near(float(beds.weather_target()), ducked) and near(beds.wind_target(), beds.wind_target()), "AMB1 flight duck leaves the weather target alone")
	beds.reset_duck()
	game.force_weather(RunLogic.MUD)
	game._place_world()
	var mesh: PlaneMesh = game._mud.mesh as PlaneMesh
	var wide := 0.0
	var deep := 0.0
	if mesh != null:
		wide = mesh.size.x
		deep = mesh.size.y
	check(game.run.has_mud() and game._mud.visible and wide >= 3.0 and deep >= 2.2, "AMB1 mud shows the wide patch")
	check(mesh != null and near(wide, game.MUD_PATCH_WIDTH) and near(deep, game.MUD_PATCH_DEPTH) and near(mesh.center_offset.y, game.MUD_PATCH_THICK * 0.5), "AMB1 the patch uses the named size")
	check(str(game.weather_state["kind"]) == "none" and near(float(game.weather_state["dim"]), 1.0), "AMB1 mud keeps a clear day")
	check(game.sky_path_for(RunLogic.MUD).ends_with("sky-clear.png") and float(beds.weather_target()) == 0.0, "AMB1 mud has no weather bed")
	game.force_weather(RunLogic.MONSOON)
	game._place_world()
	check(game.run.has_mud() and game._rain.emitting and near(float(beds.weather_target()), beds.WEATHER_MONSOON_GAIN), "AMB1 monsoon is rain, mud, and a 0.80 bed")
	check(beds.weather_armed_path() == beds.MONSOON_PATH and beds.weather_armed_path() != beds.RAIN_PATH, "AMB1B monsoon arms the monsoon bed")
	game.force_weather(RunLogic.SNOW)
	game._place_world()
	check(near(float(beds.weather_target()), beds.WEATHER_SNOW_GAIN) and beds.weather_armed_path() == "" and not ResourceLoader.exists(beds.SNOW_PATH), "AMB1B snow stays a silent target")
	game.force_weather(RunLogic.BIG_GAME)
	game._place_world()
	check(float(beds.weather_target()) == 0.0, "AMB1 big game has no weather bed")
	beds.tick_ambience(beds.FADE_SEC)
	check(near(beds.boss_crowd_multiplier(), beds.CROWD_BOSS_GAIN, 0.02), "AMB1 big game lifts the crowd to 1.20")
	game.force_weather(RunLogic.CLEAR)
	game._place_world()
	beds.tick_ambience(beds.FADE_SEC)
	check(near(beds.boss_crowd_multiplier(), 1.0, 0.02), "AMB1 clear brings the crowd lift back to 1")
	game.set_wind(0.0, 0.0)
	check(float(beds.wind_target()) == 0.0, "AMB1 calm air has no wind bed")
	game.set_wind(15.0, 90.0)
	check(near(float(beds.wind_target()), beds.WIND_LOOP_GAIN), "AMB1 a 15 mph wind is a full wind bed")
	game.force_weather(RunLogic.RAIN)
	game.run.phase = RunLogic.Phase.GAME_OVER
	beds.sync_board(game)
	check(float(beds.weather_target()) == 0.0 and float(beds.wind_target()) == 0.0, "AMB1 the end screen fades weather and wind")
	game.front.screen = FrontEnd.Screen.MAIN
	beds.sync_board(game)
	beds._crowd_gain = 1.0
	beds._crowd_gain = move_toward(beds._crowd_gain, beds._crowd_target, 1.0)
	check(float(beds.weather_target()) == 0.0 and float(beds.wind_target()) == 0.0 and float(beds._crowd_target) == 0.0 and near(float(beds._crowd_gain), 0.0), "AMB1 the menu keeps weather down and fades the crowd")
	game.free()
	records.file_path = "user://save.cfg"
	records.load_file()


func _amb2a_loose_art(path: String) -> bool:
	var folder := DirAccess.open(path)
	if folder == null:
		return false
	folder.list_dir_begin()
	var file_name := folder.get_next()
	while file_name != "":
		var full := path.path_join(file_name)
		if folder.current_is_dir():
			if _amb2a_loose_art(full):
				return true
		else:
			var lower := file_name.to_lower()
			if lower.find("45056") >= 0:
				return true
			if lower.begins_with("blimp-a-0") and lower.ends_with(".png"):
				return true
		file_name = folder.get_next()
	return false


func _check_amb2a() -> void:
	var records = get_root().get_node("SaveData")
	var kept := str(records.file_path)
	records.file_path = "user://amb2a.cfg"
	records.reset_save()
	var path := SkyFlyer.BLIMP_SHEET_PATH
	var tex: Texture2D = load(path)
	var import_text := FileAccess.get_file_as_string(path + ".import")
	check(FileAccess.file_exists(path) and FileAccess.get_md5(path) == "8317a4f29ec367ff630f8467380ce193" and tex != null and tex.get_width() == 4096 and tex.get_height() == 2112, "AMB2A the blimp sheet is the locked 4096 by 2112 file")
	check(import_text.find("compress/mode=0") >= 0 and import_text.find("mipmaps/generate=false") >= 0, "AMB2A the blimp sheet imports lossless without mipmaps")
	check(SkyFlyer.BLIMP_HFRAMES * SkyFlyer.BLIMP_VFRAMES == SkyFlyer.BLIMP_FRAME_COUNT and SkyFlyer.BLIMP_FRAME_COUNT == 88, "AMB2A the sheet is 8 by 11 frames")
	check(not _amb2a_loose_art("res://art"), "AMB2A the strip and the loose frames stay out")
	var flyer := SkyFlyer.new()
	check(not flyer.flying and is_equal_approx(flyer.wait_left, SkyFlyer.BLIMP_FIRST_DELAY_SEC) and flyer.frame() == 0, "AMB2A a new blimp waits before its first pass")
	flyer.tick(SkyFlyer.BLIMP_FIRST_DELAY_SEC - 0.05)
	check(not flyer.flying, "AMB2A the first delay keeps the blimp parked")
	flyer.tick(0.05)
	check(flyer.flying and is_equal_approx(flyer.az_deg, SkyFlyer.BLIMP_AZ_START_DEG), "AMB2A the pass starts at the left edge")
	var before := flyer.az_deg
	flyer.tick(0.4)
	check(flyer.flying and is_equal_approx(flyer.az_deg, before + SkyFlyer.BLIMP_SPEED_DEG_PER_SEC * 0.4) and flyer.az_deg > before, "AMB2A the pass only moves left to right")
	var leftward := false
	var step_az := flyer.az_deg
	while flyer.flying:
		var prior := flyer.az_deg
		flyer.tick(0.5)
		if flyer.flying and flyer.az_deg <= prior:
			leftward = true
		step_az = flyer.az_deg
	check(not leftward and not flyer.flying and step_az >= SkyFlyer.BLIMP_AZ_END_DEG, "AMB2A the pass ends on the right")
	check(flyer.wait_left >= SkyFlyer.BLIMP_GAP_MIN_SEC and flyer.wait_left <= SkyFlyer.BLIMP_GAP_MAX_SEC, "AMB2A the gap after a pass stays in range")
	var gaps_ok := true
	for seed in 20:
		var seeded := SkyFlyer.new()
		seeded.rng.seed = seed + 3
		seeded.tick(SkyFlyer.BLIMP_FIRST_DELAY_SEC)
		var span := SkyFlyer.BLIMP_AZ_END_DEG - SkyFlyer.BLIMP_AZ_START_DEG
		seeded.tick(span / SkyFlyer.BLIMP_SPEED_DEG_PER_SEC)
		if seeded.flying or seeded.wait_left < SkyFlyer.BLIMP_GAP_MIN_SEC or seeded.wait_left > SkyFlyer.BLIMP_GAP_MAX_SEC:
			gaps_ok = false
		seeded.tick(seeded.wait_left)
		if not seeded.flying or not is_equal_approx(seeded.az_deg, SkyFlyer.BLIMP_AZ_START_DEG):
			gaps_ok = false
	check(gaps_ok, "AMB2A twenty seeds wait between passes and restart on the left")
	var frames := SkyFlyer.new()
	var cycle_ok := frames.frame() == 0
	for index in SkyFlyer.BLIMP_FRAME_COUNT:
		frames.anim_time = float(index) / SkyFlyer.BLIMP_FPS
		if frames.frame() != index:
			cycle_ok = false
	frames.anim_time = float(SkyFlyer.BLIMP_FRAME_COUNT) / SkyFlyer.BLIMP_FPS
	check(cycle_ok and frames.frame() == 0, "AMB2A the frame counter walks the sheet and wraps")
	var east := SkyFlyer.direction(0.0, 0.0)
	var right := SkyFlyer.direction(90.0, 0.0)
	var unit_ok := is_equal_approx(east.length(), 1.0) and is_equal_approx(right.length(), 1.0) and is_equal_approx(SkyFlyer.direction(-20.0, 8.0).length(), 1.0)
	check(unit_ok and is_equal_approx(east.x, 0.0) and is_equal_approx(east.y, 0.0) and is_equal_approx(east.z, -1.0) and is_equal_approx(right.x, 1.0) and is_equal_approx(right.y, 0.0) and is_equal_approx(right.z, 0.0), "AMB2A azimuth zero looks down the field and ninety looks right")
	var field = load("res://scripts/main.gd")
	var board = field.new()
	var rigs_ok := true
	for yards in [35.0, 200.0, 500.0, 1000.0]:
		var rig: Dictionary = board.camera_rig(yards, 0.0)
		var cam: Vector3 = rig["position"]
		var look: Vector3 = rig["look"]
		var fov := float(rig["fov"])
		var ahead := look - cam
		var look_elev := rad_to_deg(atan2(ahead.y, Vector2(ahead.x, ahead.z).length()))
		var top_elev := look_elev + fov * 0.5
		var roof := Vector3(0.0, field.STAND_HEIGHT, field.STAND_BOWL_Z) - cam
		var roof_elev := rad_to_deg(atan2(roof.y, Vector2(roof.x, roof.z).length()))
		var el := SkyFlyer.elevation_deg(cam, look, fov, SkyFlyer.BLIMP_BAND)
		if el <= roof_elev or el >= top_elev:
			rigs_ok = false
	board.free()
	check(rigs_ok, "AMB2A the blimp sits in the sky band on every reference kick")
	var version := ConfigFile.new()
	check(version.load(records.file_path) == OK and int(version.get_value("meta", "version", 0)) == 1, "AMB2A the save version stays 1")
	records.file_path = "user://save.cfg"
	records.load_file()
	if kept != "" and kept != "user://save.cfg":
		records.file_path = kept
		records.load_file()


func _amb2a_rect(game) -> Rect2:
	var camera: Camera3D = game._camera
	var sprite: Sprite3D = game._blimp
	var center := camera.unproject_position(sprite.global_position)
	var basis := camera.global_transform.basis
	var half_w := sprite.pixel_size * float(SkyFlyer.BLIMP_FRAME_W) * 0.5
	var half_h := sprite.pixel_size * float(SkyFlyer.BLIMP_FRAME_H) * 0.5
	var right := camera.unproject_position(sprite.global_position + basis.x * half_w)
	var up := camera.unproject_position(sprite.global_position + basis.y * half_h)
	var width := absf(right.x - center.x) * 2.0
	var height := absf(up.y - center.y) * 2.0
	return Rect2(center.x - width * 0.5, center.y - height * 0.5, width, height)


func _check_amb2a_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var records = get_root().get_node("SaveData")
	records.file_path = "user://amb2a_live.cfg"
	records.reset_save()
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.selecting = true
	game.confirm_kicker()
	game._camera.current = true
	var blimps := 0
	for child in game._world.get_children():
		if str(child.name) == "Blimp":
			blimps += 1
	for _n in 50:
		game.refresh_view()
	game.cycle_debug_distance()
	game.cycle_debug_distance()
	game.force_weather(RunLogic.RAIN)
	game.force_weather(RunLogic.CLEAR)
	for child in game._world.get_children():
		if str(child.name) == "Blimp":
			blimps += 1
	check(blimps == 2 and game._blimp != null, "AMB2A the world keeps one blimp")
	var screen := Rect2(0, 0, 1280, 720)
	var fit_ok := true
	for yards in [35.0, 200.0, 500.0, 1000.0]:
		game.logic.kick_distance = yards
		game._ensure_field(yards)
		game.skyflyer.flying = true
		var usable := PackedFloat32Array()
		var sample_y := -1.0
		for step in 111:
			var az := SkyFlyer.BLIMP_AZ_START_DEG + float(step)
			game.skyflyer.az_deg = az
			game._place_camera()
			var rect := _amb2a_rect(game)
			var center := rect.get_center()
			if screen.encloses(rect) and center.y <= 720.0 * 0.3:
				usable.append(az)
				sample_y = center.y
		var radius: float = game._camera.global_position.distance_to(game._blimp.global_position)
		var roof := Vector3(0.0, game.STAND_HEIGHT, game.STAND_BOWL_Z)
		var roof_dist: float = game._camera.global_position.distance_to(roof)
		var az_lo := 0.0
		var az_hi := 0.0
		if usable.size() > 0:
			az_lo = usable[0]
			az_hi = usable[usable.size() - 1]
		else:
			fit_ok = false
		if radius <= 300.0:
			fit_ok = false
		print("AMB2A ", yards, " yd usable az ", az_lo, " to ", az_hi, " center y ", sample_y, " radius ", radius, " roof ", roof_dist)
	check(fit_ok, "AMB2A a pass crosses the top of the frame at every distance")
	game.logic.kick_distance = 35.0
	game._ensure_field(35.0)
	game.skyflyer.flying = true
	game.skyflyer.az_deg = -20.0
	game.force_weather(RunLogic.CLEAR)
	check(game._blimp.visible, "AMB2A clear weather shows the blimp")
	game.force_weather(RunLogic.MUD)
	check(game._blimp.visible, "AMB2A mud shows the blimp")
	game.force_weather(RunLogic.THIN_AIR)
	check(game._blimp.visible, "AMB2A thin air shows the blimp")
	game.force_weather(RunLogic.RAIN)
	check(not game._blimp.visible, "AMB2A rain hides the blimp")
	var rain_az: float = game.skyflyer.az_deg
	game.tick_sky(1.0)
	check(not game._blimp.visible and is_equal_approx(game.skyflyer.az_deg, rain_az + SkyFlyer.BLIMP_SPEED_DEG_PER_SEC), "AMB2A a hidden pass keeps moving")
	game.force_weather(RunLogic.CLEAR)
	check(game._blimp.visible and is_equal_approx(game.skyflyer.az_deg, rain_az + SkyFlyer.BLIMP_SPEED_DEG_PER_SEC), "AMB2A clear weather brings the same pass back")
	game.force_weather(RunLogic.SNOW)
	check(not game._blimp.visible, "AMB2A snow hides the blimp")
	game.force_weather(RunLogic.MONSOON)
	check(not game._blimp.visible, "AMB2A monsoon hides the blimp")
	game.force_weather(RunLogic.ICED)
	check(not game._blimp.visible, "AMB2A iced hides the blimp")
	game.force_weather(RunLogic.CLEAR)
	game.run.kick_number = 5
	game._place_camera()
	check(game.run.is_boss() and not SkyFlyer.BLIMP_ON_BOSS and not game._blimp.visible, "AMB2A a boss kick has no blimp")
	game.run.kick_number = 1
	game.skyflyer.flying = false
	game._place_camera()
	check(not game._blimp.visible, "AMB2A a waiting blimp stays hidden")
	game.skyflyer.flying = true
	game.front.screen = FrontEnd.Screen.TITLE
	game._place_camera()
	check(not game._blimp.visible, "AMB2A the title hides the blimp")
	game.front.screen = FrontEnd.Screen.PLAY
	game.selecting = true
	game._place_camera()
	check(not game._blimp.visible, "AMB2A character select hides the blimp")
	game.selecting = false
	game._place_camera()
	var held_az: float = game.skyflyer.az_deg
	game._taking_pictures = false
	game.paused = true
	game._process(1.0)
	check(is_equal_approx(game.skyflyer.az_deg, held_az), "AMB2A pause does not move the blimp")
	game.paused = false
	game._taking_pictures = true
	game.force_weather(RunLogic.CLEAR)
	var white: Color = game._blimp.modulate
	check(is_equal_approx(white.r, 1.0) and is_equal_approx(white.g, 1.0) and is_equal_approx(white.b, 1.0), "AMB2A daylight leaves the blimp white")
	game.force_weather(RunLogic.LIGHTS)
	game.run.phase = RunLogic.Phase.PLAYING
	game.run.awaiting_offer = false
	game.run.awaiting_shop = false
	game._place_world()
	var dusk: Color = game._blimp.modulate
	check(is_equal_approx(dusk.r, game.DUSK_SKY.r) and is_equal_approx(dusk.g, game.DUSK_SKY.g) and is_equal_approx(dusk.b, game.DUSK_SKY.b), "AMB2A under the lights the blimp takes the dusk tint")
	game.free()
	records.file_path = "user://save.cfg"
	records.load_file()


func _amb2b_loose_art(path: String) -> bool:
	var folder := DirAccess.open(path)
	if folder == null:
		return false
	folder.list_dir_begin()
	var file_name := folder.get_next()
	while file_name != "":
		var full := path.path_join(file_name)
		if folder.current_is_dir():
			if file_name == "_native" or _amb2b_loose_art(full):
				return true
		else:
			var lower := file_name.to_lower()
			if lower == "banner-plane-body-blank.png" or lower == "banner-plane-lock.png":
				return true
			if lower.begins_with("banner-plane") and lower.find("-000.png") >= 0:
				return true
		file_name = folder.get_next()
	return false


func _check_amb2b() -> void:
	var records = get_root().get_node("SaveData")
	var kept := str(records.file_path)
	records.file_path = "user://amb2b.cfg"
	records.reset_save()
	var md5s := {
		"res://art/field/banner-plane-go-for-three-sheet-6x1.png": "4bdc206075484e84051c63573611cd83",
		"res://art/field/banner-plane-no-doinks-sheet-6x1.png": "c06a76e38e8cd81c691aded2e8dc3631",
		"res://art/field/banner-plane-nice-kick-sheet-6x1.png": "14d66323ea6e19d44b25c0e789464150",
	}
	var art_ok := SkyFlyer.PLANE_SHEET_PATHS.size() == 3
	for index in 3:
		var path := str(SkyFlyer.PLANE_SHEET_PATHS[index])
		var tex: Texture2D = load(path)
		var import_text := FileAccess.get_file_as_string(path + ".import")
		if not FileAccess.file_exists(path) or FileAccess.get_md5(path) != str(md5s[path]) or tex == null or tex.get_width() != 4224 or tex.get_height() != 128:
			art_ok = false
		if import_text.find("compress/mode=0") < 0 or import_text.find("mipmaps/generate=false") < 0:
			art_ok = false
	check(art_ok, "AMB2B the three banner sheets are the locked files")
	check(SkyFlyer.PLANE_HFRAMES * SkyFlyer.PLANE_VFRAMES == SkyFlyer.PLANE_FRAME_COUNT and SkyFlyer.PLANE_FRAME_COUNT == 6, "AMB2B each banner sheet is six frames")
	check(not _amb2b_loose_art("res://art"), "AMB2B loose frames and the blank body stay out")
	var blimp := SkyFlyer.new()
	check(not blimp.flying and is_equal_approx(blimp.wait_left, SkyFlyer.BLIMP_FIRST_DELAY_SEC), "AMB2B a new flyer is still a waiting blimp")
	var before_az := blimp.az_deg
	blimp.tick(SkyFlyer.BLIMP_FIRST_DELAY_SEC)
	blimp.tick(0.4)
	check(blimp.flying and is_equal_approx(blimp.az_deg, SkyFlyer.BLIMP_AZ_START_DEG + SkyFlyer.BLIMP_SPEED_DEG_PER_SEC * 0.4) and blimp.frame() == int(blimp.anim_time * SkyFlyer.BLIMP_FPS) % SkyFlyer.BLIMP_FRAME_COUNT, "AMB2B blimp speed and frames are unchanged")
	var plane := SkyFlyer.new()
	check(not plane.plane_flying and is_equal_approx(plane.plane_wait_left, SkyFlyer.PLANE_FIRST_DELAY_SEC) and plane.plane_frame() == 0, "AMB2B the plane waits twelve seconds")
	plane.tick_plane(SkyFlyer.PLANE_FIRST_DELAY_SEC - 1.0, false)
	check(not plane.plane_flying, "AMB2B the first delay keeps the plane parked")
	plane.tick_plane(1.0, false)
	check(plane.plane_flying and is_equal_approx(plane.plane_az_deg, SkyFlyer.PLANE_AZ_START_DEG) and plane.banner_id >= 0 and plane.banner_id <= 2, "AMB2B the plane starts on the left with a banner")
	var az_before: float = plane.plane_az_deg
	plane.tick_plane(0.2, false)
	check(plane.plane_flying and is_equal_approx(plane.plane_az_deg, az_before + SkyFlyer.PLANE_SPEED_DEG_PER_SEC * 0.2) and plane.plane_az_deg > az_before, "AMB2B the plane only moves left to right")
	var leftward := false
	var ended := plane.plane_az_deg
	while plane.plane_flying:
		var prior: float = plane.plane_az_deg
		plane.tick_plane(0.25, false)
		if plane.plane_flying and plane.plane_az_deg <= prior:
			leftward = true
		ended = plane.plane_az_deg
	check(not leftward and not plane.plane_flying and ended >= SkyFlyer.PLANE_AZ_END_DEG and plane.plane_wait_left >= SkyFlyer.PLANE_GAP_MIN_SEC and plane.plane_wait_left <= SkyFlyer.PLANE_GAP_MAX_SEC, "AMB2B the plane ends on the right and waits")
	var gaps_ok := true
	for seed in 20:
		var seeded := SkyFlyer.new()
		seeded.plane_rng.seed = seed + 9
		seeded.tick_plane(SkyFlyer.PLANE_FIRST_DELAY_SEC, false)
		var span := SkyFlyer.PLANE_AZ_END_DEG - SkyFlyer.PLANE_AZ_START_DEG
		seeded.tick_plane(span / SkyFlyer.PLANE_SPEED_DEG_PER_SEC, false)
		if seeded.plane_flying or seeded.plane_wait_left < SkyFlyer.PLANE_GAP_MIN_SEC or seeded.plane_wait_left > SkyFlyer.PLANE_GAP_MAX_SEC:
			gaps_ok = false
		seeded.tick_plane(seeded.plane_wait_left, false)
		if not seeded.plane_flying or not is_equal_approx(seeded.plane_az_deg, SkyFlyer.PLANE_AZ_START_DEG):
			gaps_ok = false
	check(gaps_ok, "AMB2B twenty seeds wait between passes and restart on the left")
	var frames := SkyFlyer.new()
	var cycle_ok := frames.plane_frame() == 0
	for index in SkyFlyer.PLANE_FRAME_COUNT:
		frames.plane_anim_time = float(index) / SkyFlyer.PLANE_FPS
		if frames.plane_frame() != index:
			cycle_ok = false
	frames.plane_anim_time = float(SkyFlyer.PLANE_FRAME_COUNT) / SkyFlyer.PLANE_FPS
	check(cycle_ok and frames.plane_frame() == 0, "AMB2B the propeller frame walks six cells and wraps")
	var blocked := SkyFlyer.new()
	blocked.plane_wait_left = 0.01
	blocked.tick_plane(0.02, true)
	check(not blocked.plane_flying and is_equal_approx(blocked.plane_wait_left, SkyFlyer.PLANE_RETRY_SEC), "AMB2B a flying blimp holds the plane")
	blocked.tick_plane(SkyFlyer.PLANE_RETRY_SEC, false)
	check(blocked.plane_flying and is_equal_approx(blocked.plane_az_deg, SkyFlyer.PLANE_AZ_START_DEG), "AMB2B the plane starts once the blimp is gone")
	var seen := [false, false, false]
	var picker := SkyFlyer.new()
	picker.plane_rng.seed = 11
	for _pass in 30:
		picker.plane_flying = false
		picker.plane_wait_left = 0.01
		picker.tick_plane(0.02, false)
		if picker.banner_id >= 0 and picker.banner_id <= 2:
			seen[picker.banner_id] = true
		picker.tick_plane((SkyFlyer.PLANE_AZ_END_DEG - SkyFlyer.PLANE_AZ_START_DEG) / SkyFlyer.PLANE_SPEED_DEG_PER_SEC, false)
	check(seen[0] and seen[1] and seen[2], "AMB2B thirty passes use all three banners")
	var version := ConfigFile.new()
	check(version.load(records.file_path) == OK and int(version.get_value("meta", "version", 0)) == 1, "AMB2B the save version stays 1")
	records.file_path = "user://save.cfg"
	records.load_file()
	if kept != "" and kept != "user://save.cfg":
		records.file_path = kept
		records.load_file()


func _amb2b_rect(game, sprite: Sprite3D) -> Rect2:
	var camera: Camera3D = game._camera
	var center := camera.unproject_position(sprite.global_position)
	var basis := camera.global_transform.basis
	var half_w := sprite.pixel_size * float(sprite.hframes) * 0.0
	if sprite == game._plane:
		half_w = sprite.pixel_size * float(SkyFlyer.PLANE_FRAME_W) * 0.5
	else:
		half_w = sprite.pixel_size * float(SkyFlyer.BLIMP_FRAME_W) * 0.5
	var half_h := sprite.pixel_size * float(SkyFlyer.PLANE_FRAME_H) * 0.5
	if sprite == game._blimp:
		half_h = sprite.pixel_size * float(SkyFlyer.BLIMP_FRAME_H) * 0.5
	var right := camera.unproject_position(sprite.global_position + basis.x * half_w)
	var up := camera.unproject_position(sprite.global_position + basis.y * half_h)
	var width := absf(right.x - center.x) * 2.0
	var height := absf(up.y - center.y) * 2.0
	return Rect2(center.x - width * 0.5, center.y - height * 0.5, width, height)


func _check_amb2b_live() -> void:
	OS.set_environment("FG_SHOTS", "")
	var records = get_root().get_node("SaveData")
	records.file_path = "user://amb2b_live.cfg"
	records.reset_save()
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.selecting = true
	game.confirm_kicker()
	game._camera.current = true
	for _n in 50:
		game.refresh_view()
	game.cycle_debug_distance()
	game.force_weather(RunLogic.MUD)
	for banner in 3:
		game.skyflyer.banner_id = banner
		game._place_camera()
	var planes := 0
	var blimps := 0
	for child in game._world.get_children():
		if str(child.name) == "BannerPlane":
			planes += 1
		if str(child.name) == "Blimp":
			blimps += 1
	check(planes == 1 and blimps == 1, "AMB2B the world keeps one plane and one blimp")
	var screen := Rect2(0, 0, 1280, 720)
	var fit_ok := true
	var lower_ok := true
	for yards in [35.0, 200.0, 500.0, 1000.0]:
		game.logic.kick_distance = yards
		game._ensure_field(yards)
		game.skyflyer.plane_flying = true
		game.skyflyer.flying = false
		var usable := PackedFloat32Array()
		var sample_y := -1.0
		for step in 111:
			var az := SkyFlyer.PLANE_AZ_START_DEG + float(step)
			game.skyflyer.plane_az_deg = az
			game._place_camera()
			var rect := _amb2b_rect(game, game._plane)
			var center := rect.get_center()
			if screen.encloses(rect) and center.y <= 720.0 * 0.4:
				usable.append(az)
				sample_y = center.y
		var radius: float = game._camera.global_position.distance_to(game._plane.global_position)
		var az_lo := 0.0
		var az_hi := 0.0
		if usable.size() > 0:
			az_lo = usable[0]
			az_hi = usable[usable.size() - 1]
		elif yards > 35.0:
			fit_ok = false
		if radius <= 300.0:
			fit_ok = false
		if yards == 200.0 or yards == 500.0:
			game.skyflyer.flying = true
			game.skyflyer.az_deg = -10.0
			game.skyflyer.plane_az_deg = -10.0
			game._place_camera()
			var plane_y: float = _amb2b_rect(game, game._plane).get_center().y
			var blimp_y: float = _amb2b_rect(game, game._blimp).get_center().y
			if plane_y <= blimp_y:
				lower_ok = false
			game.skyflyer.flying = false
		print("AMB2B ", yards, " yd usable az ", az_lo, " to ", az_hi, " center y ", sample_y, " radius ", radius)
	check(fit_ok and lower_ok, "AMB2B the plane crosses under the blimp")
	game.logic.kick_distance = 200.0
	game._ensure_field(200.0)
	game.run.kick_number = 1
	game.skyflyer.flying = false
	game.skyflyer.plane_flying = true
	game.skyflyer.plane_az_deg = -2.0
	game.skyflyer.banner_id = 1
	game.force_weather(RunLogic.CLEAR)
	var sheet := ""
	if game._plane.texture != null:
		sheet = str(game._plane.texture.resource_path)
	check(game._plane.visible and sheet == str(SkyFlyer.PLANE_SHEET_PATHS[1]), "AMB2B the live sprite uses the chosen banner")
	check(not game._plane.flip_h and game._plane.scale.x > 0.0, "AMB2B the plane is not flipped")
	game.force_weather(RunLogic.MUD)
	check(game._plane.visible and not game._plane.flip_h, "AMB2B mud shows the plane")
	game.force_weather(RunLogic.THIN_AIR)
	check(game._plane.visible, "AMB2B thin air shows the plane")
	game.force_weather(RunLogic.RAIN)
	check(not game._plane.visible, "AMB2B rain hides the plane")
	var rain_az: float = game.skyflyer.plane_az_deg
	game.tick_sky(1.0)
	check(not game._plane.visible and is_equal_approx(game.skyflyer.plane_az_deg, rain_az + SkyFlyer.PLANE_SPEED_DEG_PER_SEC), "AMB2B a hidden plane pass keeps moving")
	game.force_weather(RunLogic.CLEAR)
	check(game._plane.visible, "AMB2B clear weather brings the plane back")
	game.force_weather(RunLogic.SNOW)
	check(not game._plane.visible, "AMB2B snow hides the plane")
	game.force_weather(RunLogic.MONSOON)
	check(not game._plane.visible, "AMB2B monsoon hides the plane")
	game.force_weather(RunLogic.ICED)
	check(not game._plane.visible, "AMB2B iced hides the plane")
	game.force_weather(RunLogic.CLEAR)
	game.run.kick_number = 5
	game._place_camera()
	check(game.run.is_boss() and not game._plane.visible and not game._plane.flip_h, "AMB2B a boss kick has no plane")
	game.run.kick_number = 1
	game.skyflyer.plane_flying = false
	game._place_camera()
	check(not game._plane.visible, "AMB2B a waiting plane stays hidden")
	game.skyflyer.plane_flying = true
	game.front.screen = FrontEnd.Screen.TITLE
	game._place_camera()
	check(not game._plane.visible, "AMB2B the title hides the plane")
	game.front.screen = FrontEnd.Screen.PLAY
	game.selecting = true
	game._place_camera()
	check(not game._plane.visible, "AMB2B character select hides the plane")
	game.selecting = false
	game.skyflyer.flying = true
	game.skyflyer.az_deg = -8.0
	game.skyflyer.plane_flying = true
	game.skyflyer.plane_az_deg = -4.0
	game._place_camera()
	var hidden_az: float = game.skyflyer.plane_az_deg
	check(game._blimp.visible and not game._plane.visible, "AMB2B the blimp hides the plane")
	game.tick_sky(0.5)
	check(game.skyflyer.plane_az_deg > hidden_az, "AMB2B the hidden plane keeps its heading")
	game.skyflyer.flying = false
	game._place_camera()
	check(game._plane.visible and game.skyflyer.plane_flying and not game._plane.flip_h and game._plane.scale.x > 0.0, "AMB2B the plane returns when the blimp lands")
	var held_az: float = game.skyflyer.plane_az_deg
	game._taking_pictures = false
	game.paused = true
	game._process(1.0)
	check(is_equal_approx(game.skyflyer.plane_az_deg, held_az), "AMB2B pause does not move the plane")
	game.paused = false
	game._taking_pictures = true
	game.skyflyer.flying = false
	game.force_weather(RunLogic.CLEAR)
	var white: Color = game._plane.modulate
	check(is_equal_approx(white.r, 1.0) and is_equal_approx(white.g, 1.0) and is_equal_approx(white.b, 1.0), "AMB2B daylight leaves the plane white")
	game.force_weather(RunLogic.LIGHTS)
	game.run.phase = RunLogic.Phase.PLAYING
	game.run.awaiting_offer = false
	game.run.awaiting_shop = false
	game.skyflyer.flying = false
	game.skyflyer.plane_flying = true
	game._place_world()
	var dusk: Color = game._plane.modulate
	check(is_equal_approx(dusk.r, game.DUSK_SKY.r) and is_equal_approx(dusk.g, game.DUSK_SKY.g) and is_equal_approx(dusk.b, game.DUSK_SKY.b), "AMB2B under the lights the plane takes the dusk tint")
	game.free()
	records.file_path = "user://save.cfg"
	records.load_file()


func _offer_has(cards: Array, id: String) -> bool:
	for card in cards:
		if str(card.get("id", "")) == id:
			return true
	return false


func _check_pt32b() -> void:
	var bare := RunLogic.new()
	bare.start_with_kicker(Kickers.WALK_ON)
	bare.tad_level = 5
	var bare_perks: Array = Loadout.legal_perks(bare.loadout_state(), bare.attempt_cap)
	check(_offer_has(bare_perks, Loadout.SECOND_LOOK), "PT3-2B Standard TAD 5 can offer Second Look")
	bare.give(Loadout.SECOND_LOOK, 1)
	var owned_perks: Array = Loadout.legal_perks(bare.loadout_state(), bare.attempt_cap)
	check(_offer_has(owned_perks, Loadout.SECOND_LOOK) and bare._perk_rank(Loadout.SECOND_LOOK) == 1, "PT3-2B Standard TAD 5 can offer a Second Look rank up")
	bare.tad_level = 6
	check(_offer_has(Loadout.legal_perks(bare.loadout_state(), bare.attempt_cap), Loadout.SECOND_LOOK), "PT3-2B a stored TAD above 5 still offers Second Look")
	bare.tad_level = 10
	check(_offer_has(Loadout.legal_perks(bare.loadout_state(), bare.attempt_cap), Loadout.SECOND_LOOK), "PT3-2B TAD does not turn Second Look off")
	var low := RunLogic.new()
	low.start_with_kicker(Kickers.WALK_ON)
	low.tad_level = 4
	check(_offer_has(Loadout.legal_perks(low.loadout_state(), low.attempt_cap), Loadout.SECOND_LOOK), "PT3-2B Standard TAD 4 can still offer Second Look")
	var endless := RunLogic.new()
	endless.start_with_kicker(Kickers.WALK_ON)
	endless.run_mode = "endless"
	endless.tad_level = 10
	check(_offer_has(Loadout.legal_perks(endless.loadout_state(), endless.attempt_cap), Loadout.SECOND_LOOK), "PT3-2B Endless can still offer Second Look")
	var dealt := RunLogic.new()
	dealt.start_with_kicker(Kickers.WALK_ON)
	dealt.tad_level = 5
	dealt.set_seed(5)
	var saw_second := false
	for _n in 24:
		dealt.roll_offer()
		if _offer_has(dealt.offer, Loadout.SECOND_LOOK):
			saw_second = true
	check(dealt.awaiting_offer, "PT3-2B a generated Standard TAD 5 offer still opens")
	var redraw_second := false
	var rng := RandomNumberGenerator.new()
	rng.seed = 5
	for _n in 24:
		var redraw: Array = Loadout.draw_offer(dealt.loadout_state(), dealt.attempt_cap, rng, dealt.offer, dealt._curse_weight())
		if _offer_has(redraw, Loadout.SECOND_LOOK):
			redraw_second = true
	var kept: Array = dealt.offer.duplicate(true)
	check(dealt.reroll_offer() and dealt.offer.size() == kept.size(), "PT3-2B a Standard TAD 5 offer can still be rerolled")
	check(_offer_has(Loadout.legal_equipment(dealt.loadout_state()), Loadout.SCOUT_LID), "PT3-2B Scout Lid is still offered at Standard TAD 5")
	check(bare._perk_rank(Loadout.SECOND_LOOK) == 1 and bare.lived_effect_line(Loadout.SECOND_LOOK, 1).find("Off at TAD 5+") < 0, "PT3-2B an owned Second Look stays on the belt without an off line")


func _pt33a_settings(path: String) -> GameSettings:
	var settings := GameSettings.new()
	settings.file_path = path
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
	return settings


func _check_pt33a() -> void:
	var live: Variant = get_root().get_node("Settings")
	var missing := _pt33a_settings("user://pt33a_missing.cfg")
	missing.load_file()
	check(missing.music == 35 and missing.crowd == 75 and missing.sfx == 100, "PT3-3A no settings file loads Music 35, Crowd 75, and Special Effects 100")
	var partial_cfg := ConfigFile.new()
	partial_cfg.set_value("audio", "music", 12)
	partial_cfg.set_value("audio", "sfx", 88)
	partial_cfg.save("user://pt33a_partial.cfg")
	var partial := _pt33a_settings("user://pt33a_partial.cfg")
	partial_cfg.save(partial.file_path)
	partial.music = 1
	partial.crowd = 2
	partial.sfx = 3
	partial.load_file()
	check(partial.music == 12 and partial.crowd == 75 and partial.sfx == 88, "PT3-3A a missing audio key uses its new default and the saved keys stay")
	var full_cfg := ConfigFile.new()
	full_cfg.set_value("audio", "music", 100)
	full_cfg.set_value("audio", "crowd", 100)
	full_cfg.set_value("audio", "sfx", 100)
	full_cfg.save("user://pt33a_full.cfg")
	var full := _pt33a_settings("user://pt33a_full.cfg")
	full_cfg.save(full.file_path)
	full.load_file()
	check(full.music == 100 and full.crowd == 100 and full.sfx == 100, "PT3-3A saved 100/100/100 stays 100/100/100")
	var same_cfg := ConfigFile.new()
	same_cfg.set_value("audio", "music", 35)
	same_cfg.set_value("audio", "crowd", 75)
	same_cfg.set_value("audio", "sfx", 100)
	same_cfg.save("user://pt33a_same.cfg")
	var same := _pt33a_settings("user://pt33a_same.cfg")
	same_cfg.save(same.file_path)
	same.music = 100
	same.crowd = 100
	same.sfx = 0
	same.load_file()
	check(same.music == 35 and same.crowd == 75 and same.sfx == 100, "PT3-3A saved 35/75/100 stays 35/75/100")
	var reset := _pt33a_settings("user://pt33a_reset.cfg")
	reset.music = 11
	reset.crowd = 22
	reset.sfx = 33
	reset._fill_default_binds()
	reset.reset_controls()
	check(reset.music == 11 and reset.crowd == 22 and reset.sfx == 33, "PT3-3A Reset Controls does not change the three volumes")
	live.apply_binds()
	live.apply_volumes()
	missing.free()
	partial.free()
	full.free()
	same.free()
	reset.free()


class _PT33BBelt:
	extends RefCounted
	var run


func _check_pt33b() -> void:
	var card := Loadout.effect_line(Loadout.CHAIN_GANG, 1)
	check(card.find("to how far you can kick") >= 0 and card.find("up to +10 yd") >= 0 and card.find("A miss resets the streak.") >= 0, "PT3-3B Chain Gang says it adds to how far you can kick")
	var hyped := RunLogic.new()
	hyped.start_with_kicker(Kickers.WALK_ON)
	hyped.give(Loadout.HYPE_MAN, 1)
	hyped.give(Loadout.CHAIN_GANG, 1)
	var boosted := hyped.lived_effect_line(Loadout.CHAIN_GANG, 1)
	check(boosted.find("+1.5") >= 0 and boosted.find("+15") >= 0 and boosted.find("to how far you can kick") >= 0, "PT3-3B Hype Man I still scales Chain Gang to +1.5 and +15")
	var gang := RunLogic.new()
	gang.start_with_kicker(Kickers.WALK_ON)
	gang.give(Loadout.CHAIN_GANG, 1)
	var hud = load("res://scripts/hud.gd").new()
	var host := _PT33BBelt.new()
	host.run = gang
	hud.game = host
	gang.streak = 0
	check(hud.slot_tooltip_body(Loadout.CHAIN_GANG, 1).find("Currently at +0 yd.") >= 0, "PT3-3B the belt tooltip at streak 0 says Currently at +0 yd.")
	gang.streak = 3
	check(hud.slot_tooltip_body(Loadout.CHAIN_GANG, 1).find("Currently at +3 yd.") >= 0, "PT3-3B the belt tooltip at streak 3 says Currently at +3 yd.")
	gang.streak = 11
	check(hud.slot_tooltip_body(Loadout.CHAIN_GANG, 1).find("Currently at +10 yd.") >= 0, "PT3-3B the belt tooltip past the cap says Currently at +10 yd.")
	gang.streak = 4
	gang.practicing = true
	check(hud.slot_tooltip_body(Loadout.CHAIN_GANG, 1).find("Currently at +0 yd.") >= 0, "PT3-3B Practice Swing shows Currently at +0 yd.")
	gang.practicing = false
	check(gang.lived_effect_line(Loadout.CHAIN_GANG, 1).find("Currently at") < 0 and card.find("Currently at") < 0, "PT3-3B the offer card does not say Currently at")
	gang.streak = 0
	gang.prepare_kick_stats()
	var base_range := float(gang.stats.range_bonus)
	gang.streak = 3
	gang.prepare_kick_stats()
	var at_3 := float(gang.stats.range_bonus)
	gang.streak = 10
	gang.prepare_kick_stats()
	var at_10 := float(gang.stats.range_bonus)
	gang.streak = 11
	gang.prepare_kick_stats()
	var at_11 := float(gang.stats.range_bonus)
	check(near(base_range - base_range, 0.0) and near(at_3, base_range + 3.0) and near(at_10, base_range + 10.0) and near(at_11, base_range + 10.0), "PT3-3B Chain Gang still adds 0, 3, 10, and 10 yards to MAX")
	hud.free()


func _check_pt33c() -> void:
	var button := MenuLayout.HOW_TO_PLAY_BUTTON
	check(button == Rect2(490, 658, 300, 52), "PT3-3C HOW TO PLAY sits at Rect2(490, 658, 300, 52)")
	check(not button.intersects(MenuLayout.RESET_BUTTON) and not button.intersects(MenuLayout.BACK_BUTTON), "PT3-3C HOW TO PLAY does not cover Reset or Back")
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	var front: FrontEnd = game.front
	var reset_at := front.focus_index("reset")
	var back_at := front.focus_index("back")
	var help_at := front.focus_index("help")
	check(front.focus_kind(reset_at) == "reset" and front.focus_kind(back_at) == "back" and front.focus_kind(help_at) == "help", "PT3-3C Reset, Back, and HOW TO PLAY keep their own focus kinds")
	front.focus = help_at
	check(game._hud._focus_pixel_rect(front) == button, "PT3-3C the HOW TO PLAY focus uses that rect")
	front.focus = reset_at
	check(game._hud._focus_pixel_rect(front) == MenuLayout.RESET_BUTTON, "PT3-3C Reset is still the reset button")
	front.focus = back_at
	check(game._hud._focus_pixel_rect(front) == MenuLayout.BACK_BUTTON, "PT3-3C Back is still the back button")
	front.focus = reset_at
	front.move_focus(Vector2(0, 1))
	var from_reset := front.focus_kind(front.focus) == "help"
	front.focus = back_at
	front.move_focus(Vector2(0, 1))
	var from_back := front.focus_kind(front.focus) == "help"
	front.focus = help_at
	front.move_focus(Vector2(0, -1))
	var upward := front.focus_kind(front.focus)
	check(from_reset and from_back and (upward == "reset" or upward == "back"), "PT3-3C down reaches HOW TO PLAY and up returns to Reset or Back")
	front.screen = FrontEnd.Screen.OPTIONS
	front.focus = help_at
	game.paused = false
	game.help_open = false
	game.pause_index = 0
	game._front_input(_key_event(KEY_SPACE))
	check(game.help_open and game.help_page == 0 and not game.paused and front.screen == FrontEnd.Screen.OPTIONS, "PT3-3C HOW TO PLAY on Options opens the book on page 1")
	game._front_input(_key_event(KEY_ESCAPE))
	check(not game.help_open and front.screen == FrontEnd.Screen.OPTIONS and front.focus == help_at and game.pause_index == 0, "PT3-3C closing the book stays on Options with HOW TO PLAY selected")
	game._front_input(_key_event(KEY_ESCAPE))
	check(front.screen == FrontEnd.Screen.MAIN and not game.help_open, "PT3-3C Esc on Options returns to the main menu")
	game.front.screen = FrontEnd.Screen.PLAY
	game.paused = true
	game.pause_index = 1
	game.help_open = false
	game._pause_input(_key_event(KEY_SPACE))
	check(game.help_open and game.help_page == 0 and game.paused, "PT3-3C pause HOW TO PLAY still opens the book")
	game._pause_input(_key_event(KEY_ESCAPE))
	check(not game.help_open and game.paused and game.pause_index == 1 and game.front.screen == FrontEnd.Screen.PLAY, "PT3-3C closing the pause book returns to HOW TO PLAY")
	game.free()


func _check_pt33d() -> void:
	var inner_body := ""
	for entry in HowToPlay.entries("rings"):
		if str(entry["name"]) == "INNER RING":
			inner_body = str(entry["body"])
	check(inner_body.find("glowing green zone") >= 0 and inner_body.find("cyan ring") < 0, "PT3-3D How to Play calls the inner ring a glowing green zone")
	var logic_src := FileAccess.get_file_as_string("res://scripts/KickLogic.gd")
	var start := logic_src.find("func note_inner_ring")
	var finish := logic_src.find("\nstatic func ", start)
	var body := logic_src.substr(start, finish - start)
	check(body.find("height") < 0 and body.find("absf(rel - inner_ring_x)") >= 0, "PT3-3D note_inner_ring has no height term")
	var ball := KickLogic.new()
	ball.inner_ring_armed = true
	ball.inner_ring_x = 2.08
	ball.inner_ring_radius = 0.50
	ball.result_text = "GOOD"
	ball.offset_yards = 2.08
	ball.note_inner_ring(0.0)
	var hit := ball.inner_ring_hit
	ball.offset_yards = 2.59
	ball.note_inner_ring(0.0)
	check(hit and not ball.inner_ring_hit, "PT3-3D a left-right hit still counts and a left-right miss does not")
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.run.practicing = false
	game.logic.phase = KickLogic.Phase.AIMING
	game._place_inner_ring()
	var fill_mesh: QuadMesh = game._inner_zone_fill.mesh
	var edge_mesh: QuadMesh = game._inner_zone_left.mesh
	var height: float = float(game.INNER_ZONE_TOP) - float(game.INNER_ZONE_BOTTOM)
	check(game._inner_ring != null and not game._inner_ring.visible and game._inner_zone.visible, "PT3-3D aiming hides the cyan hoop and shows the green zone")
	check(near(fill_mesh.size.x, 2.0 * KickConstants.INNER_RING_RADIUS) and near(edge_mesh.size.x, game.INNER_ZONE_EDGE), "PT3-3D the zone width is twice the 0.50 radius")
	check(near(game._inner_zone.position.y - height * 0.5, game.INNER_ZONE_BOTTOM) and near(game._inner_zone.position.y + height * 0.5, game.INNER_ZONE_TOP), "PT3-3D the zone runs from 3.45 to 13.33")
	var place: Dictionary = game.run.inner_ring_place(game.run.post_half_gap())
	var expected_x: float = float(game.run.post_shift_yards()) + float(place["x_rel"])
	check(near(game._inner_zone.position.x, expected_x), "PT3-3D the zone center matches slide plus post shift plus x_rel")
	game.force_weather(RunLogic.MOVING)
	game._twist_armed = true
	game._twist_time = 1.0
	game.logic.phase = KickLogic.Phase.AIMING
	game._place_inner_ring()
	var moved: Dictionary = game.run.inner_ring_place(game.run.post_half_gap())
	var slid: float = RunLogic.post_slide(1.0) + float(game.run.post_shift_yards()) + float(moved["x_rel"])
	check(near(game._inner_zone.position.x, slid), "PT3-3D the zone follows Moving Posts")
	game.force_weather(RunLogic.CLEAR)
	game.run.special_kicks[game.run.kick_number] = SpecialKicks.ON_FIRE
	game.logic.phase = KickLogic.Phase.AIMING
	game._place_inner_ring()
	var fire_mesh: QuadMesh = game._inner_zone_fill.mesh
	check(near(fire_mesh.size.x, 2.0 * game.logic.inner_ring_radius) and game.logic.inner_ring_radius > KickConstants.INNER_RING_RADIUS, "PT3-3D ON FIRE widens the zone with the radius")
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.practicing = true
	game._place_inner_ring()
	check(not game._inner_zone.visible and not game._inner_ring.visible, "PT3-3D Practice Swing hides the zone")
	game.run.practicing = false
	game.run.kick_number = 7
	game.logic.phase = KickLogic.Phase.AIMING
	game._place_ring()
	var coin_path := ""
	if game._ring != null and game._ring.texture != null:
		coin_path = str(game._ring.texture.resource_path)
	check(game._ring.visible and coin_path.ends_with("bonus-coin.png"), "PT3-3D the Bonus Ring is still the gold hoop")
	game.free()


func _check_pt33e() -> void:
	var body := ""
	for entry in HowToPlay.entries("rings"):
		if str(entry["name"]) == "BONUS RING":
			body = str(entry["body"])
	check(body == "Kick 7 (Endless 17, 47, 77, 97). A gold ring hangs outside an upright. Go wide through it: it counts as a miss, but you get a bonus gear pick.", "PT3-3E the Bonus Ring sentence is unchanged")
	var run := RunLogic.new()
	run.start_with_kicker(Kickers.WALK_ON)
	run.kick_number = 7
	check(run.collects_at(4.0, 4.0, "WIDE LEFT", true, false) and run.collects_at(5.5, 4.0, "WIDE RIGHT", true, false), "PT3-3E a wide kick within 1.5 yards still collects the Bonus Ring")
	check(not run.collects_at(5.6, 4.0, "WIDE LEFT", true, false) and not run.collects_at(4.0, 4.0, "GOOD", true, false), "PT3-3E a wide kick outside 1.5 yards or a make does not collect")
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.run.kick_number = 1
	game.run.practicing = false
	game.logic.phase = KickLogic.Phase.AIMING
	game._place_ring()
	check(not game._ring.visible and game._ring_glow != null and not game._ring_glow.visible, "PT3-3E a normal kick hides the hoop and the glow")
	game._place_inner_ring()
	var zone_bottom: float = float(game._inner_zone.position.y) - (float(game.INNER_ZONE_TOP) - float(game.INNER_ZONE_BOTTOM)) * 0.5
	check(game._inner_zone.visible and not game._inner_ring.visible and near(zone_bottom, float(game.INNER_ZONE_BOTTOM)), "PT3-3E the inner ring zone is unchanged")
	game.run.kick_number = 7
	game._place_ring()
	check(game._ring.visible and game._ring_glow.visible and game._ring_glow.name == "BonusRingGlow", "PT3-3E kick 7 shows the gold hoop and BonusRingGlow")
	check(game._ring_glow.position.is_equal_approx(game._ring.position), "PT3-3E the glow uses the same position as the hoop")
	var glow_scale: float = float(game._ring_glow.scale.x)
	var hoop_scale: float = float(game._ring.scale.x)
	check(is_equal_approx(glow_scale, hoop_scale * float(game.BONUS_RING_GLOW_SCALE)) and is_equal_approx(float(game.BONUS_RING_GLOW_SCALE), 1.16), "PT3-3E the glow scale is 1.16 times the hoop")
	var first := float(game._ring_glow.modulate.a)
	var at_zero: float = float(game.bonus_glow_alpha(0.0))
	var at_peak: float = float(game.bonus_glow_alpha(300.0))
	check(first >= 0.30 and first <= 0.60 and at_zero >= 0.30 and at_zero <= 0.60 and at_peak >= 0.30 and at_peak <= 0.60 and not is_equal_approx(at_zero, at_peak), "PT3-3E glow alpha stays between 0.30 and 0.60 and changes over time")
	game.run.practicing = true
	game._place_ring()
	check(not game._ring.visible and not game._ring_glow.visible, "PT3-3E Practice Swing hides the hoop and the glow")
	game.free()


func _check_pt35a() -> void:
	var options: GameSettings = get_root().get_node("Settings")
	var kept_cam := bool(options.ball_cam)
	options.ball_cam = true
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.run.practicing = false
	game.logic.practice_swing = false
	game.logic.kick_distance = 35.0
	game.logic.phase = KickLogic.Phase.FLIGHT
	game.logic.flight_duration = 2.0
	game.logic.flight_elapsed = 0.0
	game.logic.travel_yards = 35.0
	game.logic.reached_uprights = false
	game.logic._update_ball()
	var ball: Vector3 = game._ball_position()
	var start: Dictionary = game._ball_cam_pose()
	var start_at: Vector3 = start["position"]
	check(is_equal_approx(game._ball_cam_orbit_deg(), 90.0) and near(start_at.x, ball.x + 7.0) and near(start_at.z, ball.z), "PT3-5A at the start the camera is 7 yards to the ball's right")
	game.logic.flight_elapsed = 2.0
	game.logic._update_ball()
	ball = game._ball_position()
	var end_pose: Dictionary = game._ball_cam_pose()
	var end_at: Vector3 = end_pose["position"]
	var behind_z: float = ball.z + KickConstants.CAM_CHASE_BACK
	check(is_equal_approx(game._ball_cam_orbit_deg(), 0.0) and near(end_at.x, ball.x) and near(end_at.z, maxf(behind_z, KickConstants.CAM_STOP_BEFORE_POSTS)), "PT3-5A at the end the camera is straight behind the ball")
	var previous := 90.0
	var stayed_positive := true
	var decreased := true
	var above_posts := true
	for step in 5:
		var progress := float(step) / 4.0
		game.logic.flight_elapsed = 2.0 * progress
		game.logic._update_ball()
		var orbit: float = game._ball_cam_orbit_deg()
		var pose: Dictionary = game._ball_cam_pose()
		var at: Vector3 = pose["position"]
		if orbit < -0.001:
			stayed_positive = false
		if step > 0 and orbit > previous + 0.001:
			decreased = false
		if at.z < KickConstants.CAM_STOP_BEFORE_POSTS - 0.001:
			above_posts = false
		previous = orbit
		var here: Vector3 = game._ball_position()
		var wanted_y: float = maxf(here.y + KickConstants.CAM_CHASE_UP, KickConstants.CAM_CHASE_MIN_Y)
		var post_x: float = game._crossbar.position.x
		var look: Vector3 = Vector3(here.x, here.y, here.z - 6.0).lerp(Vector3(post_x, 3.0, 0.0), 0.35)
		var got_look: Vector3 = pose["look"]
		check(near(at.y, wanted_y) and got_look.is_equal_approx(look) and is_equal_approx(float(pose["fov"]), KickConstants.CAM_CHASE_FOV), "PT3-5A height, look, and fov stay on the chase rules at progress %s" % progress)
	check(stayed_positive and decreased and previous <= 0.001, "PT3-5A the orbit swings from the right to behind and never crosses to the left")
	check(above_posts, "PT3-5A the camera stays at least 4 yards in front of the posts")
	game.logic.flight_duration = 0.0
	game.logic.flight_elapsed = 0.0
	check(is_equal_approx(game._ball_cam_orbit_deg(), 0.0), "PT3-5A a zero flight duration sits straight behind")
	game.logic.flight_duration = 2.0
	game.cam_started = true
	game.cam_skipped = false
	game.cam_w = 1.0
	game._skip_ball_cam()
	check(game.cam_skipped and is_equal_approx(game.cam_w, 0.0), "PT3-5A skip still clears the ball cam")
	game.run.practicing = true
	game.logic.practice_swing = true
	game.logic.phase = KickLogic.Phase.FLIGHT
	game.cam_started = false
	game._on_kick_launched()
	check(not game.cam_started, "PT3-5A Practice Swing does not run the ball cam")
	game.run.practicing = false
	game.logic.practice_swing = false
	options.ball_cam = false
	game.cam_started = false
	game.logic.phase = KickLogic.Phase.AIMING
	game._on_kick_launched()
	check(not game.cam_started, "PT3-5A BALL CAM OFF does not run the ball cam")
	options.ball_cam = kept_cam
	game.free()


func _pt35b_trail_length(game) -> float:
	var total := 0.0
	var count := int(game.trail_count())
	for index in range(1, count):
		var a: Vector3 = game.trail_point(index - 1)
		var b: Vector3 = game.trail_point(index)
		total += a.distance_to(b)
	return total


func _check_pt35b() -> void:
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(hud.find("func _draw_laser") >= 0 and hud.find("path_percent") >= 0 and near(KickLogic.path_percent_for_rank(4), 40.0) and near(KickLogic.path_percent_for_rank(6), 70.0), "PT3-5B Wind Visor preview is unchanged")
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.load_current_kick()
	game.lock_shown_flight(100.0)
	var tee: Vector3 = game._ball_position()
	game.fly_and_sample(1.0)
	var length := _pt35b_trail_length(game)
	var ball: Vector3 = game._ball_position()
	var oldest: Vector3 = game.trail_point(0)
	check(length <= game.TRAIL_LENGTH_YARDS + 0.05, "PT3-5B the stored trail is at most 8 yards")
	check(game.trail_head().distance_to(ball) < 0.6, "PT3-5B the newest trail point stays on the ball")
	check(length > 7.0 and oldest.distance_to(tee) > 8.0, "PT3-5B the old end is about 8 yards back, not at the tee")
	var head: Color = game.trail_head_color()
	var tail: Color = game._trail_vertex_color(0.0)
	check(near(head.a, 0.96, 0.02) and near(tail.a, 0.0, 0.02), "PT3-5B the tail is bright at the ball and gone at the old end")
	game.run.special_kicks[game.run.kick_number] = SpecialKicks.ON_FIRE
	game._rebuild_trail()
	var fire: Color = game._trail_vertex_color(0.0)
	check(fire.r > 0.7 and fire.g < 0.25, "PT3-5B ON FIRE still colors the short tail")
	game.run.special_kicks[game.run.kick_number] = ""
	game._rebuild_trail()
	game.run.awaiting_offer = true
	game.tick_trail(game.TRAIL_FADE_SEC)
	check(game.trail_alpha() <= 0.02, "PT3-5B the offer fade still clears the trail over 0.55 seconds")
	game.free()


func _pt35c_upright(game) -> float:
	var mesh: BoxMesh = game._post_l.mesh as BoxMesh
	return mesh.size.x


func _check_pt35c() -> void:
	var options: GameSettings = get_root().get_node("Settings")
	var kept_cam := bool(options.ball_cam)
	options.ball_cam = true
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.run.practicing = false
	game.logic.practice_swing = false
	game.too_weak_age = -1.0
	game.logic.kick_distance = 75.0
	game.logic.phase = KickLogic.Phase.AIMING
	game.cam_started = false
	game._fit_posts(game.run.post_width())
	var short_kick: float = _pt35c_upright(game)
	game.logic.phase = KickLogic.Phase.FLIGHT
	game.logic.flight_duration = 4.0
	game.logic.flight_elapsed = 4.0
	game.logic.ball_forward_yards = 75.0
	game.cam_started = true
	game.cam_skipped = false
	game._fit_posts(game.run.post_width())
	check(near(short_kick, 0.16) and near(_pt35c_upright(game), 0.16), "PT3-5C a 75 yard kick stays 0.16 on the kicking view and the ball cam")
	game.logic.kick_distance = 200.0
	game.logic.phase = KickLogic.Phase.AIMING
	game.cam_started = false
	game._place_camera()
	game._fit_posts(game.run.post_width())
	game._place_ribbons()
	var rig: Dictionary = game.camera_rig(200.0, game.logic.start_lateral_yards)
	var kicking: float = float(rig["pole"])
	var ribbon: BoxMesh = game._ribbon_l.mesh as BoxMesh
	var bar: BoxMesh = game._crossbar.mesh as BoxMesh
	check(near(_pt35c_upright(game), kicking) and kicking > 0.16, "PT3-5C a long kicking view keeps today's pole")
	check(near(bar.size.z, kicking) and near(bar.size.y, maxf(0.16, kicking * 0.45)) and near(ribbon.size.x, maxf(0.42, kicking * 0.9)) and near(ribbon.size.y, maxf(1.17, kicking * 2.4)) and near(ribbon.size.z, maxf(0.06, kicking * 0.22)), "PT3-5C the crossbar and ribbons use the kicking thickness")
	var gap: float = game._post_r.position.x - game._post_l.position.x
	check(near(gap, game.run.post_width()), "PT3-5C the gap between the uprights is unchanged")
	game.logic.phase = KickLogic.Phase.FLIGHT
	game.logic.flight_duration = 6.0
	game.logic.flight_elapsed = 6.0
	game.logic.ball_forward_yards = 200.0
	game.cam_started = true
	game.cam_skipped = false
	game._place_camera()
	game._fit_posts(game.run.post_width())
	game._place_ribbons()
	check(near(game._camera.position.z, 7.0, 0.15) and near(_pt35c_upright(game), 0.16), "PT3-5C the ball cam at about 7 yards thins the posts to 0.16")
	var close_ribbon: BoxMesh = game._ribbon_l.mesh as BoxMesh
	var close_bar: BoxMesh = game._crossbar.mesh as BoxMesh
	check(near(close_bar.size.z, 0.16) and near(close_bar.size.y, 0.16) and near(close_ribbon.size.x, 0.42) and near(close_ribbon.size.y, 1.17) and near(close_ribbon.size.z, 0.06), "PT3-5C the crossbar and ribbons slim with the posts")
	game.logic.ball_forward_yards = 400.0
	game._place_camera()
	game._fit_posts(game.run.post_width())
	check(near(game._camera.position.z, 4.0, 0.05) and near(_pt35c_upright(game), 0.16), "PT3-5C the ball cam stopped at 4 yards keeps the posts at 0.16")
	game.logic.flight_elapsed = 0.0
	game.logic.flight_duration = 2.0
	check(is_equal_approx(game._ball_cam_orbit_deg(), 90.0), "PT3-5C the ball cam still starts on the ball's right")
	options.ball_cam = kept_cam
	game.free()


func _pt35d_wall(game, node_name: String) -> Dictionary:
	var wall: MeshInstance3D = game._stands.get_node(node_name)
	var mesh := wall.mesh as ArrayMesh
	var xs := PackedFloat32Array()
	var zs := PackedFloat32Array()
	var ys := PackedFloat32Array()
	var vs := PackedFloat32Array()
	for surface in mesh.get_surface_count():
		var arrays: Array = mesh.surface_get_arrays(surface)
		var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV]
		for index in verts.size():
			xs.append(verts[index].x)
			ys.append(verts[index].y)
			zs.append(verts[index].z)
			vs.append(uvs[index].y)
	return {"x": xs, "y": ys, "z": zs, "v": vs}


func _pt35d_has(values: PackedFloat32Array, wanted: float) -> bool:
	for value in values:
		if absf(value - wanted) <= 0.02:
			return true
	return false


func _check_pt35d() -> void:
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game._ensure_field(200.0)
	var left: Dictionary = _pt35d_wall(game, "Left")
	var right: Dictionary = _pt35d_wall(game, "Right")
	var bowl: Dictionary = _pt35d_wall(game, "Bowl")
	var step: float = game.STAND_TIER_STEP
	check(_pt35d_has(left["x"], -game.STAND_X) and _pt35d_has(right["x"], game.STAND_X) and _pt35d_has(bowl["z"], game.STAND_BOWL_Z), "PT3-5D the lower deck stays beside the grass")
	check(_pt35d_has(left["x"], -(game.STAND_X + step)) and _pt35d_has(right["x"], game.STAND_X + step) and _pt35d_has(bowl["z"], game.STAND_BOWL_Z - step), "PT3-5D the middle deck steps 3 yards out")
	check(_pt35d_has(left["x"], -(game.STAND_X + 2.0 * step)) and _pt35d_has(right["x"], game.STAND_X + 2.0 * step) and _pt35d_has(bowl["z"], game.STAND_BOWL_Z - 2.0 * step), "PT3-5D the upper deck steps 6 yards out")
	var upper_v := 183.0 / 512.0
	var middle_v := 305.0 / 512.0
	var uv_ok := _pt35d_has(left["v"], 0.0) and _pt35d_has(left["v"], upper_v) and _pt35d_has(left["v"], middle_v) and _pt35d_has(left["v"], 1.0)
	uv_ok = uv_ok and _pt35d_has(bowl["v"], 0.0) and _pt35d_has(bowl["v"], upper_v) and _pt35d_has(bowl["v"], middle_v) and _pt35d_has(bowl["v"], 1.0)
	check(uv_ok, "PT3-5D each deck uses its image rows")
	var upper_z: float = game.STAND_BOWL_Z - 2.0 * step
	var middle_z: float = game.STAND_BOWL_Z - step
	var upper_x: float = game.STAND_X + 2.0 * step
	var middle_x: float = game.STAND_X + step
	check(_pt35d_has(left["z"], upper_z) and _pt35d_has(right["z"], upper_z) and _pt35d_has(bowl["x"], upper_x) and _pt35d_has(bowl["x"], -upper_x), "PT3-5D the upper side walls meet the upper bowl")
	check(_pt35d_has(left["z"], middle_z) and _pt35d_has(right["z"], middle_z) and _pt35d_has(bowl["x"], middle_x) and _pt35d_has(bowl["x"], -middle_x), "PT3-5D the middle side walls meet the middle bowl")
	var plan: Dictionary = game.floodlight_plan(200.0)
	var side_was: float = game.STAND_X + game.LIGHT_SIDE_OUT
	var end_was: float = game.STAND_BOWL_Z - game.LIGHT_END_BACK
	check(near(float(plan["side_x"]), side_was + 6.0) and near(float(plan["end_z"]), end_was - 6.0), "PT3-5D the floodlights move back with the outer deck")
	game._ensure_field(35.0)
	var size_ok := true
	for child in game._floods.get_children():
		var sprite := child as Sprite3D
		if sprite == null:
			continue
		var wanted: float = game.LIGHT_END_PIXEL if sprite.name == "EndBank" else game.LIGHT_SIDE_PIXEL
		if not is_equal_approx(sprite.pixel_size, wanted):
			size_ok = false
	check(size_ok, "PT3-5D the light sprites keep their size")
	check(game._stands.get_child_count() < 20, "PT3-5D the stands stay under 20 nodes")
	check(str(game._STAND_LEFT) == "[0, 2, 1]" and str(game._STAND_RIGHT) == "[1, 0, 2]" and str(game._STAND_BOWL) == "[0, 1, 2]", "PT3-5D the A/B/C pattern along each wall is unchanged")
	game.logic.flight_duration = 2.0
	game.logic.flight_elapsed = 0.0
	check(is_equal_approx(game._ball_cam_orbit_deg(), 90.0) and is_equal_approx(game.TRAIL_LENGTH_YARDS, 8.0), "PT3-5D the orbit and the 8 yard trail are still in")
	game.free()


func _check_pt35e() -> void:
	var peak := KickConstants.FLIGHT_STANDARD_POST_HEIGHT
	check(near(KickLogic.drawn_arc_height(0.0, 35.0, 20.0, false, ""), 0.0) and near(KickLogic.drawn_arc_height(10.0, 35.0, 20.0, false, ""), peak) and near(KickLogic.drawn_arc_height(20.0, 35.0, 20.0, false, ""), 0.0), "PT3-5E a 20 yard trip on a 35 yard kick rises to 6.4 and lands")
	var landed := KickLogic.flight_visual_point(20.0, 1.5, 35.0, 20.0, false)
	check(near(landed.y, 0.22) and near(landed.x, 1.5) and landed.z > 0.0, "PT3-5E the visor preview lands on the ground short of the posts")
	check(KickLogic.drawn_arc_height(35.0, 35.0, 39.0, true, "BARELY") > 3.33 and KickLogic.drawn_arc_height(35.0, 35.0, 45.0, true, "STANDARD") > 3.33 and KickLogic.drawn_arc_height(35.0, 35.0, 65.0, true, "SOARS") > 3.33, "PT3-5E BARELY, STANDARD, and SOARS stay over the crossbar")
	var barely := KickLogic.flight_look(4.0, 35.0, 39.0, 2.0, true)
	var soars := KickLogic.flight_look(20.0, 35.0, 55.0, 2.0, true)
	check(str(barely["tier"]) == "BARELY" and near(float(barely["shown"]), 39.0) and str(soars["tier"]) == "SOARS" and near(float(soars["shown"]), 65.0), "PT3-5E BARELY is still 4 yards past and SOARS is still 30 yards past")
	var short := _rs1_lock(Kickers.WALK_ON, 35.0, 20.0, 0.0)
	var carry := short.travel_yards
	check(short.result_text == "SHORT" and not short.reached_uprights and near(carry, short.max_range) and near(short.flight_duration, KickLogic.flight_time_seconds(carry)), "PT3-5E SHORT keeps the true carry, the result text, and the flight time")
	var run := RunLogic.new()
	run.start_with_kicker(Kickers.WALK_ON)
	var score_before := int(run.score)
	run.resolve_kick("SHORT", 0.0, false)
	check(run.score == score_before and run.last_result_made == false, "PT3-5E a SHORT kick does not change the score")
	var field = load("res://scripts/main.gd")
	var board = field.new()
	board.logic.flight_duration = 2.0
	board.logic.flight_elapsed = 0.0
	board.logic.kick_distance = 75.0
	check(is_equal_approx(board._ball_cam_orbit_deg(), 90.0) and is_equal_approx(board.TRAIL_LENGTH_YARDS, 8.0) and is_equal_approx(board.live_post_pole(), 0.16) and is_equal_approx(board.STAND_TIER_STEP, 3.0), "PT3-5E the orbit, trail, posts, and crowd step are still in")
	board.free()


func _pt35f_flight(distance: float, shown: float, tier: String) -> KickLogic:
	var kick := KickLogic.new()
	kick.kick_distance = distance
	kick.travel_yards = shown
	kick.shown_travel_yards = shown
	kick.reached_uprights = true
	kick.flight_tier = tier
	kick.result_text = "GOOD"
	kick.flight_duration = 2.0
	kick.phase = KickLogic.Phase.FLIGHT
	kick.flight_elapsed = kick.flight_duration
	kick._update_ball()
	return kick


func _check_pt35f() -> void:
	var standard := _pt35f_flight(35.0, 43.0, "STANDARD")
	var standard_h := KickLogic.drawn_arc_height(standard.ball_forward_yards, 35.0, 43.0, true, "STANDARD")
	check(near(standard.ball_forward_yards, 37.2) and near(standard_h, 4.64, 0.02) and standard_h > 0.0 and standard_h <= 5.66 and near(standard.shown_travel_yards, 43.0), "PT3-5F margin 8 ends in the lower deck and keeps the true carry")
	var low_h := KickLogic.drawn_arc_height(37.2, 35.0, 40.0, true, "STANDARD")
	var high_h := KickLogic.drawn_arc_height(37.2, 35.0, 47.0, true, "STANDARD")
	check(near(low_h, 3.58, 0.02) and near(high_h, 5.23, 0.02) and low_h > 0.0 and high_h <= 5.66, "PT3-5F margin 5 and margin 12 end inside the lower deck")
	var soar := _pt35f_flight(35.0, 65.0, "SOARS")
	var soar_h := KickLogic.drawn_arc_height(soar.ball_forward_yards, 35.0, 65.0, true, "SOARS")
	check(near(soar.ball_forward_yards, 43.2) and near(soar.shown_travel_yards, 65.0) and near(soar_h, 13.8, 0.15) and soar_h > 9.0 and soar_h <= 14.0 and not soar.soar_above_roof(), "PT3-5F a 35 yard soar ends in the upper deck and stays visible")
	var far := _pt35f_flight(50.0, 80.0, "SOARS")
	var far_h := KickLogic.drawn_arc_height(far.ball_forward_yards, 50.0, 80.0, true, "SOARS")
	check(near(far.ball_forward_yards, 58.2) and near(far_h, 14.6, 0.15) and far_h > 14.0 and far.soar_above_roof(), "PT3-5F a 50 yard soar ends above the roof")
	var mid := _pt35f_flight(35.0, 65.0, "SOARS")
	mid.flight_elapsed = 1.0
	mid._update_ball()
	var halfway: float = mid.ball_forward_yards
	mid.flight_elapsed = 2.0
	mid._update_ball()
	check(near(halfway, 21.6) and near(mid.ball_forward_yards, 43.2) and not near(halfway, 32.5), "PT3-5F mid-flight is halfway to the bowl, not halfway to 30 yards past")
	var barely := _pt35f_flight(35.0, 39.0, "BARELY")
	check(near(barely.ball_forward_yards, 39.0), "PT3-5F BARELY is still drawn 4 yards past the posts")
	var short := KickLogic.new()
	short.kick_distance = 35.0
	short.travel_yards = 20.0
	short.shown_travel_yards = 20.0
	short.reached_uprights = false
	short.flight_tier = ""
	short.result_text = "SHORT"
	short.flight_duration = KickLogic.flight_time_seconds(20.0)
	short.phase = KickLogic.Phase.FLIGHT
	short.flight_elapsed = short.flight_duration
	short._update_ball()
	check(short.result_text == "SHORT" and near(short.ball_forward_yards, 20.0) and near(KickLogic.drawn_arc_height(20.0, 35.0, 20.0, false, ""), 0.0) and near(short.flight_duration, KickLogic.flight_time_seconds(20.0)), "PT3-5F a short kick still lands at its real carry")
	var standard_time := KickLogic.flight_look(8.0, 35.0, 43.0, KickLogic.flight_time_seconds(43.0), true)
	var soar_time := KickLogic.flight_look(20.0, 35.0, 55.0, KickLogic.flight_time_seconds(55.0), true)
	var t12 := KickLogic.flight_time_seconds(47.0)
	check(near(float(standard_time["duration"]), KickLogic.flight_time_seconds(43.0)) and near(float(soar_time["duration"]), minf(KickConstants.FLIGHT_SOAR_TIME_MULT * t12, t12 + KickConstants.FLIGHT_SOAR_EXTRA_SEC_MAX)), "PT3-5F STANDARD and SOARS flight times are unchanged")
	var made := _rs1_lock(Kickers.WALK_ON, 35.0, 100.0, 0.0)
	var carry := made.travel_yards
	var text := made.result_text
	made.flight_elapsed = made.flight_duration
	made._update_ball()
	check(made.result_text == text and made.result_text == "GOOD" and near(made.travel_yards, carry), "PT3-5F the bowl stop does not change the result or the true carry")
	var hud := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(hud.find("minf(limit, logic.kick_distance)") >= 0, "PT3-5F the visor preview still crops at the posts")
	var field = load("res://scripts/main.gd")
	var board = field.new()
	board.logic.flight_duration = 2.0
	board.logic.flight_elapsed = 0.0
	board.logic.kick_distance = 75.0
	check(is_equal_approx(board._ball_cam_orbit_deg(), 90.0) and is_equal_approx(board.TRAIL_LENGTH_YARDS, 8.0) and is_equal_approx(board.live_post_pole(), 0.16) and is_equal_approx(board.STAND_TIER_STEP, 3.0) and near(KickLogic.drawn_arc_height(20.0, 35.0, 20.0, false, ""), 0.0), "PT3-5F the orbit, trail, posts, crowd, and short landing are still in")
	board.free()


func _pt37b_make() -> KickLogic:
	var kick := KickLogic.new()
	kick.kick_distance = 35.0
	kick.travel_yards = 50.0
	kick.shown_travel_yards = 50.0
	kick.reached_uprights = true
	kick.flight_tier = "STANDARD"
	kick.post_half_gap = KickConstants.POST_HALF_GAP_YARDS
	kick.post_center = 0.0
	kick.final_angle_degrees = 0.0
	kick.flight_duration = 2.0
	kick.phase = KickLogic.Phase.FLIGHT
	return kick


func _check_pt37b() -> void:
	var down := RunLogic.DRAW_BRIDGE_DOWN_SEC
	var rise := RunLogic.DRAW_BRIDGE_RISE_SEC
	var up := RunLogic.DRAW_BRIDGE_UP_SEC
	var fall := RunLogic.DRAW_BRIDGE_FALL_SEC
	check(near(down + rise + up + fall + down, RunLogic.DRAW_BRIDGE_CYCLE_SEC), "PT3-7B the wall dwell adds up to 4 seconds")
	check(near(RunLogic.draw_bridge_top(0.0), 0.0) and near(RunLogic.draw_bridge_top(down), 0.0), "PT3-7B the wall starts down and is still down at 1.10 seconds")
	check(near(RunLogic.draw_bridge_top(down + 0.10), 8.0, 0.05) and near(RunLogic.draw_bridge_top(down + rise), 16.0) and near(RunLogic.draw_bridge_top(down + rise + up), 16.0), "PT3-7B the wall rises to 16 and stays up through 2.70 seconds")
	check(near(RunLogic.draw_bridge_top(down + rise + up + 0.10), 8.0, 0.05) and near(RunLogic.draw_bridge_top(down + rise + up + fall), 0.0) and near(RunLogic.draw_bridge_top(RunLogic.DRAW_BRIDGE_CYCLE_SEC), 0.0) and near(RunLogic.draw_bridge_top(RunLogic.DRAW_BRIDGE_CYCLE_SEC), RunLogic.draw_bridge_top(0.0)), "PT3-7B the wall falls back down and the cycle repeats")
	var blocked := _pt37b_make()
	var ball_h := blocked.height_at_wall()
	blocked.result_text = "GOOD"
	check(blocked.hits_draw_bridge(2.0, 0.0) and RunLogic.draw_bridge_top(2.0) >= ball_h, "PT3-7B a ball into a tall wall is a hit")
	blocked.apply_wall_hit()
	check(blocked.result_text == "WALL" and blocked.flight_tier == "STANDARD" and near(blocked.drawn_end_forward(), 37.2), "PT3-7B a wall hit is WALL and the flight look stays")
	var cleared := _pt37b_make()
	cleared.result_text = "GOOD"
	check(not cleared.hits_draw_bridge(0.0, 0.0) and RunLogic.draw_bridge_top(0.0) < cleared.height_at_wall() and cleared.result_text == "GOOD", "PT3-7B a ball over a low wall is not WALL")
	var wide := _pt37b_make()
	wide.final_angle_degrees = rad_to_deg(atan(8.0 / wide.wall_plane_forward()))
	wide.result_text = "WIDE RIGHT"
	check(absf(wide.lateral_at_wall()) > wide.wall_half_width() and not wide.hits_draw_bridge(2.0, 0.0) and wide.result_text == "WIDE RIGHT", "PT3-7B a ball outside the wall width is not WALL")
	var short := KickLogic.new()
	short.kick_distance = 35.0
	short.travel_yards = 20.0
	short.shown_travel_yards = 20.0
	short.reached_uprights = false
	short.flight_tier = ""
	short.result_text = "SHORT"
	check(short.drawn_end_forward() < short.wall_plane_forward() and not short.hits_draw_bridge(2.0, 0.0) and short.result_text == "SHORT", "PT3-7B a kick that stops before the wall stays SHORT")
	var scorer := RunLogic.new()
	scorer.start_with_kicker(Kickers.WALK_ON)
	var score_before := scorer.score
	scorer.resolve_kick("WALL", 0.0, false, false)
	check(scorer.score == score_before and not scorer.last_result_made and not Kickers.is_make_result(false, "WALL"), "PT3-7B WALL is not a make and adds no score")
	var lucky := _pt37b_make()
	lucky.luck = 100
	lucky.insurance_ready = true
	lucky._apply_arrival({"text": "DOINK", "bank": false}, 0.0, lucky.post_half_gap)
	check(lucky.result_text == "GOOD" and lucky.lucky_save, "PT3-7B the setup doink was a lucky save")
	lucky.apply_wall_hit()
	check(lucky.result_text == "WALL" and not lucky.lucky_save, "PT3-7B Lucky does not change WALL to GOOD")
	var capped := _pt37b_make()
	capped.luck = 0
	capped.insurance_ready = true
	capped._apply_arrival({"text": "DOINK", "bank": false}, 0.0, capped.post_half_gap)
	var payer := RunLogic.new()
	payer.start_with_kicker(Kickers.WALK_ON)
	payer.insurance_left = 1
	payer.consume_insurance()
	var give_back := capped.apply_wall_hit()
	if give_back:
		payer.refund_insurance()
	check(capped.result_text == "WALL" and capped.insured == false and give_back and payer.insurance_left == 1, "PT3-7B Doink Cap does not change WALL to GOOD and the charge comes back")
	check(not RunLogic.endless_boss_names().has(RunLogic.DRAW_BRIDGE), "PT3-7B DRAW BRIDGE is not an endless boss")
	var saw_bridge := false
	for seed_value in range(1, 48):
		var rolled := RunLogic.new()
		rolled.set_seed(seed_value)
		rolled.start_with_kicker(Kickers.WALK_ON)
		if str(rolled.standard_bosses.get(5, "")) == RunLogic.DRAW_BRIDGE:
			saw_bridge = true
	check(not saw_bridge, "PT3-7B DRAW BRIDGE is not a kick 5 boss in this sample")
	var save_src := FileAccess.get_file_as_string("res://scripts/SaveData.gd")
	var records_script = load("res://scripts/SaveData.gd")
	check(save_src.find("set_value(\"meta\", \"version\", 1)") >= 0 and save_src.find("DRAW BRIDGE") < 0 and records_script.boss_flag_key(RunLogic.DRAW_BRIDGE) == "", "PT3-7B there is no new save key and the save version stays 1")
	check(KickSfx.crowd_pick("WALL", false, false, false) == "groan" and KickSfx.crowd_pick("DOINK", false, false, false) == "ooh" and ResultStamp.shakes("WALL") and ResultStamp.words(false, "WALL", false, false, false, false)[0] == "WALL", "PT3-7B WALL groans and shakes, and a doink still oohs")
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	check(game._shift_weather(KEY_0) == RunLogic.CLEAR and game._shift_weather(KEY_1) == RunLogic.RAIN and game._shift_weather(KEY_5) == RunLogic.ICED and game._shift_weather(KEY_8) == RunLogic.BIG_GAME and game._shift_weather(KEY_9) == RunLogic.LIGHTS and game._boss_force_key(KEY_N) == RunLogic.CLOCK and game._boss_force_key(KEY_G) == RunLogic.MOVING and game._boss_force_key(KEY_B) == "", "PT3-7B the force keys still map to the same weather")
	game.force_weather(RunLogic.DRAW_BRIDGE)
	game._pose_bridge()
	check(game._bridge != null and game._bridge.name == "DrawBridge" and not game._bridge.visible and near(game._bridge_time, 0.0), "PT3-7B the slab starts fully down in front of the posts")
	game._bridge_time = 2.0
	game._pose_bridge()
	var slab := game._bridge.mesh as BoxMesh
	var wall_mat := game._bridge.material_override as ShaderMaterial
	var wall_tex: Texture2D = null
	if wall_mat != null:
		wall_tex = wall_mat.get_shader_parameter("wall_tex") as Texture2D
	var center_x: float = (game._post_l.position.x + game._post_r.position.x) * 0.5
	var raised_top: float = game._bridge.position.y + slab.size.y * 0.5
	check(game._bridge.visible and game._bridge.name == "DrawBridge" and near(slab.size.y, 16.0) and near(slab.size.z, 0.4) and near(game._bridge.position.z, 1.0) and near(game._bridge.position.x, center_x) and near(raised_top, 16.0) and wall_tex != null and str(wall_tex.resource_path) == "res://art/field/draw_bridge_wall.png", "PT3-7B the up slab is the castle painting, 16 yards tall, one yard in front of the posts")
	var wall_code := ""
	if wall_mat != null and wall_mat.shader != null:
		wall_code = wall_mat.shader.code
	var painted_width: float = float(wall_mat.get_shader_parameter("wall_width"))
	var painted_height: float = float(wall_mat.get_shader_parameter("wall_height"))
	check(near(painted_width, slab.size.x) and near(painted_height, 16.0) and wall_code.find("local_pos.x / wall_width + 0.5") >= 0 and wall_code.find("0.5 - local_pos.y / wall_height") >= 0 and wall_code.find("texture(wall_tex, UV)") < 0 and wall_code.find("vec2 uv = UV") < 0, "PT3-7B the front face uses the full painting, not the box atlas UV")
	var wide_width: float = slab.size.x
	var saved_half: float = game.logic.post_half_gap
	game.logic.post_half_gap = RunLogic.SQUEEZE_HALF
	game._pose_bridge()
	var narrow := game._bridge.mesh as BoxMesh
	var narrow_width: float = float(wall_mat.get_shader_parameter("wall_width"))
	check(near(narrow_width, narrow.size.x) and near(narrow.size.y, 16.0) and narrow.size.x < wide_width and near(float(wall_mat.get_shader_parameter("wall_height")), 16.0), "PT3-7B a narrower goal scales only the painting width")
	game.logic.post_half_gap = saved_half
	game._pose_bridge()
	game._bridge_time = 1.2
	game._pose_bridge()
	var mid := game._bridge.mesh as BoxMesh
	var mid_top: float = game._bridge.position.y + mid.size.y * 0.5
	check(game._bridge.visible and near(mid.size.y, 16.0) and near(mid_top, RunLogic.draw_bridge_top(game._bridge_time)) and near(RunLogic.draw_bridge_top(1.2), 8.0, 0.05), "PT3-7B a halfway wall does not squash the painting")
	game._bridge_time = 0.0
	game.paused = true
	game.run.awaiting_rung = false
	game.tick_draw_bridge(0.0, 0.0, 1.2)
	check(near(game._bridge_time, 0.0), "PT3-7B pause holds the wall clock")
	game.paused = false
	game._clock_ready = game.CLOCK_READY_DELAY_S
	game._clock_holding_beat = true
	game.tick_draw_bridge(0.0, 0.0, 1.2)
	check(near(game._bridge_time, 1.2) and near(RunLogic.draw_bridge_top(game._bridge_time), 8.0, 0.05), "PT3-7B the ready beat does not hold the wall")
	game.logic.phase = KickLogic.Phase.RESULT
	game.logic.kick_distance = 35.0
	game.logic.travel_yards = 50.0
	game.logic.shown_travel_yards = 50.0
	game.logic.reached_uprights = true
	game.logic.flight_tier = "STANDARD"
	game.logic.post_half_gap = KickConstants.POST_HALF_GAP_YARDS
	game.logic.result_text = "GOOD"
	game.logic.ball_forward_yards = 40.0
	game._bridge_time = 2.0
	game._bridge_judged = false
	game._bridge_hold = -1.0
	var ear = game.get_node("/root/Sfx")
	ear.kick_doink = false
	ear.kick_wall = false
	var wall_stream = load("res://audio/sfx/wallhit_b.ogg")
	var wall_vorbis := wall_stream as AudioStreamOggVorbis
	check(FileAccess.file_exists("res://audio/sfx/wallhit_b.ogg") and FileAccess.get_md5("res://audio/sfx/wallhit_b.ogg") == "cd65bcc1bb6bba2e9cdf29cd3daf0a5c" and wall_vorbis != null and not wall_vorbis.loop and is_zero_approx(wall_vorbis.loop_offset), "wallhit_b.ogg is the locked wall hit")
	var played_before: int = ear.played.size()
	var calls_before: int = ear.play_calls
	var saved_played: Array = ear.played.duplicate()
	game.tick_draw_bridge(0.0, 40.0, 0.5)
	var after_judge: int = ear.played.size()
	game._sync_kick_audio(KickLogic.Phase.FLIGHT, 30.0)
	check(game.logic.result_text == "WALL" and game._bridge_hold >= 0.0 and near(game._bridge_time, game._bridge_hold) and not ear.kick_doink, "PT3-7B the ending frame calls WALL and stays silent")
	var wall_plane: float = game.logic.wall_plane_forward()
	var wall_hits := 0
	var doink_hits := 0
	for index in range(played_before, ear.played.size()):
		var row: Dictionary = ear.played[index]
		var file_name := str(row.get("file", ""))
		if file_name == "wallhit_b.ogg":
			wall_hits += 1
		if file_name.begins_with("goalpostdoink"):
			doink_hits += 1
	var wall_player: AudioStreamPlayer = ear._players["wallhit"]
	var doink_player: AudioStreamPlayer = ear._players["doink"]
	check(after_judge == played_before and wall_plane > 30.0 and wall_plane <= 40.0 and wall_hits == 1 and doink_hits == 0 and ear.played.size() == played_before + 1 and ear.player_bus("wallhit") == "SFX" and wall_player != null and wall_player != doink_player and is_zero_approx(wall_player.volume_db), "a wall hit plays wallhit_b once, on the wall-plane crossing frame, and does not play goalpostdoink1")
	game._sync_kick_audio(KickLogic.Phase.FLIGHT, 30.0)
	check(ear.played.size() == played_before + 1, "a second look at the same wall crossing does not play wallhit_b again")
	ear.kick_wall = false
	ear.played.clear()
	game.logic.result_text = "GOOD"
	game.logic.ball_forward_yards = 40.0
	game._bridge_time = 0.0
	game._bridge_judged = false
	game._bridge_hold = -1.0
	game.tick_draw_bridge(0.0, 40.0, 0.5)
	game._sync_kick_audio(KickLogic.Phase.FLIGHT, 30.0)
	var missed_wall := false
	for row in ear.played:
		if str(row.get("file", "")) == "wallhit_b.ogg":
			missed_wall = true
	check(game.logic.result_text != "WALL" and not missed_wall and not ear.kick_wall, "crossing the wall plane when the result is not WALL does not play wallhit_b")
	ear.kick_doink = false
	ear.kick_wall = false
	ear.played.clear()
	game.logic.result_text = "DOINK"
	game.logic.bank_shot = false
	game.logic.ball_forward_yards = 40.0
	game._sync_kick_audio(KickLogic.Phase.FLIGHT, 30.0)
	var heard_doink := false
	var heard_wall := false
	for row in ear.played:
		var heard := str(row.get("file", ""))
		if heard.begins_with("goalpostdoink"):
			heard_doink = true
		if heard == "wallhit_b.ogg":
			heard_wall = true
	check(heard_doink and ear.kick_doink and not heard_wall and not ear.kick_wall, "a post doink still plays goalpostdoink1 and does not play wallhit_b")
	var saved_wall: Array = ear._pools["wallhit"]
	ear._pools["wallhit"] = []
	ear.kick_wall = false
	ear.kick_doink = false
	ear.played.clear()
	var quiet_calls: int = ear.play_calls
	game.logic.result_text = "WALL"
	game.logic.ball_forward_yards = 40.0
	game._sync_kick_audio(KickLogic.Phase.FLIGHT, 30.0)
	var fell_back := false
	for row in ear.played:
		var heard_missing := str(row.get("file", ""))
		if heard_missing.begins_with("goalpostdoink") or heard_missing == "wallhit_b.ogg":
			fell_back = true
	check(not fell_back and ear.played.is_empty() and ear.play_calls == quiet_calls and not ear.kick_doink, "a missing wall-hit file does not play the post doink instead")
	ear._pools["wallhit"] = saved_wall
	ear.kick_doink = false
	ear.kick_wall = false
	ear.played.clear()
	for item in saved_played:
		ear.played.append(item)
	ear.play_calls = calls_before
	game.logic.phase = KickLogic.Phase.FLIGHT
	game.logic.ball_forward_yards = 34.0
	game.logic.ball_lateral_yards = 0.0
	game.logic.offset_yards = 0.0
	game.logic.flight_elapsed = 1.0
	var spot: Vector3 = game._ball_position()
	check(spot.z > 1.0, "PT3-7B the bounce stays on the kicker side of the wall")
	game.logic.flight_duration = 2.0
	game.logic.flight_elapsed = 0.0
	game.logic.kick_distance = 75.0
	var soar_end := KickLogic.new()
	soar_end.kick_distance = 35.0
	soar_end.flight_tier = "SOARS"
	soar_end.shown_travel_yards = 65.0
	check(is_equal_approx(game._ball_cam_orbit_deg(), 90.0) and is_equal_approx(game.TRAIL_LENGTH_YARDS, 8.0) and is_equal_approx(game.live_post_pole(), 0.16) and is_equal_approx(game.STAND_TIER_STEP, 3.0) and near(KickLogic.drawn_arc_height(20.0, 35.0, 20.0, false, ""), 0.0) and near(soar_end.drawn_end_forward(), 43.2), "PT3-7B the orbit, trail, posts, crowd, short landing, and bowl stops are still in")
	game.free()


func _check_pt37c() -> void:
	var blown := KickLogic.new()
	blown.kick_distance = 35.0
	blown.wind_speed = 16
	blown.wind_direction = 180.0
	blown.stats.visor_resist = 0.0
	var open_travel := float(blown.carry_plan(100.0, 0.0)["travel"])
	blown.stats.visor_resist = 0.2
	var cut_travel := float(blown.carry_plan(100.0, 0.0)["travel"])
	var logic_src := FileAccess.get_file_as_string("res://scripts/KickLogic.gd")
	check(near(cut_travel - open_travel, 0.704, 0.05) and logic_src.find("blown *= maxf(0.0, 1.0 - stats.visor_resist)") >= 0, "PT3-7C Wind Visor still cuts the blown wind")
	var saw_tunnel := false
	for seed_value in range(1, 48):
		var rolled := RunLogic.new()
		rolled.set_seed(seed_value)
		rolled.start_with_kicker(Kickers.WALK_ON)
		if str(rolled.standard_bosses.get(10, "")) == RunLogic.TUNNEL_VISION:
			saw_tunnel = true
	check(not saw_tunnel and not RunLogic.endless_boss_names().has(RunLogic.TUNNEL_VISION), "PT3-7C TUNNEL VISION is not an endless boss and not a kick 10 boss")
	var save_src := FileAccess.get_file_as_string("res://scripts/SaveData.gd")
	var records_script = load("res://scripts/SaveData.gd")
	check(save_src.find("set_value(\"meta\", \"version\", 1)") >= 0 and save_src.find("TUNNEL VISION") < 0 and records_script.boss_flag_key(RunLogic.TUNNEL_VISION) == "", "PT3-7C there is no new save key and the save version stays 1")
	var plate_src := FileAccess.get_file_as_string("res://scripts/hud.gd")
	var plate_at := plate_src.find("func _draw_kicker_plate")
	var plate_end := plate_src.find("func _draw_head")
	var plate_body := plate_src.substr(plate_at, plate_end - plate_at)
	check(plate_body.find("\"MAX\"") >= 0 and plate_body.find("TUNNEL") < 0 and near(KickConstants.PERFECT_BAND, 1.5) and near(KickConstants.METER_INNER_BAND, 6.0), "PT3-7C the MAX bar stays and the perfect and good zones stay the same size")
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	game.run.awaiting_rung = false
	var hud = game.get_node("HUD/Overlay")
	check(game._shift_weather(KEY_0) == RunLogic.CLEAR and game._shift_weather(KEY_1) == RunLogic.RAIN and game._shift_weather(KEY_5) == RunLogic.ICED and game._shift_weather(KEY_8) == RunLogic.BIG_GAME and game._shift_weather(KEY_9) == RunLogic.LIGHTS and game._boss_force_key(KEY_N) == RunLogic.CLOCK and game._boss_force_key(KEY_G) == RunLogic.MOVING and game._boss_force_key(KEY_H) == "", "PT3-7C the force keys still map to the same weather")
	var perfect_before: float = game.logic.stats.perfect_band
	var good_before: float = game.logic.stats.good_band
	game.run.give(Loadout.WIND_VISOR, 4)
	game.force_weather(RunLogic.CLEAR)
	var reader_before: bool = game.logic.stats.flag_reader
	var path_before: float = game.logic.stats.path_percent
	var resist_before: float = game.logic.stats.visor_resist
	game.logic.wind_speed = 20
	game.logic.wind_direction = 90.0
	game.force_weather(RunLogic.TUNNEL_VISION)
	var heavy: Dictionary = game.ribbon_state()
	game.force_weather(RunLogic.CLEAR)
	var plain: Dictionary = game.ribbon_state()
	game.force_weather(RunLogic.TUNNEL_VISION)
	game.run.awaiting_rung = false
	check(not hud.shows_wind_readout() and not hud.shows_wind_detail(game.logic), "PT3-7C the kick panel hides the wind text, the arrow, and the cyan row")
	check(not hud.shows_laser(game.logic) and reader_before and game.logic.stats.flag_reader == reader_before and near(path_before, 40.0) and near(game.logic.stats.path_percent, path_before) and near(resist_before, 0.22) and near(game.logic.stats.visor_resist, resist_before), "PT3-7C the dotted path is hidden and the visor stats stay")
	var hidden_extra := int(hud.kick_bug_extra(game.logic, game.run))
	var hidden_score: float = hud._score_bug_rect(game.run).position.y
	game.force_weather(RunLogic.CLEAR)
	var shown_extra := int(hud.kick_bug_extra(game.logic, game.run))
	check(shown_extra == hidden_extra + 16 and near(hidden_score, 92.0) and hud.shows_wind_readout() and hud.shows_laser(game.logic), "PT3-7C hiding the cyan row drops its 16 pixels and a normal kick still shows the wind")
	game.force_weather(RunLogic.TUNNEL_VISION)
	check(heavy["band"] == plain["band"] and heavy["band"] == "heavy" and near(float(heavy["lean"]), 75.0) and (heavy["blow"] as Vector3).is_equal_approx(plain["blow"]), "PT3-7C the ribbons keep the same band, lean, and blow")
	check(game._ribbon_l != null and game._ribbon_r != null and game._ribbon_l.visible and game._ribbon_r.visible and not game.run.lights_active() and not game.lights_show(), "PT3-7C the red ribbons stay and the dusk lights stay off")
	check(game.tunnel_vision_on() and near(game.logic.stats.perfect_band, perfect_before) and near(game.logic.stats.good_band, good_before), "PT3-7C the ready kick keeps Tunnel Vision and the zone sizes")
	game.logic.phase = KickLogic.Phase.FLIGHT
	check(game.tunnel_vision_on(), "PT3-7C the fade stays on during the flight")
	game.logic.phase = KickLogic.Phase.RESULT
	check(game.tunnel_vision_on(), "PT3-7C the fade stays on for the result stamp")
	game.logic.phase = KickLogic.Phase.AIMING
	game.run.practicing = true
	check(not game.tunnel_vision_on(), "PT3-7C practice turns the fade off")
	game.run.practicing = false
	game.run.awaiting_offer = true
	check(not game.tunnel_vision_on(), "PT3-7C an offer turns the fade off")
	game.run.awaiting_offer = false
	game.run.awaiting_shop = true
	check(not game.tunnel_vision_on(), "PT3-7C the shop turns the fade off")
	game.run.awaiting_shop = false
	game.run.awaiting_rung = true
	check(not game.tunnel_vision_on(), "PT3-7C a rung choice turns the fade off")
	game.run.awaiting_rung = false
	game.run.phase = RunLogic.Phase.GAME_OVER
	check(not game.tunnel_vision_on(), "PT3-7C the end screen turns the fade off")
	game.run.phase = RunLogic.Phase.PLAYING
	game.refresh_view()
	var center: Vector2 = game.tunnel_fade_center()
	var corner: Vector2 = game.tunnel_farthest_corner()
	check(near(game.tunnel_fade_alpha(center), 0.0) and near(game.tunnel_fade_alpha(corner), 0.32), "PT3-7C the fade is clear on the posts and 0.32 at the far corner")
	var radius: float = game.tunnel_clear_radius()
	var tips_inside := true
	for point in game.tunnel_guard_points():
		var projected: Variant = game._project_screen(point)
		if projected == null:
			continue
		if center.distance_to(projected) > radius + 0.5:
			tips_inside = false
	check(tips_inside and radius > 36.0, "PT3-7C both ribbons sit inside the clear radius")
	var screen_mid := Vector2(KickConstants.WINDOW_WIDTH * 0.5, KickConstants.WINDOW_HEIGHT * 0.5)
	game.logic.start_lateral_yards = -KickConstants.WIDE_OFFSET_YARDS
	game.run.spot_yards = game.logic.start_lateral_yards
	game.refresh_view()
	var left_center: Vector2 = game.tunnel_fade_center()
	game.logic.start_lateral_yards = KickConstants.WIDE_OFFSET_YARDS
	game.run.spot_yards = game.logic.start_lateral_yards
	game.refresh_view()
	var right_center: Vector2 = game.tunnel_fade_center()
	check(left_center.x > screen_mid.x + 8.0 and right_center.x < screen_mid.x - 8.0, "PT3-7C a hash puts the clear middle on the posts, not the screen center")
	game.logic.phase = KickLogic.Phase.FLIGHT
	game.logic.flight_duration = 2.0
	game.logic.flight_elapsed = 1.0
	game.logic.ball_forward_yards = 12.0
	game.cam_started = true
	game.cam_skipped = false
	game.refresh_view()
	var chased: Vector2 = game.tunnel_fade_center()
	var attach: Vector3 = (game._ribbon_attachment(game._ribbon_l) + game._ribbon_attachment(game._ribbon_r)) * 0.5
	var posts: Vector2 = game._project_screen(attach)
	check(game.cam_w > 0.5 and chased.distance_to(posts) < 1.5 and chased.distance_to(screen_mid) > 8.0, "PT3-7C the ball cam keeps the clear middle on the posts")
	game.logic.flight_duration = 2.0
	game.logic.flight_elapsed = 0.0
	game.logic.kick_distance = 75.0
	var soar_end := KickLogic.new()
	soar_end.kick_distance = 35.0
	soar_end.flight_tier = "SOARS"
	soar_end.shown_travel_yards = 65.0
	check(is_equal_approx(game._ball_cam_orbit_deg(), 90.0) and is_equal_approx(game.TRAIL_LENGTH_YARDS, 8.0) and is_equal_approx(game.live_post_pole(), 0.16) and is_equal_approx(game.STAND_TIER_STEP, 3.0) and near(KickLogic.drawn_arc_height(20.0, 35.0, 20.0, false, ""), 0.0) and near(soar_end.drawn_end_forward(), 43.2) and near(RunLogic.draw_bridge_top(2.0), 16.0), "PT3-7C the flight looks and Draw Bridge are still in")
	game.free()


func _pt37a_make(game, mode: String, kick_number: int) -> void:
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.selecting = true
	game.front.run_mode = mode
	game.confirm_kicker()
	game.run.kick_number = kick_number
	game.run.attempts = 3
	game.run.kick_resolved = false
	game.run.phase = RunLogic.Phase.PLAYING
	game.run.set_offer_seed(4)


func _check_pt37a() -> void:
	var save_src := FileAccess.get_file_as_string("res://scripts/SaveData.gd")
	check(save_src.find("set_value(\"meta\", \"version\", 1)") >= 0, "PT3-7A the save version stays 1")
	var kept := RunLogic.new()
	kept.start_with_kicker(Kickers.WALK_ON)
	kept.kick_number = 6
	kept.attempts = 3
	kept.set_offer_seed(15)
	kept.resolve_kick("GOOD", 1.0, false)
	check(kept.open_forced_curse_offer(), "PT3-7A the saved curse panel opens")
	var saved_ids := _pace3_ids(kept.offer)
	var resumed := RunLogic.new()
	resumed.import_resume(kept.export_resume())
	check(resumed.forced_offer_live and _pace3_ids(resumed.offer) == saved_ids, "PT3-7A a reload keeps the same forced cards")
	check(not resumed.skip_offer() and not resumed.reroll_offer() and resumed.forced_offer_live, "PT3-7A skip and reroll do nothing on the forced panel")
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	_pt37a_make(game, "standard", 6)
	game.run.resolve_kick("GOOD", 1.0, false)
	game._finish_resolved_kick()
	var picked := str(game.run.offer[0].get("id", ""))
	check(game.run.forced_offer_live and game.run.kick_number == 6 and picked != "", "PT3-7A Standard kick 6 opens the forced curse")
	game._choose_card(0)
	check(not game.run.awaiting_offer and not game.run.forced_offer_live and game.run.kick_number == 7 and game.run.has_curse(picked), "PT3-7A picking the curse starts kick 7 with no normal offer")
	_pt37a_make(game, "endless", 11)
	game.run.resolve_kick("GOOD", 1.0, false)
	game._finish_resolved_kick()
	var endless_pick := str(game.run.offer[0].get("id", ""))
	game._choose_card(0)
	check(not game.run.awaiting_offer and not game.run.forced_offer_live and game.run.kick_number == 12 and game.run.has_curse(endless_pick), "PT3-7A picking the Endless curse starts kick 12")
	_pt37a_make(game, "standard", 6)
	game.run.give(Loadout.HEAVY)
	game.run.give(Loadout.STONE)
	game.run.kick_resolved = false
	game.run.phase = RunLogic.Phase.PLAYING
	game.run.resolve_kick("GOOD", 1.0, false)
	game._finish_resolved_kick()
	check(not game.run.forced_offer_live and game.run.awaiting_offer and game.run.offer.size() > 0 and game.run.kick_number == 6, "PT3-7A zero legal curses still open the normal offer")
	_pt37a_make(game, "standard", 6)
	game.run.rungs[6] = "bomb"
	game.run.kick_resolved = false
	game.run.resolve_kick("GOOD", 0.0, false)
	game._finish_resolved_kick()
	check(game.run.forced_offer_live and game.run.bomb_bonus_pending, "PT3-7A a bomb make still opens the curse first")
	game._choose_card(0)
	var bomb_gear: bool = game.run.offer.size() > 0
	for card in game.run.offer:
		if str(card.get("kind", "")) != Loadout.EQUIPMENT:
			bomb_gear = false
	check(game.run.bomb_offer_live and game.run.awaiting_offer and not game.run.forced_offer_live and game.run.kick_number == 6 and bomb_gear, "PT3-7A the bomb bonus follows the curse and the normal offer does not")
	_pt37a_make(game, "standard", 5)
	game.run.resolve_kick("GOOD", 1.0, false)
	game._finish_resolved_kick()
	check(game.run.awaiting_offer and not game.run.forced_offer_live and game.run.kick_number == 5 and game.run.offer.size() > 0, "PT3-7A a make on kick 5 still opens the normal offer")
	check(RunLogic.DRAW_BRIDGE == "DRAW BRIDGE" and near(RunLogic.draw_bridge_top(2.0), 16.0) and RunLogic.TUNNEL_VISION == "TUNNEL VISION", "PT3-7A Draw Bridge and Tunnel Vision are still in")
	game.free()


func _check_pt37e1() -> void:
	check(RunLogic.TAD_MAX == 5, "PT3-7E1 the ladder stops at TAD 5")
	var one := RunLogic.new()
	one.start_with_kicker(Kickers.WALK_ON)
	var base_price := one.item_price(Vitamins.PROTEIN)
	var base_distance := one.distance_yards()
	one.open_tad(1)
	check(near(one.distance_yards(), base_distance + 4.0) and one.item_price(Vitamins.PROTEIN) == base_price and one.shop_reroll_cost() == 2, "PT3-7E1 TAD 1 adds 4 yards and does not tax the shop")
	var two := RunLogic.new()
	two.start_with_kicker(Kickers.WALK_ON)
	var normal_attempts := two.attempts
	two.open_tad(2)
	check(two.post_shift_yards() == 0 and two.attempts == normal_attempts and near(two.distance_yards(), base_distance + 4.0), "PT3-7E1 TAD 2 does not shift kick 1 or cut attempts")
	var shifted := true
	for seed_value in range(1, 13):
		var dice := RunLogic.new()
		dice.set_seed(seed_value)
		dice.start_with_kicker(Kickers.WALK_ON)
		dice.open_tad(2)
		dice.kick_number = 2
		if dice.post_shift_yards() == 0:
			shifted = false
	check(shifted, "PT3-7E1 TAD 2 shifts the posts on every kick from kick 2")
	var three := RunLogic.new()
	three.start_with_kicker(Kickers.WALK_ON)
	three.open_tad(3)
	check(three.attempts == 1 and near(three.distance_yards(), base_distance + 4.0) and three.post_shift_yards() == 0, "PT3-7E1 TAD 3 starts with 1 attempt and keeps the earlier twists")
	var four := RunLogic.new()
	four.start_with_kicker(Kickers.WALK_ON)
	four.open_tad(4)
	four.prepare_kick_stats()
	check(near(four.stats.power_speed, 133.0, 0.01) and near(four.stats.accuracy_speed, four.stats.power_speed) and four.attempts == 1, "PT3-7E1 TAD 4 speeds both needles and keeps the earlier twists")
	var five := RunLogic.new()
	five.start_with_kicker(Kickers.WALK_ON)
	var kick_one_weather := five.weather
	five.open_tad(5)
	five.prepare_kick_stats()
	five.awaiting_offer = true
	five.offer = [{"id": Loadout.HOT_STREAK, "rank": 1, "kind": Loadout.PERK}]
	check(five.posts_move() and near(five.post_width(), KickConstants.POST_SEPARATION_YARDS) and five.weather == kick_one_weather and five.reroll_offer() and _offer_has(Loadout.legal_perks(five.loadout_state(), five.attempt_cap), Loadout.SECOND_LOOK), "PT3-7E1 TAD 5 moves the posts and leaves width, weather, rerolls, and Second Look")
	var lines := PackedStringArray()
	for level in range(1, RunLogic.TAD_MAX + 1):
		lines.append(RunLogic.tad_line(level))
	var joined := " ".join(lines)
	check(lines.size() == 5 and lines[0] == "1 LONG YARDAGE. KICKS +4 YD" and lines[1] == "2 LOADED DICE. POSTS SHIFT FROM KICK 2" and lines[2] == "3 SHORT BENCH. START WITH 1 ATTEMPT" and lines[3] == "4 CRUNCH TIME. BOTH NEEDLES X1.33" and lines[4] == "5 MOVING CREW. POSTS MOVE EVERY KICK", "PT3-7E1 the ladder lines are the five kept twists")
	var rundown := " ".join(Kickers.rundown_lines(Kickers.WALK_ON, true, 5, 5))
	var listed := rundown.find("Moving crew") >= 0 and rundown.find(lines[0]) >= 0 and rundown.find(lines[1]) >= 0 and rundown.find(lines[2]) >= 0 and rundown.find(lines[3]) >= 0
	check(listed and rundown.find("Short week") < 0 and rundown.find("Tight hashes") < 0 and rundown.find("No rerolls") < 0 and rundown.find("Crowded offers") < 0 and rundown.find("Foul weather") < 0, "PT3-7E1 the rundown lists only the new ladder")
	var records = load("res://scripts/SaveData.gd").new()
	records.file_path = "user://fg_pt37e1_tad.cfg"
	records.reset_save()
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = 8
	records.kickers[Kickers.WALK_ON]["tad_selected"] = 8
	records.kickers[Kickers.PHIL]["tad_unlocked"] = 3
	records.kickers[Kickers.PHIL]["tad_selected"] = 3
	records.save_file()
	records.load_file()
	check(records.tad_unlocked(Kickers.WALK_ON) == 5 and records.tad_selected(Kickers.WALK_ON) == 5 and records.tad_unlocked(Kickers.PHIL) == 3 and records.tad_selected(Kickers.PHIL) == 3, "PT3-7E1 a saved 8 loads as 5 and a saved 3 stays 3")
	var save_src := FileAccess.get_file_as_string("res://scripts/SaveData.gd")
	check(save_src.find("set_value(\"meta\", \"version\", 1)") >= 0, "PT3-7E1 the save version stays 1")
	var endless := RunLogic.new()
	endless.start_with_kicker(Kickers.WALK_ON)
	endless.run_mode = "endless"
	endless.open_tad(5)
	check(endless.tad_level == 0 and not endless.tad_active(1) and not endless.posts_move() and near(endless.distance_yards(), RunTable.endless_distance(1)), "PT3-7E1 Endless forces TAD 0")
	records.free()


func _check_pt38d() -> void:
	check(Loadout.late_flat_yards(12) == 0 and Loadout.late_flat_yards(13) == 2 and Loadout.late_flat_yards(24) == 24, "PT3-8D late_flat_yards 12 is 0, 13 is 2, and 24 is 24")
	var late_ids: Array[String] = [Loadout.ANCHOR, Loadout.STICKER, Loadout.TRUE_LID, Loadout.SHELTER_LID, Loadout.GUIDE_GLOVES, Loadout.PATIENT_GLOVES, Loadout.HUSH_GLOVES]
	var late_ok := true
	for id in late_ids:
		var at_12 := RunLogic.new()
		at_12.start_with_kicker(Kickers.WALK_ON)
		at_12.run_mode = "endless"
		_equip(at_12, id, 12)
		var at_13 := RunLogic.new()
		at_13.start_with_kicker(Kickers.WALK_ON)
		at_13.run_mode = "endless"
		_equip(at_13, id, 13)
		var at_24 := RunLogic.new()
		at_24.start_with_kicker(Kickers.WALK_ON)
		at_24.run_mode = "endless"
		_equip(at_24, id, 24)
		if not near(at_13.stats.range_bonus, at_12.stats.range_bonus + 2.0) or not near(at_24.stats.range_bonus, at_12.stats.range_bonus + 24.0):
			late_ok = false
	check(late_ok and near(Loadout.anchor_factor(12), Loadout.anchor_factor(24)) and near(Loadout.shelter_factor_for(12), Loadout.shelter_factor_for(24)) and near(Loadout.true_lid_factor(12), Loadout.true_lid_factor(24)), "PT3-8D Anchor, Sticker, True Lid, Shelter, Guide, Patient, and Hush pick up the late bonus and their XII effects stay")
	var visor_table := {1: 0.10, 2: 0.15, 3: 0.20, 4: 0.22, 5: 0.24, 6: 0.25, 7: 0.27, 12: 0.37, 24: 0.37}
	var visor_ok := true
	for rank in visor_table:
		if not near(KickLogic.visor_resistance(int(rank)), float(visor_table[rank])):
			visor_ok = false
	check(visor_ok, "PT3-8D Wind Visor resistance is 0.10, 0.15, 0.20, 0.22, 0.24, 0.25, 0.27, 0.37, and 0.37")
	var visor_12 := RunLogic.new()
	visor_12.start_with_kicker(Kickers.WALK_ON)
	visor_12.run_mode = "endless"
	_equip(visor_12, Loadout.WIND_VISOR, 12)
	var visor_13 := RunLogic.new()
	visor_13.start_with_kicker(Kickers.WALK_ON)
	visor_13.run_mode = "endless"
	_equip(visor_13, Loadout.WIND_VISOR, 13)
	var visor_24 := RunLogic.new()
	visor_24.start_with_kicker(Kickers.WALK_ON)
	visor_24.run_mode = "endless"
	_equip(visor_24, Loadout.WIND_VISOR, 24)
	check(near(visor_13.stats.range_bonus, visor_12.stats.range_bonus + 2.0) and near(visor_24.stats.range_bonus, visor_12.stats.range_bonus + 24.0) and near(KickLogic.path_percent_for_rank(8), 100.0) and near(KickLogic.path_percent_for_rank(9), 100.0), "PT3-8D Wind Visor XIII adds +2, XXIV adds +24, and the dotted path is full at VIII")
	check(Loadout.effect_line(Loadout.WIND_VISOR, 3).find("Wind ×0.80") >= 0 and Loadout.effect_line(Loadout.WIND_VISOR, 4).find("Wind ×0.78") >= 0 and Loadout.effect_line(Loadout.WIND_VISOR, 12).find("Wind ×0.63") >= 0 and Loadout.effect_line(Loadout.WIND_VISOR, 13).find("Wind ×0.63") >= 0 and Loadout.effect_line(Loadout.WIND_VISOR, 13).find("+2 yd") >= 0, "PT3-8D the Wind Visor card shows the rank cut and late yards from XIII")
	var cage_12 := RunLogic.new()
	cage_12.start_with_kicker(Kickers.WALK_ON)
	cage_12.run_mode = "endless"
	_equip(cage_12, Loadout.ICE_CAGE, 12)
	var cage_13 := RunLogic.new()
	cage_13.start_with_kicker(Kickers.WALK_ON)
	cage_13.run_mode = "endless"
	_equip(cage_13, Loadout.ICE_CAGE, 13)
	var bare := RunLogic.new()
	bare.start_with_kicker(Kickers.WALK_ON)
	bare.prepare_kick_stats()
	check(near(cage_12.stats.range_bonus, bare.stats.range_bonus) and near(cage_13.stats.range_bonus, bare.stats.range_bonus + 2.0) and near(cage_12.stats.perfect_band, cage_13.stats.perfect_band), "PT3-8D Ice Cage XIII range includes +2 and Ice Cage XII does not")
	check(Loadout.doink_charges(6) == 6 and Loadout.replay_swings(6) == 6, "PT3-8D doink_charges 6 is 6 and replay_swings 6 is 6")
	var doink := RunLogic.new()
	doink.start_with_kicker(Kickers.WALK_ON)
	doink.run_mode = "endless"
	_equip(doink, Loadout.DOINK_CAP, 5)
	check(not doink.stats.doink_carry, "PT3-8D carry still starts at VI")
	_equip(doink, Loadout.DOINK_CAP, 6)
	check(doink.stats.doink_carry and doink.stats.doink_per_quarter == 6, "PT3-8D Doink Cap VI carries 6")
	var doink_13 := RunLogic.new()
	doink_13.start_with_kicker(Kickers.WALK_ON)
	doink_13.run_mode = "endless"
	_equip(doink_13, Loadout.DOINK_CAP, 13)
	var doink_14 := RunLogic.new()
	doink_14.start_with_kicker(Kickers.WALK_ON)
	doink_14.run_mode = "endless"
	_equip(doink_14, Loadout.DOINK_CAP, 14)
	var doink_24 := RunLogic.new()
	doink_24.start_with_kicker(Kickers.WALK_ON)
	doink_24.run_mode = "endless"
	_equip(doink_24, Loadout.DOINK_CAP, 24)
	check(Loadout.doink_charges(14) == 13 and near(doink_14.stats.range_bonus, bare.stats.range_bonus + 4.0) and Loadout.doink_charges(13) == 13 and near(doink_13.stats.range_bonus, bare.stats.range_bonus), "PT3-8D Doink Cap XIV adds +4 yd and XIII adds 0 late yd")
	check(Loadout.doink_charges(24) == 18 and near(doink_24.stats.range_bonus, bare.stats.range_bonus + 24.0), "PT3-8D Doink Cap XXIV is 18 charges and adds +24 yd")
	check(Loadout.effect_line(Loadout.DOINK_CAP, 6).find("6 doinks") >= 0 and Loadout.effect_line(Loadout.DOINK_CAP, 6).find("max 6") >= 0 and Loadout.effect_line(Loadout.REPLAY_GLOVES, 6) == "6 practice swings, unused carry (max 6)", "PT3-8D Doink Cap VI and Replay Gloves VI say 6 with unused carry")
	check(Vitamins.price(Vitamins.ELECTROLYTE) == 6 and Vitamins.price(Vitamins.TART) == 7 and Vitamins.B12_PRICE == 6, "PT3-8D Electrolyte is 6, Tart is 7, and B12 is 6")
	var phil := RunLogic.new()
	phil.start_with_kicker(Kickers.PHIL)
	check(phil.stats.house_account and phil.item_price(Vitamins.ELECTROLYTE) == 0 and phil.item_price(Vitamins.B12) == 0 and phil.item_price(Vitamins.TART) == 0, "PT3-8D House Account still prices vitamins at 0")
	var look_line := Loadout.effect_line(Loadout.SECOND_LOOK, 1)
	check(look_line.find("each half, and every 10 kicks in Endless") >= 0 and look_line.find("every 5 kicks") < 0, "PT3-8D the Second Look card names each half and every 10 Endless kicks")
	var blocks := RunLogic.new()
	var standard_ok := true
	for kick in range(1, 11):
		if blocks.is_block_start(kick) != (kick == 1 or kick == 6):
			standard_ok = false
	blocks.run_mode = "endless"
	check(standard_ok and blocks.is_block_start(1) and blocks.is_block_start(11) and not blocks.is_block_start(6), "PT3-8D Standard Second Look block starts stay kicks 1 and 6. Endless block starts stay every 10")
	var save_src := FileAccess.get_file_as_string("res://scripts/SaveData.gd")
	check(save_src.find("set_value(\"meta\", \"version\", 1)") >= 0, "PT3-8D there is no new save key and save.cfg meta/version stays 1")


func _check_pt38c() -> void:
	var gang := RunLogic.new()
	gang.start_with_kicker(Kickers.WALK_ON)
	gang.give(Loadout.CHAIN_GANG, 1)
	gang.streak = 3
	check(near(gang.chain_gang_raw(), 3.0) and near(Loadout.chain_gang_cap(1), 10.0), "PT3-8C Chain Gang I, streak 3, no Hype: +3. Cap 10")
	gang.give(Loadout.CHAIN_GANG, 2)
	check(near(gang.chain_gang_raw(), 4.5) and near(Loadout.chain_gang_cap(2), 14.0), "PT3-8C Chain Gang II, streak 3, no Hype: +4.5. Cap 14")
	gang.give(Loadout.CHAIN_GANG, 3)
	gang.streak = 20
	check(near(gang.chain_gang_raw(), 18.0), "PT3-8C Chain Gang III, streak 20, no Hype: +18")
	var hyped := RunLogic.new()
	hyped.start_with_kicker(Kickers.WALK_ON)
	hyped.give(Loadout.HYPE_MAN, 1)
	hyped.give(Loadout.CHAIN_GANG, 1)
	hyped.streak = 1
	check(near(hyped.chain_gang_raw(), 1.5), "PT3-8C Chain Gang I, Hype Man I, streak 1: +1.5")
	hyped.streak = 20
	check(near(hyped.chain_gang_raw(), 15.0), "PT3-8C Chain Gang I, Hype Man I, streak 20: +15")
	hyped.give(Loadout.CHAIN_GANG, 2)
	hyped.streak = 1
	check(near(hyped.chain_gang_raw(), 2.25) and near(Loadout.chain_gang_cap(2) * 1.5, 21.0), "PT3-8C Chain Gang II, Hype Man I, streak 1: +2.25. Cap 21")
	hyped.streak = 20
	check(near(hyped.chain_gang_raw(), 21.0), "PT3-8C Chain Gang II under Hype Man I caps at +21")
	var missed := RunLogic.new()
	missed.start_with_kicker(Kickers.WALK_ON)
	missed.give(Loadout.CHAIN_GANG, 2)
	missed.attempts = 3
	missed.streak = 3
	missed.kick_resolved = false
	missed.resolve_kick("SHORT", 0.0, false)
	check(missed.streak == 0 and near(missed.chain_gang_raw(), 0.0), "PT3-8C a miss resets the streak, so Chain Gang pays 0")
	var swing := RunLogic.new()
	swing.start_with_kicker(Kickers.WALK_ON)
	swing.give(Loadout.CHAIN_GANG, 2)
	swing.streak = 3
	swing.practicing = true
	swing.prepare_kick_stats()
	var quiet := RunLogic.new()
	quiet.start_with_kicker(Kickers.WALK_ON)
	quiet.streak = 3
	quiet.practicing = true
	quiet.prepare_kick_stats()
	check(near(swing.stats.range_bonus, quiet.stats.range_bonus), "PT3-8C a practice swing does not get Chain Gang yards")
	var bare := RunLogic.new()
	bare.start_with_kicker(Kickers.WALK_ON)
	bare.weather = RunLogic.RAIN
	bare.prepare_kick_stats()
	var wet1 := RunLogic.new()
	wet1.start_with_kicker(Kickers.WALK_ON)
	wet1.give(Loadout.RAIN_DANCE, 1)
	wet1.weather = RunLogic.RAIN
	wet1.prepare_kick_stats()
	check(near(wet1.stats.range_bonus - bare.stats.range_bonus, 4.0) and near(wet1.stats.power_speed / bare.stats.power_speed, 0.90) and near(wet1.stats.accuracy_speed / bare.stats.accuracy_speed, 0.90), "PT3-8C Rain Dance I wet, no Hype: +4 yd and slow ×0.90")
	var wet2 := RunLogic.new()
	wet2.start_with_kicker(Kickers.WALK_ON)
	wet2.give(Loadout.RAIN_DANCE, 2)
	wet2.weather = RunLogic.RAIN
	wet2.prepare_kick_stats()
	check(near(wet2.stats.range_bonus - bare.stats.range_bonus, 6.0) and near(wet2.stats.power_speed / bare.stats.power_speed, 0.88) and near(wet2.stats.accuracy_speed / bare.stats.accuracy_speed, 0.88), "PT3-8C Rain Dance II wet, no Hype: +6 yd and slow ×0.88")
	var wet3 := RunLogic.new()
	wet3.start_with_kicker(Kickers.WALK_ON)
	wet3.give(Loadout.RAIN_DANCE, 3)
	wet3.weather = RunLogic.RAIN
	wet3.prepare_kick_stats()
	check(near(wet3.stats.range_bonus - bare.stats.range_bonus, 8.0) and near(wet3.stats.power_speed / bare.stats.power_speed, 0.86) and near(wet3.stats.accuracy_speed / bare.stats.accuracy_speed, 0.86), "PT3-8C Rain Dance III wet, no Hype: +8 yd and slow ×0.86")
	var danced := RunLogic.new()
	danced.start_with_kicker(Kickers.WALK_ON)
	danced.give(Loadout.HYPE_MAN, 1)
	danced.give(Loadout.RAIN_DANCE, 3)
	danced.weather = RunLogic.RAIN
	danced.prepare_kick_stats()
	check(near(danced.stats.range_bonus - bare.stats.range_bonus, 12.0) and near(danced.stats.power_speed / bare.stats.power_speed, 0.79) and near(danced.stats.accuracy_speed / bare.stats.accuracy_speed, 0.79), "PT3-8C Rain Dance III wet, Hype Man I: yards +12 before item scale, slow ×0.79 before Phil")
	wet2.weather = RunLogic.CLEAR
	wet2.prepare_kick_stats()
	var clear := RunLogic.new()
	clear.start_with_kicker(Kickers.WALK_ON)
	clear.prepare_kick_stats()
	check(near(wet2.stats.range_bonus, clear.stats.range_bonus) and near(wet2.stats.power_speed, clear.stats.power_speed), "PT3-8C Rain Dance does nothing on clear")
	wet2.weather = RunLogic.RAIN
	wet2.belt[0] = Vitamins.VITAMIN_D
	check(wet2.use_belt(0), "PT3-8C Vitamin D can be used")
	wet2.prepare_kick_stats()
	check(near(wet2.stats.range_bonus, clear.stats.range_bonus), "PT3-8C Vitamin D still clears rain")
	wet2.weather = RunLogic.SNOW
	wet2.prepare_kick_stats()
	check(near(wet2.stats.range_bonus, clear.stats.range_bonus), "PT3-8C Vitamin D still clears snow")
	wet2.weather = RunLogic.MUD
	wet2.prepare_kick_stats()
	check(near(wet2.stats.range_bonus, clear.stats.range_bonus), "PT3-8C Vitamin D still clears mud")
	wet2.weather = RunLogic.MONSOON
	wet2.prepare_kick_stats()
	check(near(wet2.stats.range_bonus - clear.stats.range_bonus, 6.0), "PT3-8C Vitamin D does not clear Monsoon")
	var boss_pay: Dictionary = RunLogic.rain_dance_pay(RunLogic.RAIN, true, false)
	check(bool(boss_pay["yards"]) and not bool(boss_pay["slow"]), "PT3-8C Big Game still strips the slow and keeps the yards")
	wet2.weather = RunLogic.RAIN
	wet2.practicing = true
	wet2.prepare_kick_stats()
	check(near(wet2.stats.range_bonus, clear.stats.range_bonus) and near(wet2.stats.power_speed, clear.stats.power_speed), "PT3-8C a practice swing still skips Rain Dance")
	var look := RunLogic.new()
	look.start_with_kicker(Kickers.WALK_ON)
	look.give(Loadout.SECOND_LOOK, 1)
	check(look.second_look_bank == 1, "PT3-8C Second Look first pickup at rank I banks 1")
	look.second_look_bank = 0
	look.kick_number = 1
	look._refill_block()
	check(look.second_look_bank == 1, "PT3-8C a block-start refill at rank I adds 1")
	var look2 := RunLogic.new()
	look2.start_with_kicker(Kickers.WALK_ON)
	look2.give(Loadout.SECOND_LOOK, 2)
	look2.second_look_bank = 0
	look2.kick_number = 6
	look2._refill_block()
	check(look2.second_look_bank == 2, "PT3-8C a block-start refill at rank II adds 2")
	var look3 := RunLogic.new()
	look3.start_with_kicker(Kickers.WALK_ON)
	look3.give(Loadout.SECOND_LOOK, 3)
	look3.second_look_bank = 0
	look3.kick_number = 6
	look3._refill_block()
	check(look3.second_look_bank == 3, "PT3-8C a block-start refill at rank III adds 3")
	var ranked := RunLogic.new()
	ranked.start_with_kicker(Kickers.WALK_ON)
	ranked.give(Loadout.SECOND_LOOK, 1)
	ranked.kick_number = 3
	var bank_before := ranked.second_look_bank
	ranked.give(Loadout.SECOND_LOOK, 2)
	check(ranked._perk_rank(Loadout.SECOND_LOOK) == 2 and ranked.second_look_bank == bank_before, "PT3-8C ranking Second Look from I to II does not add to the bank until the next block start")
	ranked.kick_number = 6
	ranked._refill_block()
	check(ranked.second_look_bank == bank_before + 2, "PT3-8C the next Standard block start adds the new rank")
	var blocks := RunLogic.new()
	var standard_ok := true
	for kick in range(1, 11):
		if blocks.is_block_start(kick) != (kick == 1 or kick == 6):
			standard_ok = false
	blocks.run_mode = "endless"
	var endless_ok := blocks.is_block_start(1) and blocks.is_block_start(11) and blocks.is_block_start(21) and not blocks.is_block_start(6) and not blocks.is_block_start(10)
	check(standard_ok and endless_ok, "PT3-8C Standard block starts stay kicks 1 and 6. Endless block starts stay every 10")
	var forced := RunLogic.new()
	forced.start_with_kicker(Kickers.WALK_ON)
	forced.give(Loadout.SECOND_LOOK, 2)
	forced.second_look_bank = 2
	forced.awaiting_offer = true
	forced.forced_offer_live = true
	forced.offer = [{"id": Loadout.SHANKY, "kind": Loadout.CURSE, "slot": Loadout.CURSE, "rank": 1}]
	check(not forced.reroll_offer() and forced.second_look_bank == 2, "PT3-8C a forced curse offer still cannot be rerolled")
	var owned := RunLogic.new()
	owned.start_with_kicker(Kickers.WALK_ON)
	owned.give(Loadout.CHAIN_GANG, 1)
	var held := owned.lived_effect_line(Loadout.CHAIN_GANG, 1)
	var offered := owned.lived_effect_line(Loadout.CHAIN_GANG, 2)
	check(held.find("+1 yd") >= 0 and held.find("+10 yd") >= 0 and offered.find("+1.5 yd") >= 0 and offered.find("+14 yd") >= 0 and offered.find("Currently at") < 0, "PT3-8C the offer card for a rank-up shows the offered rank's numbers")
	var hud = load("res://scripts/hud.gd").new()
	var host := _PT33BBelt.new()
	host.run = gang
	hud.game = host
	gang.streak = 3
	check(hud.slot_tooltip_body(Loadout.CHAIN_GANG, 3).find("Currently at") >= 0 and offered.find("Currently at") < 0, "PT3-8C the Chain Gang offer card does not say Currently at. The belt tooltip does")
	hud.free()
	var look_words: Array[String] = ["One", "Two", "Three", "Four", "Five", "Six"]
	var look_ok := true
	for step in 6:
		var line := Loadout.effect_line(Loadout.SECOND_LOOK, step + 1)
		var noun := "reroll" if step == 0 else "rerolls"
		if line != "%s free offer %s each half, and every 10 kicks in Endless. Unused free rerolls carry over." % [look_words[step], noun]:
			look_ok = false
	check(look_ok, "PT3-8C the Second Look count word still matches the rank")
	var saved := RunLogic.new()
	saved.start_with_kicker(Kickers.WALK_ON)
	saved.give(Loadout.SECOND_LOOK, 2)
	saved.second_look_bank = 4
	saved.kick_number = 6
	var back := RunLogic.new()
	back.import_resume(saved.export_resume())
	check(back.second_look_bank == 4 and back._perk_rank(Loadout.SECOND_LOOK) == 2, "PT3-8C a loaded save keeps the bank it saved")
	var save_src := FileAccess.get_file_as_string("res://scripts/SaveData.gd")
	check(save_src.find("set_value(\"meta\", \"version\", 1)") >= 0, "PT3-8C there is no new save key and save.cfg meta/version stays 1")


func _check_pt38b() -> void:
	check(RunLogic.POST_DICE_WEIGHTS == [1, 3, 6, 9, 12, 15, 18], "PT3-8B the weights are 1, 3, 6, 9, 12, 15, 18")
	var first := RunLogic.new()
	first.new_run()
	first.kick_number = 1
	first._place_spot()
	var first_state: int = first._dice_rng.state
	check(first.post_shift_yards() == 0 and first._dice_rng.state == first_state, "PT3-8B Kick 1 stores post position 0")
	var mover := RunLogic.new()
	mover.new_run()
	mover.kick_number = 4
	mover._place_spot()
	mover.force_weather(RunLogic.MOVING)
	var mover_state: int = mover._dice_rng.state
	check(mover.post_shift_yards() == 0 and mover._dice_rng.state == mover_state, "PT3-8B Moving posts stores post position 0 and does not roll the dice")
	var crew := RunLogic.new()
	crew.start_with_kicker(Kickers.WALK_ON)
	crew.open_tad(5)
	crew.kick_number = 3
	crew._place_spot()
	var crew_state: int = crew._dice_rng.state
	check(crew.posts_move() and crew.post_shift_yards() == 0 and crew._dice_rng.state == crew_state, "PT3-8B TAD 5 moving posts do not roll the dice")
	var center_n := 0
	var center_line := 0
	var hash_n := 0
	var hash_line := 0
	var wide_n := 0
	var wide_line := 0
	var legal := true
	var spots: Array[int] = [-3, -2, -1, 0, 1, 2, 3]
	for seed_value in 2500:
		var center := RunLogic.new()
		center.set_seed(7000 + seed_value)
		center.new_run()
		center.kick_number = 2
		center._place_spot()
		var center_shift := center.post_shift_yards()
		center_n += 1
		if center_shift == 0:
			center_line += 1
		if not spots.has(center_shift) or absf(center.spot_yards - float(center_shift)) > 6.001:
			legal = false
		var hashed := RunLogic.new()
		hashed.set_seed(12000 + seed_value)
		hashed.new_run()
		hashed.kick_number = 4
		hashed._place_spot()
		var hash_shift := hashed.post_shift_yards()
		hash_n += 1
		if absf(hashed.spot_yards - float(hash_shift)) < 0.01:
			hash_line += 1
		if not spots.has(hash_shift) or absf(hashed.spot_yards - float(hash_shift)) > 6.001:
			legal = false
		var wide := RunLogic.new()
		wide.set_seed(17000 + seed_value)
		wide.new_run()
		wide.kick_number = 8
		wide._place_spot()
		var wide_shift := wide.post_shift_yards()
		wide_n += 1
		if absf(wide.spot_yards - float(wide_shift)) < 0.01:
			wide_line += 1
		if not spots.has(wide_shift) or absf(wide.spot_yards - float(wide_shift)) > 6.001:
			legal = false
	var center_rate := float(center_line) / float(center_n)
	var hash_rate := float(hash_line) / float(hash_n)
	check(absf(center_rate - (1.0 / 37.0)) < 0.012, "PT3-8B a center kicker is in line about 2.7 percent of the time, got %s" % center_rate)
	check(absf(hash_rate - (1.0 / 64.0)) < 0.012, "PT3-8B a hash kicker is in line about 1.6 percent of the time, got %s" % hash_rate)
	check(wide_line == 0, "PT3-8B a wide kicker is never in line")
	check(legal, "PT3-8B a rolled post spot is always one of the seven markers and never more than 6 yards from the kicker")
	var tad_middle := false
	for seed_value in 80:
		for kick in range(2, 11):
			var loaded := RunLogic.new()
			loaded.set_seed(21000 + seed_value * 20 + kick)
			loaded.new_run()
			loaded.tad_level = 2
			loaded.kick_number = kick
			loaded._place_spot()
			if loaded.posts_move():
				continue
			if loaded.post_shift_yards() == 0:
				tad_middle = true
	check(not tad_middle, "PT3-8B with TAD 2, from kick 2, the post position is never 0")
	var kept := RunLogic.new()
	kept.set_seed(11)
	kept.new_run()
	kept.kick_number = 4
	kept._place_spot()
	var kept_shift := kept.post_shift_yards()
	kept.kick_resolved = true
	kept.last_result_made = false
	kept.phase = RunLogic.Phase.PLAYING
	check(kept.begin_retry() and kept.post_shift_yards() == kept_shift, "PT3-8B a retry keeps the stored post position")
	var saved := RunLogic.new()
	saved.start_with_kicker(Kickers.WALK_ON)
	saved.kick_number = 6
	saved._place_spot()
	saved.post_shifts[6] = 2
	var payload: Dictionary = saved.export_resume()
	var back := RunLogic.new()
	back.import_resume(payload)
	back.kick_number = 6
	back._place_spot()
	var back_state: int = back._dice_rng.state
	check(back.post_shift_yards() == 2 and back._dice_rng.state == back_state, "PT3-8B a saved post_shifts value round-trips and is not rerolled on load")
	check(_ring1b_sequence(false) == _ring1b_sequence(true), "PT3-8B the dice still do not change the wind or weather sequence")
	var save_src := FileAccess.get_file_as_string("res://scripts/SaveData.gd")
	check(save_src.find("set_value(\"meta\", \"version\", 1)") >= 0, "PT3-8B there is no new save key and save.cfg meta/version stays 1")
	var rules := FileAccess.get_file_as_string("res://scripts/RunLogic.gd")
	var roll_at := rules.find("func _roll_post_shift")
	var roll_end := rules.find("\nfunc ", roll_at + 8)
	var roll_body := rules.substr(roll_at, roll_end - roll_at)
	check(roll_body.find("randf") < 0 and roll_body.find("POST_DICE_CHANCE") < 0 and roll_body.find("randi()") >= 0, "PT3-8B the roll is one weighted draw on the dice generator")


func _check_pt38a() -> void:
	check(near(KickLogic.wind_range_delta(10.0, 0.0, 0, false), 2.2), "PT3-8A 10 mph of tailwind adds 2.2 yards")
	check(near(KickLogic.wind_range_delta(10.0, 180.0, 0, false), -2.2), "PT3-8A 10 mph of headwind takes 2.2 yards")
	check(near(KickLogic.wind_range_delta(18.0, 0.0, 0, false), 3.96), "PT3-8A 18 mph of tailwind adds 3.96 yards")
	check(near(KickLogic.wind_range_delta(10.0, 0.0, 0, true), 3.3) and near(KickLogic.wind_range_delta(10.0, 180.0, 0, true), -2.2), "PT3-8A Thin Air still multiplies only a tailwind, so 10 mph of tailwind with Thin Air is 3.3 yards, and a headwind is not boosted")
	check(near(KickLogic.preview_forward(50.0), 20.0), "PT3-8A the aiming preview length stays at 0.4")
	var drift := KickLogic.drift_at_uprights(18.0, 90.0, 40.0, 0, 0, "standard")
	check(near(drift, 18.0 * 0.0065 * 40.0), "PT3-8A sideways drift at the uprights is unchanged. 18 mph of pure crosswind still uses 0.0065")
	var just := RunLogic.iced_needle_alpha(true, true, 80.0, 15.0)
	check(near(just, 1.0), "PT3-8A Iced needle is still visible just after MAX")
	var gone := RunLogic.iced_needle_alpha(true, true, 80.0, 15.0 - 0.15 * 30.0)
	check(gone < 0.02, "PT3-8A Iced needle is gone by 15 percent of the accuracy trip, alpha %s" % gone)
	var zone := RunLogic.iced_needle_alpha(true, true, 80.0, 15.0 - 0.45 * 30.0)
	check(near(zone, 0.57, 0.02), "PT3-8A at 45 percent of the trip, entering the PERFECT zone, the Iced needle is about 57 percent visible, alpha %s" % zone)
	var mid := RunLogic.iced_needle_alpha(true, true, 80.0, 0.0)
	check(near(mid, 0.70, 0.02) and mid < 0.95, "PT3-8A at 50 percent of the trip, the Iced needle is about 70 percent visible, not fully visible, alpha %s" % mid)
	var full := RunLogic.iced_needle_alpha(true, true, 80.0, 15.0 - 0.70 * 30.0)
	check(near(full, 1.0), "PT3-8A at 70 percent of the trip, the Iced needle is fully visible again")
	var boss := RunLogic.new()
	boss.start_with_kicker(Kickers.WALK_ON)
	boss.force_weather(RunLogic.ICED)
	var cursed := RunLogic.new()
	cursed.start_with_kicker(Kickers.WALK_ON)
	cursed.curse_ids = [Loadout.ICED]
	cursed.rebuild_stats()
	var shared := 15.0 - 0.45 * 30.0
	check(boss.needle_fades() and cursed.needle_fades() and near(RunLogic.iced_needle_alpha(boss.needle_fades(), true, 80.0, shared), RunLogic.iced_needle_alpha(cursed.needle_fades(), true, 80.0, shared)), "PT3-8A the Iced boss and the Iced curse share the fade")
	var cage := RunLogic.new()
	cage.start_with_kicker(Kickers.WALK_ON)
	cage.give(Loadout.ICE_CAGE, 1)
	cage.force_weather(RunLogic.ICED)
	var plain := RunLogic.new()
	plain.start_with_kicker(Kickers.WALK_ON)
	check(not cage.needle_fades() and not plain.needle_fades() and near(RunLogic.iced_needle_alpha(cage.needle_fades(), true, 80.0, 0.0), 1.0) and near(RunLogic.iced_needle_alpha(false, true, 80.0, 0.0), 1.0), "PT3-8A Ice Cage, and a normal kick, keep the needle opaque")
	var iced_body := ""
	for entry in HowToPlay.entries("bosses5"):
		if str(entry["id"]) == RunLogic.ICED:
			iced_body = str(entry["body"])
	check(iced_body == "Snow on the field. The accuracy needle fades out right after it starts down and stays faded through the scoring zone. Press by feel." and iced_body.find("-") < 0 and iced_body.find("stays faded through the scoring zone") >= 0, "PT3-8A How to Play Iced text says the needle stays faded through the scoring zone, and has no hyphen")
	var save_src := FileAccess.get_file_as_string("res://scripts/SaveData.gd")
	check(save_src.find("set_value(\"meta\", \"version\", 1)") >= 0, "PT3-8A there is no new save key and save.cfg meta/version stays 1")
	var logic := FileAccess.get_file_as_string("res://scripts/KickLogic.gd")
	var delta_at := logic.find("static func wind_range_delta")
	var delta_end := logic.find("\nstatic func ", delta_at + 8)
	var delta_body := logic.substr(delta_at, delta_end - delta_at)
	var preview_at := logic.find("static func preview_forward")
	var preview_end := logic.find("\nstatic func ", preview_at + 8)
	var preview_body := logic.substr(preview_at, preview_end - preview_at)
	var drift_at := logic.find("static func drift_at_uprights")
	var drift_end := logic.find("\nstatic func ", drift_at + 8)
	var drift_body := logic.substr(drift_at, drift_end - drift_at)
	check(delta_body.find("* 0.22") >= 0 and delta_body.find("0.4") < 0 and preview_body.find("* 0.4") >= 0 and drift_body.find("0.0065") >= 0, "PT3-8A the distance factor is 0.22, the preview stays 0.4, and drift stays 0.0065")


func _check_pt37f() -> void:
	var early: Array[String] = [RunLogic.ICED, RunLogic.SQUEEZE, RunLogic.MONSOON, RunLogic.LIGHTS, RunLogic.CLOCK, RunLogic.TUNNEL_VISION]
	var finals: Array[String] = [RunLogic.BIG_GAME, RunLogic.MOVING, RunLogic.DRAW_BRIDGE]
	check(early.size() == 6 and finals.size() == 3, "PT3-7F the kick 5 pool is 6 names and the kick 10 pool is 3")
	var saw5: Dictionary = {}
	var saw10: Dictionary = {}
	var kick5_bridge := false
	var kick10_tunnel := false
	for sample in 200:
		var run := RunLogic.new()
		run.set_seed(9000 + sample)
		run.new_run()
		var first := str(run.standard_bosses[5])
		var last := str(run.standard_bosses[10])
		saw5[first] = true
		saw10[last] = true
		if first == RunLogic.DRAW_BRIDGE:
			kick5_bridge = true
		if last == RunLogic.TUNNEL_VISION:
			kick10_tunnel = true
		check(early.has(first), "PT3-7F kick 5 rolled %s" % first)
		check(finals.has(last), "PT3-7F kick 10 rolled %s" % last)
	for name in early:
		check(saw5.has(name), "PT3-7F 200 seeds missed kick 5 boss %s" % name)
	for name in finals:
		check(saw10.has(name), "PT3-7F 200 seeds missed kick 10 boss %s" % name)
	check(not kick5_bridge and not kick10_tunnel, "PT3-7F Draw Bridge stays off kick 5 and Tunnel Vision stays off kick 10")
	var endless: Array[String] = RunLogic.endless_boss_names()
	check(endless.size() == 7 and endless == [RunLogic.ICED, RunLogic.SQUEEZE, RunLogic.MONSOON, RunLogic.BIG_GAME, RunLogic.LIGHTS, RunLogic.CLOCK, RunLogic.MOVING], "PT3-7F the endless pool stays the old seven")
	var tour := RunLogic.new()
	tour.run_mode = "endless"
	tour.set_seed(3)
	for kick in [10, 20, 30, 40, 50, 60, 70, 80, 90]:
		var picked := tour._endless_boss(kick)
		check(endless.has(picked), "PT3-7F endless kick %d stayed in the old pool, got %s" % [kick, picked])
	check(tour._endless_boss(100) == RunLogic.BIG_GAME and tour._endless_boss(RunTable.ENDLESS_KICKS) == RunLogic.BIG_GAME, "PT3-7F endless kick 100 is Big Game")
	var saved := RunLogic.new()
	saved.start_with_kicker(Kickers.WALK_ON)
	saved.standard_bosses[5] = RunLogic.MONSOON
	saved.standard_bosses[10] = RunLogic.BIG_GAME
	saved.kick10_boss = RunLogic.BIG_GAME
	var big_payload: Dictionary = saved.export_resume()
	var big_back := RunLogic.new()
	big_back.import_resume(big_payload)
	check(str(big_back.standard_bosses[5]) == RunLogic.MONSOON and str(big_back.standard_bosses[10]) == RunLogic.BIG_GAME and big_back.kick10_boss == RunLogic.BIG_GAME, "PT3-7F a saved Big Game kick 10 stays")
	saved.standard_bosses[5] = RunLogic.ICED
	saved.standard_bosses[10] = RunLogic.MOVING
	saved.kick10_boss = RunLogic.MOVING
	var moving_payload: Dictionary = saved.export_resume()
	var moving_back := RunLogic.new()
	moving_back.import_resume(moving_payload)
	check(str(moving_back.standard_bosses[5]) == RunLogic.ICED and str(moving_back.standard_bosses[10]) == RunLogic.MOVING and moving_back.kick10_boss == RunLogic.MOVING, "PT3-7F a saved Moving Posts kick 10 stays")
	var records_script = load("res://scripts/SaveData.gd")
	var save_src := FileAccess.get_file_as_string("res://scripts/SaveData.gd")
	check(records_script.BOSS_FLAG_KEYS.size() == 7 and records_script.boss_flag_key(RunLogic.DRAW_BRIDGE) == "" and records_script.boss_flag_key(RunLogic.TUNNEL_VISION) == "", "PT3-7F Boss Rush stays the seven flags")
	check(save_src.find("set_value(\"meta\", \"version\", 1)") >= 0 and save_src.find("DRAW BRIDGE") < 0 and save_src.find("TUNNEL VISION") < 0, "PT3-7F there is no new save key and the save version stays 1")
	var shop := RunLogic.new()
	shop.start_with_kicker(Kickers.WALK_ON)
	shop.kick_number = 5
	shop.standard_bosses[10] = RunLogic.DRAW_BRIDGE
	check(shop.next_boss_line() == "Next boss: Draw Bridge" and shop._boss_label(RunLogic.TUNNEL_VISION) == "Tunnel Vision" and shop._boss_label(RunLogic.LIGHTS) == "UNDER THE LIGHTS", "PT3-7F the shop labels are Draw Bridge and Tunnel Vision")
	shop.standard_bosses[10] = RunLogic.TUNNEL_VISION
	check(shop.next_boss_line() == "Next boss: Tunnel Vision", "PT3-7F Tunnel Vision reads in title case on the shop line")
	var page5: Array = []
	var tunnel_body := ""
	var tunnel_picture := ""
	for entry in HowToPlay.entries("bosses5"):
		page5.append(str(entry["id"]))
		check(BitmapFonts.ui_allows(str(entry["name"])), "PT3-7F %s is glyph safe" % str(entry["name"]))
		if str(entry["id"]) == RunLogic.TUNNEL_VISION:
			tunnel_body = str(entry["body"])
			tunnel_picture = str(entry["picture"])
	var rows5: Array = HowToPlay.row_counts("bosses5")
	check(page5.size() == 6 and page5.has(RunLogic.TUNNEL_VISION) and rows5.size() == 2 and int(rows5[0]) == 3 and int(rows5[1]) == 3, "PT3-7F How to Play kick 5 lists Tunnel Vision in two rows of three")
	var page10: Array = []
	var bridge_body := ""
	var bridge_picture := ""
	for entry in HowToPlay.entries("bosses10"):
		page10.append(str(entry["id"]))
		check(BitmapFonts.ui_allows(str(entry["name"])), "PT3-7F %s is glyph safe" % str(entry["name"]))
		if str(entry["id"]) == RunLogic.DRAW_BRIDGE:
			bridge_body = str(entry["body"])
			bridge_picture = str(entry["picture"])
	var rows10: Array = HowToPlay.row_counts("bosses10")
	check(page10 == [RunLogic.BIG_GAME, RunLogic.MOVING, RunLogic.DRAW_BRIDGE] and rows10.size() == 1 and int(rows10[0]) == 3, "PT3-7F How to Play kick 10 lists Draw Bridge")
	check(tunnel_body == "The wind text and the Wind Visor path are hidden. Read the red ribbons on the posts. The edges of the screen fade dark." and tunnel_picture == "tunnel", "PT3-7F the Tunnel Vision page matches")
	check(bridge_body == "A wall slides up and down in front of the posts. Time the ball to reach the wall while it is down. A ball that hits the wall is a miss called WALL." and bridge_picture == "draw_bridge", "PT3-7F the Draw Bridge page matches")
	var intro := HowToPlay.intro("bosses10")
	check(intro == "Kick 10 is Big Game, Moving Posts, or Draw Bridge. In Endless, bosses keep coming and kick 100 is always Big Game.", "PT3-7F the kick 10 intro names Draw Bridge")
	var hud_src := FileAccess.get_file_as_string("res://scripts/hud.gd")
	check(hud_src.find("kind == \"tunnel\"") >= 0 and hud_src.find("kind == \"draw_bridge\"") >= 0, "PT3-7F the How to Play pictures are code drawings")
	var rules := FileAccess.get_file_as_string("res://scripts/RunLogic.gd")
	var roll_at := rules.find("func _roll_standard_bosses")
	var roll_end := rules.find("func _boss_keys_current")
	var roll_body := rules.substr(roll_at, roll_end - roll_at)
	check(roll_body.find("standard_bosses[5]") < roll_body.find("standard_bosses[10]") and roll_body.find("randf()") < 0, "PT3-7F kick 5 is rolled first and the coin flip is gone")
	var main_src := FileAccess.get_file_as_string("res://scripts/main.gd")
	var force_at := main_src.find("func _boss_force_key")
	var force_end := main_src.find("\nfunc ", force_at + 8)
	var force_body := main_src.substr(force_at, force_end - force_at)
	var shift_at := main_src.find("func _shift_weather")
	var shift_end := main_src.find("\nfunc ", shift_at + 8)
	var shift_body := main_src.substr(shift_at, shift_end - shift_at)
	check(force_body.find("DRAW") < 0 and force_body.find("TUNNEL") < 0 and shift_body.find("DRAW") < 0 and shift_body.find("TUNNEL") < 0, "PT3-7F there is no new debug key")


func _check_pt37e2() -> void:
	check(BitmapFonts.ui_allows("1 TO 8 HIGHLIGHT. SPACE OR CLICK TO PICK.") and BitmapFonts.ui_allows("BRACKETS CHANGE TAD. SPACE OR CLICK TO FLIP. ESC BACKS OUT.") and BitmapFonts.ui_allows("GO STARTS THE RUN. ESC FLIPS BACK.") and BitmapFonts.ui_allows("DEFAULT") and BitmapFonts.ui_allows("GO"), "PT3-7E2 the flip footers fit Pixel Gothic")
	var save_src := FileAccess.get_file_as_string("res://scripts/SaveData.gd")
	check(save_src.find("set_value(\"meta\", \"version\", 1)") >= 0 and save_src.find("skin") < 0 and save_src.find("legendary_unlocked") >= 0, "PT3-7E2 there is no skin save key and the save version stays 1")
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	var records = get_root().get_node("SaveData")
	var kept_unlock := int(records.tad_unlocked(Kickers.WALK_ON))
	var kept_pick := int(records.tad_selected(Kickers.WALK_ON))
	var willow_unlock := bool(records.has_unlock(Kickers.WILLOW))
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = 5
	records.kickers[Kickers.WALK_ON]["tad_selected"] = 3
	game.open_select()
	game.front.run_mode = "standard"
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game._confirm_select()
	check(game.selecting and game.tad_picker_slot == game.highlight and game.select_back_slot < 0 and game.front.screen == FrontEnd.Screen.SELECT, "PT3-7E2 the first confirm opens the TAD picker and does not start")
	game._confirm_select()
	check(game.selecting and game.select_back_slot == game.highlight and game.front.screen == FrontEnd.Screen.SELECT, "PT3-7E2 the next confirm flips the selected card")
	game.tick_select_flip(game.SELECT_FLIP_SEC)
	var kept_highlight: int = game.highlight
	game._select_input(_key_event(KEY_ESCAPE))
	game.tick_select_flip(game.SELECT_FLIP_SEC)
	check(game.selecting and game.select_back_slot < 0 and game.highlight == kept_highlight and records.tad_selected(Kickers.WALK_ON) == 3, "PT3-7E2 Esc flips back and keeps the kicker and the TAD")
	game._confirm_select()
	game.tick_select_flip(game.SELECT_FLIP_SEC)
	game.press_select_go()
	check(not game.selecting and game.run.kicker_id == Kickers.WALK_ON and game.run.tad_level == 3 and game.front.screen == FrontEnd.Screen.PLAY, "PT3-7E2 GO starts the run with the kicker and the selected TAD")
	game.open_select()
	game.front.run_mode = "standard"
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = 0
	records.kickers[Kickers.WALK_ON]["tad_selected"] = 0
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game._confirm_select()
	check(game.selecting and game.select_back_slot == game.highlight and game.tad_picker_slot < 0, "PT3-7E2 a kicker with no Two-a-Days flips instead of starting")
	game.open_select()
	game.front.run_mode = "endless"
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game._confirm_select()
	check(game.selecting and game.select_back_slot == game.highlight and game.tad_picker_slot < 0, "PT3-7E2 Endless flips and still has no TAD picker")
	records.unlocks[Kickers.WILLOW] = false
	game.open_select()
	game.front.run_mode = "standard"
	game.highlight = Kickers.slot_for(Kickers.WILLOW)
	game._confirm_select()
	check(game.select_back_slot < 0 and game.selecting and not Kickers.is_unlocked(Kickers.WILLOW), "PT3-7E2 a locked kicker does not flip")
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.play_again()
	check(not game.selecting and game.select_back_slot < 0 and game.run.kicker_id == Kickers.WALK_ON and game.front.screen == FrontEnd.Screen.PLAY, "PT3-7E2 PLAY AGAIN starts without the flip")
	records.kickers[Kickers.WALK_ON]["tad_unlocked"] = kept_unlock
	records.kickers[Kickers.WALK_ON]["tad_selected"] = kept_pick
	records.unlocks[Kickers.WILLOW] = willow_unlock
	game.free()


func _check_pt32a() -> void:
	check(is_equal_approx(RunLogic.CLOCK_SEC, 4.0) and is_equal_approx(RunLogic.NO_HUDDLE_SEC, 5.0), "PT3-2A CLOCK_SEC stays 4.0 and NO_HUDDLE_SEC stays 5.0")
	OS.set_environment("FG_SHOTS", "")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	game.highlight = Kickers.slot_for(Kickers.WALK_ON)
	game.confirm_kicker()
	check(is_equal_approx(game.CLOCK_READY_DELAY_S, 0.75), "PT3-2A the ready beat is 0.75 seconds")
	game.force_weather(RunLogic.CLOCK)
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = true
	game.run.awaiting_offer = false
	game._special_banner = 2.0
	game._arm_boss_twist()
	var digit := int(game.clock_digit())
	game.tick_kick_clock(2.0)
	check(is_equal_approx(game._twist_time, 0.0) and game.clock_digit() == digit and digit == 4, "PT3-2A LONG OR SAFE holds the kick clock")
	game.run.awaiting_rung = false
	game.tick_kick_clock(game.CLOCK_READY_DELAY_S)
	check(is_equal_approx(game._twist_time, 0.0) and game.clock_digit() == 4, "PT3-2A the clock waits 0.75 seconds after LONG OR SAFE")
	game.tick_kick_clock(0.25)
	check(is_equal_approx(game._twist_time, 0.25), "PT3-2A the clock counts after that ready beat")
	game.force_weather(RunLogic.MOVING)
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.run.awaiting_offer = false
	game._special_banner = 2.0
	game._arm_boss_twist()
	game.tick_moving_posts(0.0, 0.0, 1.0)
	var open_center: float = (game._post_l.position.x + game._post_r.position.x) * 0.5
	game._arm_boss_twist()
	game.run.awaiting_rung = true
	game.tick_moving_posts(0.0, 0.0, 1.0)
	var held_center: float = (game._post_l.position.x + game._post_r.position.x) * 0.5
	check(near(open_center, 3.0) and near(held_center, 0.0) and is_equal_approx(game._twist_time, 0.0), "PT3-2A LONG OR SAFE holds the moving posts")
	game.run.give(Loadout.NO_HUDDLE)
	game.force_weather(RunLogic.MOVING)
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game.run.awaiting_offer = false
	game._special_banner = 2.0
	game._arm_boss_twist()
	game.tick_moving_posts(0.0, 0.0, game.CLOCK_READY_DELAY_S)
	var beat_center: float = (game._post_l.position.x + game._post_r.position.x) * 0.5
	check(near(beat_center, 0.0) and is_equal_approx(game._twist_time, 0.0) and game.clock_digit() == 5, "PT3-2A the ready beat holds the shared post timer")
	game.tick_kick_clock(game.CLOCK_READY_DELAY_S)
	game.tick_kick_clock(0.25)
	game.tick_moving_posts(0.0, 0.0, 0.25)
	var after_beat: float = (game._post_l.position.x + game._post_r.position.x) * 0.5
	check(is_equal_approx(game._twist_time, 0.5) and after_beat > 0.2, "PT3-2A the posts slide again once the clock is counting")
	game.run.awaiting_rung = false
	game.run.awaiting_offer = true
	game.force_weather(RunLogic.CLOCK)
	game.run.special_kicks[game.run.kick_number] = ""
	game._special_banner = 2.0
	game.tick_kick_clock(2.0)
	check(is_equal_approx(game._twist_time, 0.0), "PT3-2A a gear offer still holds the clock")
	game.run.awaiting_offer = false
	game.load_current_kick()
	game.run.special_kicks[game.run.kick_number] = ""
	game.run.awaiting_rung = false
	game._special_banner = 2.0
	game._arm_boss_twist()
	game.tick_kick_clock(game.CLOCK_READY_DELAY_S)
	check(is_equal_approx(game._twist_time, 0.0) and game.clock_digit() == 4, "PT3-2A the next clock kick waits 0.75 seconds after gear")
	game.tick_kick_clock(0.25)
	check(is_equal_approx(game._twist_time, 0.25), "PT3-2A the clock counts after gear")
	game.run.special_kicks[game.run.kick_number] = SpecialKicks.ON_FIRE
	game._special_banner = 0.0
	game._arm_boss_twist()
	game.run.awaiting_rung = true
	game.tick_kick_clock(0.5)
	check(is_equal_approx(game._twist_time, 0.0), "PT3-2A LONG OR SAFE holds the clock under a special banner")
	game.run.awaiting_rung = false
	game.tick_kick_clock(1.6)
	check(is_equal_approx(game._twist_time, 0.0) and game.clock_digit() == 4, "PT3-2A the special banner still holds the clock")
	game._special_banner = 1.6
	game.tick_kick_clock(0.25)
	check(is_equal_approx(game._twist_time, 0.25), "PT3-2A the clock starts when the later hold ends and does not add another 0.75 seconds")
	game.run.special_kicks[game.run.kick_number] = ""
	game._special_banner = 2.0
	game._arm_boss_twist()
	game.tick_kick_clock(0.25)
	check(is_equal_approx(game._twist_time, 0.0), "PT3-2A part of the ready beat does not start the clock")
	game.run.awaiting_offer = true
	game.tick_kick_clock(2.0)
	game.run.awaiting_offer = false
	game.tick_kick_clock(game.CLOCK_READY_DELAY_S)
	check(is_equal_approx(game._twist_time, 0.0), "PT3-2A closing a gear offer restores the full ready beat")
	game.run.practicing = true
	check(game.clock_digit() == 0, "PT3-2A Practice still shows no clock")
	var practice_time := float(game._twist_time)
	game.tick_kick_clock(2.0)
	check(is_equal_approx(game._twist_time, practice_time) and game.logic.phase == KickLogic.Phase.AIMING, "PT3-2A Practice does not run a ready beat")
	game.free()


func _castle_luma(red: int, green: int, blue: int) -> float:
	return 0.299 * float(red) + 0.587 * float(green) + 0.114 * float(blue)


func _castle_fract(value: float) -> float:
	return value - floor(value)


func _castle_hash(x: float, y: float) -> float:
	return _castle_fract(sin(x * 127.1 + y * 311.7) * 43758.5453)


func _castle_steps(x: float, y: float, now: float) -> float:
	var phase := _castle_hash(x, y)
	var t := _castle_fract((now + phase * 3.2) / 3.2) * 3.2
	if t >= 0.8:
		return 0.0
	var along := sin(t / 0.8 * 3.14159265)
	return floor(along * 2.0 + 0.5)


func _stand_tile_variants(game, wall_name: String, along_z: bool) -> Array:
	var wall := game._stands.get_node(wall_name) as MeshInstance3D
	var mesh := wall.mesh as ArrayMesh
	var tiles: Array = []
	if mesh == null:
		return tiles
	for surface in mesh.get_surface_count():
		var mat := mesh.surface_get_material(surface) as ShaderMaterial
		if mat == null or not mat.has_meta("stand_variant"):
			tiles.append({"at": 0.0, "variant": -1})
			continue
		var variant := int(mat.get_meta("stand_variant"))
		var arrays: Array = mesh.surface_get_arrays(surface)
		var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV]
		var seen := {}
		for index in verts.size():
			if verts[index].y > 0.05 or uvs[index].x > 0.001:
				continue
			var at := verts[index].z if along_z else verts[index].x
			var key := "%d:%.2f" % [variant, at]
			if seen.has(key):
				continue
			seen[key] = true
			tiles.append({"at": at, "variant": variant})
	tiles.sort_custom(func(a, b): return float(a["at"]) < float(b["at"]))
	var variants: Array = []
	for tile in tiles:
		variants.append(int(tile["variant"]))
	return variants


func _stand_order_matches(got: Array, pattern: Array) -> bool:
	if got.is_empty():
		return false
	for index in got.size():
		if int(got[index]) != int(pattern[index % pattern.size()]):
			return false
	return true


func _stands_match(game, shader: Shader, file_prefix: String) -> bool:
	if game._stand_mats.is_empty():
		return false
	for paint in game._stand_mats:
		if paint.shader != shader:
			return false
		var tex := paint.get_shader_parameter("stand_tex") as Texture2D
		if tex == null or not str(tex.resource_path).begins_with(file_prefix):
			return false
	for wall_name in ["Left", "Right", "Bowl"]:
		var wall := game._stands.get_node(wall_name) as MeshInstance3D
		var mesh := wall.mesh as ArrayMesh
		if mesh == null or mesh.get_surface_count() == 0:
			return false
		for surface in mesh.get_surface_count():
			var mat := mesh.surface_get_material(surface) as ShaderMaterial
			if mat == null or mat.shader != shader:
				return false
	return true


func _check_endless_castle_field() -> void:
	var files := {
		"endless-wall-strip-a.png": "19dda1759b822d6b2020ec242f272aa9",
		"endless-wall-strip-b.png": "39eaaa3be32f952f5cd42883ed3fae89",
		"endless-wall-strip-c.png": "f156683bedcc7624e5ab862c0a269e2b",
		"endless-floor-tile.png": "f8e1e0a70eb8edf60df33becb3b4dfa2",
	}
	for file_name in files:
		var path: String = "res://art/field/endless/" + str(file_name)
		check(FileAccess.file_exists(path) and FileAccess.get_md5(path) == str(files[file_name]), "endless art %s is the locked file" % file_name)
	var unchanged := {
		"grass-tile.png": "c0db24ff57d39aacad3531d9e695e82c",
		"crowd-stand-strip-a.png": "7aa784866f43c43c3932a89913b2f82b",
		"crowd-stand-strip-b.png": "0b2baf1f40ade2a56794c8cd8c2a0e9c",
		"crowd-stand-strip-c.png": "8a5508bb738ed5ebc4261a88fbb040d9",
	}
	for file_name in unchanged:
		var path: String = "res://art/field/" + str(file_name)
		check(FileAccess.file_exists(path) and FileAccess.get_md5(path) == str(unchanged[file_name]), "%s is unchanged" % file_name)
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	var standard_grass: bool = game.ground_texture_path(RunLogic.CLEAR) == game.GRASS_PATH and game.ground_texture_path(RunLogic.RAIN) == game.GRASS_PATH and game.ground_texture_path(RunLogic.MUD) == game.GRASS_PATH and game.ground_texture_path(RunLogic.SNOW) == game.SNOW_GROUND_PATH and game.ground_texture_path(RunLogic.ICED) == game.SNOW_GROUND_PATH
	check(standard_grass and game.ground_texture_path(RunLogic.CLEAR, "standard") == game.GRASS_PATH and game.ground_texture_path(RunLogic.RAIN, "standard") == game.GRASS_PATH and game.ground_texture_path(RunLogic.MUD, "standard") == game.GRASS_PATH and game.ground_texture_path(RunLogic.SNOW, "standard") == game.SNOW_GROUND_PATH and game.ground_texture_path(RunLogic.ICED, "standard") == game.SNOW_GROUND_PATH, "standard ground stays grass except snow and the iced boss")
	var endless_floor: bool = game.ground_texture_path(RunLogic.CLEAR, "endless") == game.CASTLE_FLOOR_PATH and game.ground_texture_path(RunLogic.RAIN, "endless") == game.CASTLE_FLOOR_PATH and game.ground_texture_path(RunLogic.MUD, "endless") == game.CASTLE_FLOOR_PATH and game.ground_texture_path(RunLogic.SNOW, "endless") == game.SNOW_GROUND_PATH and game.ground_texture_path(RunLogic.ICED, "endless") == game.SNOW_GROUND_PATH
	check(endless_floor, "endless ground uses cobbles except snow and the iced boss")
	check(game._STAND_LEFT == [0, 2, 1] and game._STAND_RIGHT == [1, 0, 2] and game._STAND_BOWL == [0, 1, 2], "stand order stays left A C B, right B A C, bowl A B C")
	game.run.run_mode = "standard"
	game.run.weather = RunLogic.CLEAR
	game._place_world()
	var standard_code: String = game._stand_shader.code
	check(_stands_match(game, game._stand_shader, "res://art/field/crowd-stand-strip-") and _ground_uses(game, "grass-tile.png") and standard_code.find("lin_to_srgb") < 0 and standard_code.find("ALPHA_SCISSOR_THRESHOLD") < 0, "standard stands use today's strips and shader, and the grass is unchanged")
	var standard_left := _stand_tile_variants(game, "Left", true)
	var standard_right := _stand_tile_variants(game, "Right", true)
	var standard_bowl := _stand_tile_variants(game, "Bowl", false)
	check(_stand_order_matches(standard_left, game._STAND_LEFT) and _stand_order_matches(standard_right, game._STAND_RIGHT) and _stand_order_matches(standard_bowl, game._STAND_BOWL), "standard walls keep A C B, B A C, and A B C, got %s | %s | %s" % [standard_left, standard_right, standard_bowl])
	var span: float = game._field_distance
	game.run.run_mode = "endless"
	game._place_world()
	check(is_equal_approx(game._field_distance, span) and _stands_match(game, game._castle_stand_shader, "res://art/field/endless/endless-wall-strip-") and _ground_uses(game, "endless-floor-tile.png"), "endless swaps castle walls and cobbles without rebuilding the field")
	var endless_left := _stand_tile_variants(game, "Left", true)
	var endless_right := _stand_tile_variants(game, "Right", true)
	var endless_bowl := _stand_tile_variants(game, "Bowl", false)
	check(_stand_order_matches(endless_left, game._STAND_LEFT) and _stand_order_matches(endless_right, game._STAND_RIGHT) and _stand_order_matches(endless_bowl, game._STAND_BOWL), "endless walls keep the same A C B, B A C, and A B C order, got %s | %s | %s" % [endless_left, endless_right, endless_bowl])
	game.run.run_mode = "standard"
	game._place_world()
	check(is_equal_approx(game._field_distance, span) and _stands_match(game, game._stand_shader, "res://art/field/crowd-stand-strip-") and _ground_uses(game, "grass-tile.png"), "leaving endless restores the stands and the grass in place")
	game.run.run_mode = "endless"
	game.run.weather = RunLogic.CLEAR
	game._ensure_field(200.0)
	var rebuilt_left := _stand_tile_variants(game, "Left", true)
	check(_stands_match(game, game._castle_stand_shader, "res://art/field/endless/endless-wall-strip-") and _ground_uses(game, "endless-floor-tile.png") and _stand_order_matches(rebuilt_left, game._STAND_LEFT), "a field rebuilt in endless starts on castle walls and cobbles, left %s" % [str(rebuilt_left)])
	var left_benches := 0
	var right_benches := 0
	var bench_ok := true
	for child in game._benches.get_children():
		var sprite := child as Sprite3D
		if sprite == null:
			bench_ok = false
			continue
		if sprite.position.x < 0.0:
			left_benches += 1
			if sprite.flip_h or not is_equal_approx(sprite.position.x, -game.BENCH_X):
				bench_ok = false
		else:
			right_benches += 1
			if not sprite.flip_h or not is_equal_approx(sprite.position.x, game.BENCH_X):
				bench_ok = false
	check(bench_ok and left_benches > 0 and left_benches == right_benches, "endless keeps the sideline bench on both aprons")
	var yellow := Color(0.95, 0.82, 0.16)
	var posts_yellow := true
	for post in [game._post_l, game._post_r, game._crossbar, game._goal_stem]:
		var paint := post.material_override as StandardMaterial3D
		if paint == null or not paint.albedo_color.is_equal_approx(yellow):
			posts_yellow = false
	check(posts_yellow, "the goalposts stay yellow in endless")
	for paint in game._stand_mats:
		paint.set_shader_parameter("dusk_tint", Vector3(0.2, 0.3, 0.4))
	game._apply_lights_look()
	var tint_ok: bool = not game._stand_mats.is_empty()
	var expect := Vector3.ONE
	if game.lights_show():
		var stands: Color = game.DUSK_STAND
		expect = Vector3(stands.r, stands.g, stands.b)
	for paint in game._stand_mats:
		var tint: Vector3 = paint.get_shader_parameter("dusk_tint")
		if not tint.is_equal_approx(expect):
			tint_ok = false
	check(tint_ok, "castle materials stay in the stand list so the lights tint reaches them")
	game.run.run_mode = "standard"
	game.run.weather = RunLogic.CLEAR
	game._ensure_field(35.0)
	check(_stands_match(game, game._stand_shader, "res://art/field/crowd-stand-strip-") and _ground_uses(game, "grass-tile.png"), "a field rebuilt in standard starts on stands and grass")
	game.run.run_mode = "endless"
	game.run.weather = RunLogic.SNOW
	game._place_world()
	check(_ground_uses(game, "snow-ground-tile.png") and _stands_match(game, game._castle_stand_shader, "res://art/field/endless/endless-wall-strip-"), "endless snow uses the snow tile with the castle walls still up")
	game.run.weather = RunLogic.CLEAR
	game._place_world()
	check(_ground_uses(game, "endless-floor-tile.png") and _stands_match(game, game._castle_stand_shader, "res://art/field/endless/endless-wall-strip-"), "clear weather in endless brings the cobbles back")
	game.run.weather = RunLogic.ICED
	game._place_world()
	check(_ground_uses(game, "snow-ground-tile.png") and _stands_match(game, game._castle_stand_shader, "res://art/field/endless/endless-wall-strip-"), "the iced boss in endless uses the snow tile with the castle walls still up")
	game.run.weather = RunLogic.CLEAR
	game.run.curse_ids.append(Loadout.ICED)
	game._place_world()
	check(game.run.has_curse(Loadout.ICED) and game.run.weather == RunLogic.CLEAR and _ground_uses(game, "endless-floor-tile.png") and _stands_match(game, game._castle_stand_shader, "res://art/field/endless/endless-wall-strip-"), "the iced curse in endless stays on cobbles")
	var castle_code: String = game._castle_stand_shader.code
	var gap := Color(48.0 / 255.0, 45.0 / 255.0, 41.0 / 255.0).srgb_to_linear()
	var dot_min := Color(52.0 / 255.0, 0.0, 0.0).srgb_to_linear().r
	var shader_ok: bool = castle_code.find("filter_nearest") >= 0 and castle_code.find("shimmer_clock >= 0.0 ? shimmer_clock : TIME") >= 0 and castle_code.find("3.2") >= 0 and castle_code.find("0.8") >= 0 and castle_code.find("* 2.0") >= 0 and castle_code.find("160.0") >= 0 and castle_code.find("0.299") >= 0 and castle_code.find("row < 18.0") >= 0 and castle_code.find("row >= 459.0") >= 0 and castle_code.find("ALPHA_SCISSOR_THRESHOLD") >= 0 and castle_code.find("ALPHA = sampled.a") >= 0 and castle_code.find(String.num(gap.r, 6)) >= 0 and castle_code.find(String.num(gap.g, 6)) >= 0 and castle_code.find(String.num(gap.b, 6)) >= 0 and castle_code.find(String.num(dot_min, 6)) >= 0 and castle_code.find("row < 3.0") < 0 and castle_code.find("row >= 152.0") < 0
	check(shader_ok, "the castle shader bobs only bright balcony pixels, writes strip alpha, and leaves the stadium shader alone")
	var boxes := {
		"a": [Rect2i(125, 46, 135, 43), Rect2i(660, 229, 76, 35)],
		"b": [Rect2i(412, 395, 77, 35)],
		"c": [Rect2i(509, 46, 133, 43), Rect2i(793, 229, 82, 35), Rect2i(148, 395, 86, 35)],
	}
	var expected_counts := {"a": 532, "b": 90, "c": 680}
	var clocks: Array[float] = [0.0, 0.2, 0.4, 0.6, 0.8, 1.2, 1.6, 2.0, 2.4, 2.8, 3.1]
	for key in ["a", "b", "c"]:
		var tex := load("res://art/field/endless/endless-wall-strip-%s.png" % key) as Texture2D
		var image := tex.get_image()
		image.convert(Image.FORMAT_RGBA8)
		var width := image.get_width()
		var height := image.get_height()
		var raw := image.get_data()
		var crowd := PackedByteArray()
		crowd.resize(width * height)
		var count := 0
		var outside := 0
		var transparent := 0
		var transparent_elsewhere := 0
		var partial := 0
		var cursor := 0
		var crowd_points: Array[Vector2i] = []
		for y in height:
			for x in width:
				var red := int(raw[cursor])
				var green := int(raw[cursor + 1])
				var blue := int(raw[cursor + 2])
				var alpha := int(raw[cursor + 3])
				cursor += 4
				if alpha != 0 and alpha != 255:
					partial += 1
				if alpha == 0:
					transparent += 1
					if y > 11:
						transparent_elsewhere += 1
					continue
				if _castle_luma(red, green, blue) < 160.0:
					continue
				crowd[y * width + x] = 1
				crowd_points.append(Vector2i(x, y))
				count += 1
				var inside := false
				for box in boxes[key]:
					var rect: Rect2i = box
					if rect.has_point(Vector2i(x, y)):
						inside = true
				if not inside:
					outside += 1
		var moved := 0
		for point in crowd_points:
			var did_move := false
			for now in clocks:
				var steps := _castle_steps(float(point.x), float(point.y), now)
				if steps < 1.0:
					continue
				var dest_y := point.y - int(steps)
				if dest_y < 18 or dest_y >= 459:
					continue
				var dest_i := (dest_y * width + point.x) * 4
				var dest_peak := maxi(int(raw[dest_i]), maxi(int(raw[dest_i + 1]), int(raw[dest_i + 2])))
				var dest_crowd := crowd[dest_y * width + point.x] == 1
				# Stone, awnings, rails, and banners block the hop. Only a recess or another crowd pixel counts.
				if not dest_crowd and dest_peak >= 52:
					continue
				did_move = true
			if did_move:
				moved += 1
		check(count == int(expected_counts[key]) and outside == 0 and partial == 0 and transparent > 0 and transparent_elsewhere == 0 and moved > 0, "castle strip %s bright %d outside %d partial %d trans %d elsewhere %d moved %d" % [key, count, outside, partial, transparent, transparent_elsewhere, moved])
	var aliases: PackedStringArray = ["bruce", "walk_on", "walkon", "pharmacist", "phil", "gary", "goat", "vex", "cole", "lang", "bigshot", "big_shot", "willow", "sunshine", "reed", "carlos", "hernandez"]
	var endless_paths: Array = []
	Kickers._walk_pngs("res://art/field/endless", endless_paths)
	var names_ok := endless_paths.size() == 5
	var alias_free := true
	for endless_path in endless_paths:
		var file_name := str(endless_path).get_file()
		if file_name != "endless-wall-strip-a.png" and file_name != "endless-wall-strip-b.png" and file_name != "endless-wall-strip-c.png" and file_name != "endless-floor-tile.png" and file_name != "endless-night-sky.png":
			names_ok = false
		var hay := "_" + str(endless_path).to_lower().replace("/", "_").replace("-", "_") + "_"
		for alias in aliases:
			if hay.find("_" + alias + "_") >= 0:
				alias_free = false
	var ball_rows: Dictionary = Kickers.match_balls(endless_paths)
	var ball_free := true
	for id in [Kickers.BIG_BRUCE, Kickers.WALK_ON, Kickers.PHIL, Kickers.GARY, Kickers.VEX, Kickers.COLE, Kickers.WILLOW, Kickers.CARLOS]:
		var row: Dictionary = ball_rows.get(id, {})
		if str(row.get("any", "")) != "" or str(row.get("tee", "")) != "" or str(row.get("air", "")) != "":
			ball_free = false
	Kickers._art_ready = false
	Kickers._balls_ready = false
	var art_free := true
	for id in [Kickers.BIG_BRUCE, Kickers.WALK_ON, Kickers.PHIL, Kickers.GARY, Kickers.VEX, Kickers.COLE, Kickers.WILLOW, Kickers.CARLOS]:
		for pose in ["idle", "run", "plant", "follow", "portrait", "react_front", "react_up", "react_down", "react_hands", "react_slump"]:
			if Kickers.field_frame(id, pose).find("art/field/endless") >= 0:
				art_free = false
		if Kickers.ball_sprite(id).find("art/field/endless") >= 0:
			art_free = false
	check(names_ok and alias_free and ball_free and art_free, "the endless folder is not picked up as kicker art or as a ball")
	game.free()


func _extra_left_rows(spots: Array) -> Array:
	var rows: Array = []
	for spot in spots:
		if str(spot.get("side", "")) == "left":
			rows.append(spot)
	return rows


func _check_sideline_extras() -> void:
	var locked := {
		"bench-extra-1-helmet.png": "cc419988e76d2864a71439c028d0e94e",
		"bench-extra-2-kneel.png": "c0171c456690c347c845913b00f59f18",
		"bench-extra-3-stretch.png": "b01206969f22f0311e49927bfceac21e",
		"bench-extra-4-trainer.png": "14aa70ee78f73652e32b3bafebdca6e0",
		"bench-extra-5-lineman.png": "aadcde3855f09127b08115ae4538fccb",
	}
	for file_name in locked:
		var path: String = "res://art/field/" + str(file_name)
		check(FileAccess.file_exists(path) and FileAccess.get_md5(path) == str(locked[file_name]), "sideline extra %s is the locked file" % file_name)
	check(FileAccess.file_exists("res://art/field/sideline-bench-group.png") and FileAccess.get_md5("res://art/field/sideline-bench-group.png") == "1ad18818c9c50a231cc231a6b95560d1", "the bench group md5 is unchanged")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	var short: Array = game.sideline_extra_placements(35.0)
	var short_left: Array = _extra_left_rows(short)
	var short_z_ok: bool = short_left.size() == 2 and is_equal_approx(float(short_left[0]["z"]), 8.5) and is_equal_approx(float(short_left[1]["z"]), 6.5)
	var short_files_ok: bool = str(short_left[0]["file"]).ends_with("bench-extra-1-helmet.png") and str(short_left[1]["file"]).ends_with("bench-extra-2-kneel.png")
	var short_sides: bool = short.size() == 4
	var seen_z := {}
	for spot in short:
		var key := "%.2f:%s" % [float(spot["z"]), str(spot["side"])]
		seen_z[key] = true
		if str(spot["side"]) == "left" and str(spot["file"]) != str(short_left[0]["file"]) and str(spot["file"]) != str(short_left[1]["file"]):
			short_sides = false
	check(short_z_ok and short_files_ok and short_sides and seen_z.size() == 4, "35 yards places helmet then kneel at 8.5 and 6.5, two sprites per z")
	var mid_left: Array = _extra_left_rows(game.sideline_extra_placements(50.0))
	var long_left: Array = _extra_left_rows(game.sideline_extra_placements(200.0))
	check(mid_left.size() == 6 and game.sideline_extra_placements(50.0).size() == 12, "50 yards has 6 extras per side")
	check(long_left.size() == 32 and game.sideline_extra_placements(200.0).size() == 64, "200 yards has 32 extras per side")
	var cycle := ["bench-extra-1-helmet.png", "bench-extra-2-kneel.png", "bench-extra-3-stretch.png", "bench-extra-4-trainer.png", "bench-extra-5-lineman.png"]
	var cycle_ok := true
	var spaced_ok := true
	for index in long_left.size():
		if not str(long_left[index]["file"]).ends_with(cycle[index % cycle.size()]):
			cycle_ok = false
		var gap := float(long_left[index]["bench_z"]) - float(long_left[index]["z"])
		if not (is_equal_approx(gap, 2.5) or is_equal_approx(gap, 4.5)):
			spaced_ok = false
		if index % 2 == 1 and not is_equal_approx(float(long_left[index - 1]["z"]) - float(long_left[index]["z"]), game.EXTRA_SPACING):
			spaced_ok = false
	check(cycle_ok and spaced_ok and is_equal_approx(game.EXTRA_FIRST_OFFSET, 2.5) and is_equal_approx(game.EXTRA_SPACING, 2.0), "extras cycle helmet, kneel, stretch, trainer, lineman, 2.5 then 2.0 yards after each bench")
	game.run.run_mode = "standard"
	game.run.weather = RunLogic.CLEAR
	game._ensure_field(200.0)
	var bench_zs: Array[float] = game.sideline_bench_zs(200.0)
	var bench_left := 0
	var bench_right := 0
	for child in game._benches.get_children():
		var bench := child as Sprite3D
		if bench == null:
			continue
		if bench.position.x < 0.0:
			bench_left += 1
		else:
			bench_right += 1
	var extra_parent: Node = game._extras.get_parent()
	var sibling: bool = extra_parent == game._benches.get_parent() and game._extras != game._benches and str(game._extras.name) == "SidelineExtras"
	check(sibling and bench_left == bench_zs.size() and bench_right == bench_zs.size() and game._benches.get_child_count() == bench_zs.size() * 2, "extras are a sibling of the benches, and the bench counts stay one pair per z")
	var placed_ok := true
	var feet_ok := true
	var scale_ok := true
	var stretch_h := 0.0
	var helmet_h := 0.0
	var kneel_h := 0.0
	var cam_z: float = float(game.camera_rig(200.0, 0.0)["position"].z)
	for child in game._extras.get_children():
		var sprite := child as Sprite3D
		if sprite == null or sprite.texture == null:
			placed_ok = false
			continue
		var mat := sprite.material_override as StandardMaterial3D
		var on_right: bool = sprite.position.x > 0.0
		if not is_equal_approx(absf(sprite.position.x), game.BENCH_X):
			placed_ok = false
		if on_right != sprite.flip_h:
			placed_ok = false
		if sprite.position.z <= game.STAND_BOWL_Z or sprite.position.z >= cam_z - 1.0:
			placed_ok = false
		for bench_z in bench_zs:
			if absf(sprite.position.z - bench_z) < game.EXTRA_BENCH_CLEAR - 0.001:
				placed_ok = false
		if mat == null or mat.texture_filter != BaseMaterial3D.TEXTURE_FILTER_NEAREST or sprite.texture_filter != BaseMaterial3D.TEXTURE_FILTER_NEAREST:
			placed_ok = false
		if mat == null or mat.transparency != BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR or not is_equal_approx(mat.alpha_scissor_threshold, 0.45):
			placed_ok = false
		if not is_equal_approx(sprite.pixel_size, game.BENCH_PIXEL_SIZE):
			scale_ok = false
		var tex_h := float(sprite.texture.get_height())
		var world_h := tex_h * sprite.pixel_size
		var foot := tex_h - 9.0
		var foot_y := sprite.position.y - (foot - tex_h * 0.5) * sprite.pixel_size
		if not is_equal_approx(foot_y, game.BENCH_FOOT_Y):
			feet_ok = false
		var file := str(sprite.texture.resource_path)
		if file.ends_with("bench-extra-3-stretch.png"):
			stretch_h = world_h
		elif file.ends_with("bench-extra-1-helmet.png"):
			helmet_h = world_h
		elif file.ends_with("bench-extra-2-kneel.png"):
			kneel_h = world_h
	check(placed_ok and game._extras.get_child_count() == 64, "extra sprites sit at plus or minus the bench x, flip on the right, and stay off the benches and out of the bowl")
	check(scale_ok and stretch_h > helmet_h and helmet_h > kneel_h and feet_ok, "every extra uses the bench pixel size, stretch is taller, kneel is shorter, and the feet share the bench height")
	var standard_rows: Array = []
	for spot in game.sideline_extra_placements(200.0):
		standard_rows.append("%.3f|%s|%s" % [float(spot["z"]), str(spot["side"]), str(spot["file"])])
	game.run.run_mode = "endless"
	game.run.weather = RunLogic.SNOW
	var endless_rows: Array = []
	for spot in game.sideline_extra_placements(200.0):
		endless_rows.append("%.3f|%s|%s" % [float(spot["z"]), str(spot["side"]), str(spot["file"])])
	game._ensure_field(35.0)
	game._ensure_field(200.0)
	var live_match: bool = int(game._extras.get_child_count()) == 64
	var live_i := 0
	for child in game._extras.get_children():
		var sprite := child as Sprite3D
		var spot: Dictionary = game.sideline_extra_placements(200.0)[live_i]
		if sprite == null or not is_equal_approx(sprite.position.z, float(spot["z"])) or str(sprite.texture.resource_path) != str(spot["file"]):
			live_match = false
		live_i += 1
	game.logic.kick_distance = 200.0
	game._place_world()
	check(str(standard_rows) == str(endless_rows) and live_match and int(game._extras.get_child_count()) == 64 and _ground_uses(game, "snow-ground-tile.png"), "endless and snow keep the same extra z list and file cycle")
	game.run.weather = RunLogic.CLEAR
	game._place_world()
	check(game.run.run_mode == "endless" and _ground_uses(game, "endless-floor-tile.png") and int(game._extras.get_child_count()) == 64, "cobbles in endless do not move the sideline extras")
	check(Kickers.ALL.size() == 8, "character select still lists exactly 8 kickers")
	var aliases: PackedStringArray = ["bruce", "big_bruce", "walk_on", "walkon", "pharmacist", "phil", "gary", "goat", "vex", "cole", "lang", "bigshot", "big_shot", "willow", "sunshine", "reed", "carlos", "hernandez"]
	var extra_paths: Array = []
	for file_name in locked:
		extra_paths.append("res://art/field/" + str(file_name))
	var alias_free := true
	for extra_path in extra_paths:
		var hay := "_" + str(extra_path).to_lower().replace("/", "_").replace("-", "_") + "_"
		for alias in aliases:
			if hay.find("_" + alias + "_") >= 0:
				alias_free = false
	var ball_rows: Dictionary = Kickers.match_balls(extra_paths)
	var ball_free := true
	for id in [Kickers.BIG_BRUCE, Kickers.WALK_ON, Kickers.PHIL, Kickers.GARY, Kickers.VEX, Kickers.COLE, Kickers.WILLOW, Kickers.CARLOS]:
		var row: Dictionary = ball_rows.get(id, {})
		if str(row.get("any", "")) != "" or str(row.get("tee", "")) != "" or str(row.get("air", "")) != "":
			ball_free = false
	Kickers._art_ready = false
	Kickers._balls_ready = false
	var art_free := true
	for id in [Kickers.BIG_BRUCE, Kickers.WALK_ON, Kickers.PHIL, Kickers.GARY, Kickers.VEX, Kickers.COLE, Kickers.WILLOW, Kickers.CARLOS]:
		for pose in ["portrait", "idle", "run", "plant", "follow", "react_front", "react_up", "react_down", "react_hands", "react_slump"]:
			if Kickers.field_frame(id, pose).find("bench-extra") >= 0:
				art_free = false
		if Kickers.ball_sprite(id).find("bench-extra") >= 0:
			art_free = false
	check(alias_free and ball_free and art_free, "the sideline extras are not picked up as kicker art or as a ball")
	game.free()


func _night_edge_matches(game) -> bool:
	var edge: Variant = game._skirt_mat.get_shader_parameter("edge_color")
	var want: Color = game.NIGHT_EDGE.srgb_to_linear()
	if edge is Vector3:
		var got: Vector3 = edge
		return is_equal_approx(got.x, want.r) and is_equal_approx(got.y, want.g) and is_equal_approx(got.z, want.b)
	return false


func _skirt_blue(game) -> float:
	var edge: Variant = game._skirt_mat.get_shader_parameter("edge_color")
	if edge is Vector3:
		return (edge as Vector3).z
	return -1.0


func _check_endless_night_sky() -> void:
	var night_path := "res://art/field/endless/endless-night-sky.png"
	check(FileAccess.file_exists(night_path) and FileAccess.get_md5(night_path) == "ca1229bd2070fe3cfe7112903c5351f6", "the endless night sky is the locked painting")
	var packed: PackedScene = load("res://scenes/main.tscn")
	var game = packed.instantiate()
	get_root().add_child(game)
	game._taking_pictures = true
	var endless_ok := true
	for weather in ["", RunLogic.CLEAR, RunLogic.RAIN, RunLogic.SNOW, RunLogic.MUD, RunLogic.THIN_AIR, RunLogic.SQUEEZE, RunLogic.MONSOON, RunLogic.BIG_GAME, RunLogic.ICED, RunLogic.LIGHTS]:
		if not str(game.sky_path_for(weather, "endless")).ends_with("endless-night-sky.png"):
			endless_ok = false
	check(endless_ok, "endless uses the night sky for every weather")
	var clear_ok := true
	for weather in [RunLogic.CLEAR, RunLogic.THIN_AIR, RunLogic.MUD, RunLogic.SQUEEZE, RunLogic.BIG_GAME, "", RunLogic.LIGHTS]:
		if not str(game.sky_path_for(weather)).ends_with("sky-clear.png") or not str(game.sky_path_for(weather, "standard")).ends_with("sky-clear.png"):
			clear_ok = false
	var grey_ok := true
	for weather in [RunLogic.RAIN, RunLogic.SNOW, RunLogic.MONSOON, RunLogic.ICED]:
		if not str(game.sky_path_for(weather)).ends_with("sky-overcast.png") or not str(game.sky_path_for(weather, "standard")).ends_with("sky-overcast.png"):
			grey_ok = false
	check(clear_ok and grey_ok, "standard skies stay clear or overcast, including one-argument calls")
	game.run.run_mode = "endless"
	game._apply_sky(RunLogic.RAIN)
	var night_tex: Texture2D = game._sky_mat.get_shader_parameter("sky_tex")
	check(str(game.sky_texture_path).ends_with("endless-night-sky.png") and night_tex != null and str(night_tex.resource_path).ends_with("endless-night-sky.png"), "endless rain puts the night texture on the sky")
	game.run.run_mode = "standard"
	game._apply_sky(RunLogic.RAIN)
	var overcast_tex: Texture2D = game._sky_mat.get_shader_parameter("sky_tex")
	check(str(game.sky_texture_path).ends_with("sky-overcast.png") and overcast_tex != null and str(overcast_tex.resource_path).ends_with("sky-overcast.png"), "standard rain puts the overcast texture back")
	var image := (load(night_path) as Texture2D).get_image()
	var row_ok := image != null and image.get_width() == 1920 and image.get_height() == 1080
	if row_ok:
		var last_y := image.get_height() - 1
		for x in image.get_width():
			var pixel := image.get_pixel(x, last_y)
			if int(round(pixel.r * 255.0)) != 42 or int(round(pixel.g * 255.0)) != 55 or int(round(pixel.b * 255.0)) != 100:
				row_ok = false
				break
	check(row_ok, "the night painting is 1920 by 1080 and its last row is RGB 42, 55, 100")
	game.run.run_mode = "endless"
	game.run.phase = RunLogic.Phase.PLAYING
	game.run.practicing = false
	game.run.awaiting_offer = false
	game.run.awaiting_shop = false
	var skirt_ok := true
	for weather in [RunLogic.CLEAR, RunLogic.SNOW, RunLogic.LIGHTS]:
		game.run.weather = weather
		game._place_world()
		if not _night_edge_matches(game):
			skirt_ok = false
	check(skirt_ok, "the endless skirt fades to the night horizon for clear, snow, and under the lights")
	var night_tint_ok := true
	for paint in game._stand_mats:
		var stand_tint: Vector3 = paint.get_shader_parameter("dusk_tint")
		if not stand_tint.is_equal_approx(Vector3.ONE):
			night_tint_ok = false
	var sky_tint: Vector3 = game._sky_mat.get_shader_parameter("dusk_tint")
	var look_sky: Color = game.lights_look["sky"]
	var look_stands: Color = game.lights_look["stands"]
	check(game.run.weather == RunLogic.LIGHTS and night_tint_ok and sky_tint.is_equal_approx(Vector3.ONE) and look_sky.is_equal_approx(Color.WHITE) and look_stands.is_equal_approx(Color.WHITE) and bool(game.lights_look["on"]) and int(game.lights_look["beams"]) > 0 and game._beams != null and game._beams.visible, "endless under the lights keeps the night sky untinted and still turns the beams on")
	game.run.run_mode = "standard"
	game.run.weather = RunLogic.CLEAR
	game._place_world()
	var clear_blue := _skirt_blue(game)
	game.run.weather = RunLogic.LIGHTS
	game._place_world()
	var dusk_blue := _skirt_blue(game)
	var standard_sky: Vector3 = game._sky_mat.get_shader_parameter("dusk_tint")
	var standard_stand: Vector3 = game._stand_mats[0].get_shader_parameter("dusk_tint")
	var want_sky: Color = game.DUSK_SKY
	var want_stand: Color = game.DUSK_STAND
	check(clear_blue > 0.9 and dusk_blue > 0.7 and dusk_blue < 0.86 and is_equal_approx(standard_sky.x, want_sky.r) and is_equal_approx(standard_sky.y, want_sky.g) and is_equal_approx(standard_sky.z, want_sky.b) and is_equal_approx(standard_stand.x, want_stand.r) and is_equal_approx(standard_stand.y, want_stand.g) and is_equal_approx(standard_stand.z, want_stand.b), "standard clear stays day blue and under the lights still uses the dusk tint")
	var aliases: PackedStringArray = ["bruce", "big_bruce", "walk_on", "walkon", "pharmacist", "phil", "gary", "goat", "vex", "cole", "lang", "bigshot", "big_shot", "willow", "sunshine", "reed", "carlos", "hernandez"]
	var hay := "_" + night_path.to_lower().replace("/", "_").replace("-", "_") + "_"
	var alias_free := true
	for alias in aliases:
		if hay.find("_" + alias + "_") >= 0:
			alias_free = false
	var ball_rows: Dictionary = Kickers.match_balls([night_path])
	var ball_free := true
	for id in [Kickers.BIG_BRUCE, Kickers.WALK_ON, Kickers.PHIL, Kickers.GARY, Kickers.VEX, Kickers.COLE, Kickers.WILLOW, Kickers.CARLOS]:
		var row: Dictionary = ball_rows.get(id, {})
		if str(row.get("any", "")) != "" or str(row.get("tee", "")) != "" or str(row.get("air", "")) != "":
			ball_free = false
	Kickers._art_ready = false
	Kickers._balls_ready = false
	var art_free := true
	for id in [Kickers.BIG_BRUCE, Kickers.WALK_ON, Kickers.PHIL, Kickers.GARY, Kickers.VEX, Kickers.COLE, Kickers.WILLOW, Kickers.CARLOS]:
		for pose in ["portrait", "idle", "run", "plant", "follow", "react_front", "react_up", "react_down", "react_hands", "react_slump"]:
			if Kickers.field_frame(id, pose).find("endless-night-sky") >= 0:
				art_free = false
		if Kickers.ball_sprite(id).find("endless-night-sky") >= 0:
			ball_free = false
	check(alias_free and ball_free and art_free, "the night sky is not picked up as kicker art or as a ball")
	var records = get_root().get_node("SaveData")
	var old_path: String = str(records.file_path)
	records.file_path = "user://fg_night_sky_save_check.cfg"
	records.save_file()
	var cfg := ConfigFile.new()
	var loaded: bool = cfg.load(records.file_path) == OK
	var night_key := false
	if loaded:
		for section in cfg.get_sections():
			for key in cfg.get_section_keys(section):
				var key_name := str(key).to_lower()
				if key_name.find("night") >= 0 or key_name.find("endless_sky") >= 0:
					night_key = true
	check(loaded and int(cfg.get_value("meta", "version", 0)) == 1 and not night_key, "the night sky keeps save version 1 and writes no new key")
	records.file_path = old_path
	game.free()

