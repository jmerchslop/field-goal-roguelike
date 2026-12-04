class_name KickLogic
extends RefCounted

# The rules of one kick, with no drawing.
# main.gd reads these variables and paints them.

enum Phase { AIMING, POWER, ACCURACY, FLIGHT, RESULT }

# The approach animation reads these. They do not change when the ball leaves.
const APPROACH_AT := 40.0
const PLANT_BEAT := 0.08
const EARLY_RUSH_SEC := 0.25
const RUN_TO_GATHER_SEC := 0.35
# Yards behind the plant spot. A literal 5 puts the kicker under the fixed camera
# (the camera is only 6.4 yards behind the tee) and the sprite falls off the bottom.
# 2.2 is as far back as the standing pose still shows the jersey.
const START_BEHIND := 2.2
const GATHER_SHORT := 1.0
const PLANT_Z := 1.15
# The run portion of a compressed approach. The last 0.08s is the plant sprite.
const EARLY_RUN_SEC := 0.17

# AIMING   - Left / Right swings the arrow. The needle rests at MAX. Space starts the meter.
# POWER    - A short flick to the POWER label, then a sweep back toward MAX. Space locks P.
#            Reaching MAX with no Space #2 shanks. Space on that same step locks P=100.
#            Space does nothing during the flick.
# ACCURACY - The needle keeps going to MAX if it is not there, then sweeps the right arc.
#            e is read only on that arc: +15 just after MAX, 0 at the center, -15 at the end.
#            Space locks e once the needle is on the right half. Finishing the arc locks e=-15.
# FLIGHT   - The ball is in the air. Space does nothing.
# RESULT   - The words are on screen. Space on this object sets up the same kick again.
#            The run (main.gd) does not use that. It moves on to the next kick.

var phase: Phase = Phase.AIMING
var aim_degrees := 0.0
var needle := 0.0
# Live needle, in screen degrees. 180 is POWER, 90 is MAX, 0 is the ACCURACY label.
var needle_angle := MeterGauge.MAX_ANGLE
var windup_left := 0.0
# Orange fill. It follows the sweep, then freezes at the locked power.
var fill_power := 0.0
var power := 0.0
var accuracy_error := 0.0
var kick_distance := KickConstants.KICK_DISTANCE_YARDS
# Sideways start, in yards. Negative is screen-left. Center spots stay at 0.
# The aim arrow still starts straight up the field, not pointed at the posts.
var start_lateral_yards := 0.0

var final_angle_degrees := 0.0
var max_range := 0.0
var offset_yards := 0.0
var result_text := ""
var perfect := false
var bank_shot := false
var insured := false
var lucky_save := false
var luck := 0
var luck_doink_rolls := 0
var insurance_ready := false
var reached_uprights := false
# Saved wind for this kick. 0° blows toward the uprights. Positive crosswind pushes right.
var wind_speed := 0
var wind_direction := 0.0
var drift_yards := 0.0
# Weather for this kick. The run copies these in. They do not change the scoring rules except where Prompt 5 says so.
var rain_faster := false
var snow_range := false
var mud_power := false
var thin_air_weather := false
var post_half_gap := KickConstants.POST_HALF_GAP_YARDS
# Moving Posts fills the make or miss when the ball reaches the goal line.
var hold_result := false
# A paid OVERPOWER lock. Carlos's band lock stays false.
var overpower_paid := false
var overpower_hold := 0.0
# Practice Swing shows the band and does not pay or shrink.
var practice_swing := false
# Juice only. It does not stall the needle.
var meter_popup := ""
var meter_popup_age := 0.0
# The smooth power needle. Mud draws a jitter on top and does not add it back in.
var power_true := 0.0
var heavy_ball := false
var howling_wind := false
var shaky := false
var angle_scale := 1.0
var rain_scale := 1.2
var snow_penalty := 4.0
var mud_span := 3.0
var aim_base := 0.0
var flight_elapsed := 0.0
var flight_duration := 0.0
var travel_yards := 0.0
# Visual flight only. travel_yards stays the true carry.
var flight_tier := ""
var clear_margin := 0.0
var shown_travel_yards := 0.0
# True when the power sweep reached MAX with no Space #2. Not a power lock.
var shanked := false
var ring_active := false
var ring_center := 0.0
var inner_ring_x := 0.0
var inner_ring_radius := KickConstants.INNER_RING_RADIUS
var inner_ring_armed := false
var inner_ring_hit := false
var inner_post_center := 0.0
var post_center := 0.0

# Where the ball is right now. Height is 0 on the ground and 1 at mid-flight.
var ball_forward_yards := 0.0
var ball_lateral_yards := 0.0
var ball_height := 0.0

# Upgrades change these. Defaults match the constants, so an untouched kick plays the same.
var stats := KickerStats.new()

var _rng := RandomNumberGenerator.new()
var _luck_rng := RandomNumberGenerator.new()


func _init() -> void:
	_rng.randomize()
	_luck_rng.randomize()


# Tests pass a seed so the red-tip wobble can be replayed.
func set_seed(seed_value: int) -> void:
	_rng.seed = seed_value
	_luck_rng.seed = seed_value + 6007


# direction is -1 for left, +1 for right, and 0 to hold still.
func aim(direction: float, delta: float) -> void:
	if phase != Phase.AIMING:
		return
	var cap := aim_cap_degrees()
	aim_base += direction * KickConstants.AIM_SPEED_DEG_PER_SEC * delta
	aim_base = clampf(aim_base, -cap, cap)
	aim_degrees = aim_base


func press_space() -> void:
	if phase == Phase.AIMING:
		phase = Phase.POWER
		needle = 0.0
		power_true = 0.0
		fill_power = 0.0
		needle_angle = MeterGauge.MAX_ANGLE
		windup_left = MeterGauge.WINDUP_SEC
	elif phase == Phase.POWER:
		# The flick down to POWER is not a lockable power value.
		# A press on MAX is P=100. A press in the band is OVERPOWER. The end is still a lock.
		if windup_left <= 0.0000001:
			var locked := needle if mud_power else MeterGauge.power_from_angle_raw(needle_angle)
			_lock_power(locked)
	elif phase == Phase.ACCURACY:
		# Leftover travel on the left arc is not an accuracy reading.
		if needle_angle <= MeterGauge.MAX_ANGLE + 0.0001:
			_lock_accuracy(MeterGauge.error_from_angle(needle_angle))
	elif phase == Phase.RESULT:
		reset_kick()
	# A press during the run-up or the flight does nothing.
	_update_ball()


func advance(delta: float) -> void:
	if delta <= 0.0:
		return
	_tick_meter_popup(delta)
	var left := delta
	var guard := 0
	while left > 0.0000001 and guard < 6:
		guard += 1
		if phase == Phase.POWER:
			left = _advance_power(left)
		elif phase == Phase.ACCURACY:
			left = _advance_accuracy(left)
		elif phase == Phase.FLIGHT:
			var remain := flight_duration - flight_elapsed
			var fly := minf(left, maxf(remain, 0.0))
			flight_elapsed += fly
			if flight_elapsed >= flight_duration - 0.0000001:
				flight_elapsed = flight_duration
				phase = Phase.RESULT
			left = 0.0
		else:
			left = 0.0
	_update_ball()


# Seconds from the current needle to an accuracy error on the right arc.
# Leftover left-side travel uses the power-phase angular speed. The right arc uses
# the accuracy-phase speed. Neither side eases.
func seconds_until_error(target_error: float) -> float:
	var target := MeterGauge.angle_from_error(target_error)
	var time := 0.0
	var angle := needle_angle
	if phase == Phase.POWER and windup_left > 0.0:
		time += windup_left
		angle = MeterGauge.POWER_ANGLE
	if angle > MeterGauge.MAX_ANGLE + 0.0001:
		var omega := _power_omega()
		time += (angle - MeterGauge.MAX_ANGLE) / omega
		angle = MeterGauge.MAX_ANGLE
	if angle > target + 0.0001:
		time += (angle - target) / _accuracy_omega()
	return time


func reset_kick() -> void:
	var distance := kick_distance
	var lateral := start_lateral_yards
	var saved_speed := wind_speed
	var saved_direction := wind_direction
	var keep_insurance := insurance_ready
	var keep_rain := rain_faster
	var keep_snow := snow_range
	var keep_mud := mud_power
	var keep_thin := thin_air_weather
	var keep_gap := post_half_gap
	var keep_heavy := heavy_ball
	var keep_howl := howling_wind
	var keep_shaky := shaky
	var keep_angle := angle_scale
	var keep_rain_scale := rain_scale
	var keep_snow_pen := snow_penalty
	var keep_mud_span := mud_span
	phase = Phase.AIMING
	overpower_paid = false
	overpower_hold = 0.0
	meter_popup = ""
	meter_popup_age = 0.0
	aim_degrees = 0.0
	needle = 0.0
	needle_angle = MeterGauge.MAX_ANGLE
	windup_left = 0.0
	fill_power = 0.0
	power = 0.0
	accuracy_error = 0.0
	final_angle_degrees = 0.0
	max_range = 0.0
	offset_yards = 0.0
	result_text = ""
	ring_active = false
	ring_center = 0.0
	inner_ring_hit = false
	inner_ring_armed = false
	post_center = 0.0
	perfect = false
	bank_shot = false
	insured = false
	lucky_save = false
	reached_uprights = false
	drift_yards = 0.0
	flight_elapsed = 0.0
	flight_duration = 0.0
	shanked = false
	travel_yards = 0.0
	flight_tier = ""
	clear_margin = 0.0
	shown_travel_yards = 0.0
	ball_forward_yards = 0.0
	ball_lateral_yards = lateral
	ball_height = 0.0
	kick_distance = distance
	start_lateral_yards = lateral
	wind_speed = saved_speed
	wind_direction = saved_direction
	insurance_ready = keep_insurance
	rain_faster = keep_rain
	snow_range = keep_snow
	mud_power = keep_mud
	thin_air_weather = keep_thin
	post_half_gap = keep_gap
	heavy_ball = keep_heavy
	howling_wind = keep_howl
	shaky = keep_shaky
	angle_scale = keep_angle
	rain_scale = keep_rain_scale
	snow_penalty = keep_snow_pen
	mud_span = keep_mud_span
	power_true = 0.0
	aim_base = 0.0


func detail_line() -> String:
	# Shown after the kick so the range math can be checked against the flight.
	# A shank is not a power lock, so the line does not print P = 100.
	if shanked:
		return "SHANK, full power, max range = %s yd, kick = %s yd, result = %s" % [
			format_number(max_range),
			format_number(kick_distance),
			result_text,
		]
	return "P = %s, max range = %s yd, kick = %s yd, result = %s" % [
		format_number(power),
		format_number(max_range),
		format_number(kick_distance),
		result_text,
	]


# --- Pure math. The meter and the tests both call these. ----------------------

static func accuracy_with_red_tip(power_value: float, needle_value: float, _rng: RandomNumberGenerator, _tip_start: float = KickConstants.RED_TIP_START, _noise: float = 5.0) -> float:
	# The hidden wobble is gone. A 95–100 lock keeps the pressed error.
	return needle_value


static func is_perfect(accuracy_error_value: float) -> bool:
	return absf(accuracy_error_value) <= KickConstants.PERFECT_BAND


static func hook_degrees(accuracy_error_value: float) -> float:
	# Inside the perfect band the hook is wiped out, even though e × 0.35 is not zero.
	if is_perfect(accuracy_error_value):
		return 0.0
	# Positive e hooks left, and left is negative.
	return -accuracy_error_value * KickConstants.ACCURACY_DEG_PER_ERROR


static func final_angle(aim: float, accuracy_error_value: float) -> float:
	return aim + hook_degrees(accuracy_error_value)


static func range_yards(power_value: float) -> float:
	return KickConstants.RANGE_BASE_YARDS + KickConstants.RANGE_PER_POWER * power_value


# Positive crosswind pushes the ball right. Positive head/tail is a tailwind.
static func crosswind_mph(speed: float, direction_degrees: float) -> float:
	return speed * sin(deg_to_rad(direction_degrees))


static func head_tail_mph(speed: float, direction_degrees: float) -> float:
	return speed * cos(deg_to_rad(direction_degrees))


# Yards of sideways drift at the uprights, after resist upgrades and the ball.
static func drift_at_uprights(speed: float, direction_degrees: float, distance_yards: float, low_drive: int, wind_breaker: int, ball_type: String) -> float:
	var resist := pow(0.65, float(low_drive)) * pow(0.8, float(wind_breaker))
	if ball_type == "farm_ball":
		resist *= 1.10
	return crosswind_mph(speed, direction_degrees) * 0.0065 * distance_yards * resist


# Tailwind adds range. Headwind subtracts. Low Drive shrinks it. Thin Air boosts only a tailwind.
static func wind_range_delta(speed: float, direction_degrees: float, low_drive: int, thin_air: bool) -> float:
	var change := head_tail_mph(speed, direction_degrees) * 0.22
	change *= pow(0.65, float(low_drive))
	if thin_air and change > 0.0:
		change *= 1.5
	return change


# RW1 moves the old path two ranks later. I–III stay at 0. IV is the old II (40).
# VIII is the old VI (100). A rank-3 shift would miss that table.
static func path_percent_for_rank(rank: int) -> float:
	if rank < 4:
		return 0.0
	return 40.0 + 15.0 * float(mini(rank, 8) - 4)


static func visor_resistance(rank: int) -> float:
	if rank <= 0:
		return 0.0
	var table: Array[float] = [0.10, 0.15, 0.20, 0.22, 0.24, 0.25, 0.27, 0.29, 0.31, 0.33, 0.35, 0.37]
	return table[mini(rank, 12) - 1]


static func heavy_penalty(distance: float) -> float:
	return maxf(2.0, distance * 0.02)


# The same line the ball is drawn on. At the posts, the wind term is the full drift.
static func path_lateral(start_lateral: float, forward: float, angle_degrees: float, distance_yards: float, drift: float) -> float:
	var along := 0.0
	if distance_yards > 0.0:
		along = forward / distance_yards
	return start_lateral + forward * tan(deg_to_rad(angle_degrees)) + drift * along * along


# End of the aiming preview: the first 40% of the kick, perfect accuracy, with the wind curve.
# Yards behind the tee for the approach puppet.
# idle: standing behind the plant spot, a little left of the tee.
# run: toward a gather point 1 yard short of the plant, then wait.
# plant: the last step into the plant spot.
# early: the whole approach is squeezed into about 0.25 seconds.
static func approach_z(pose: String, run_time: float, swing_time: float, early: bool, from_z: float = -1.0) -> float:
	var plant := PLANT_Z
	var start := plant + START_BEHIND
	var gather := plant + GATHER_SHORT
	var origin := start if from_z < 0.0 else from_z
	if pose == "idle":
		return start
	if pose == "run" and early:
		return lerpf(origin, plant, clampf(swing_time / EARLY_RUN_SEC, 0.0, 1.0))
	if pose == "run":
		return lerpf(start, gather, clampf(run_time / RUN_TO_GATHER_SEC, 0.0, 1.0))
	if pose == "plant" and not early:
		var held := lerpf(start, gather, clampf(run_time / RUN_TO_GATHER_SEC, 0.0, 1.0))
		return lerpf(held, plant, clampf(swing_time / PLANT_BEAT, 0.0, 1.0))
	return plant


# Shanky Cleats and Howling Wind are read by the kick. The run turns them on.
func sway(time: float) -> void:
	var cap := aim_cap_degrees()
	if phase == Phase.AIMING:
		aim_base = clampf(aim_base, -cap, cap)
	if shaky and phase == Phase.AIMING:
		aim_degrees = clampf(aim_base + sin(time * 1.6) * 3.0, -cap, cap)
	else:
		aim_degrees = aim_base


# Rounded mph after Howling Wind's ×1.5. This is the number the visor shows.
func effective_wind_mph() -> int:
	var speed := float(wind_speed)
	if howling_wind:
		speed *= 1.5
	return int(round(speed))


static func ribbon_band(mph: int) -> String:
	if mph <= 0:
		return "still"
	if mph <= 7:
		return "light"
	if mph <= 15:
		return "medium"
	return "heavy"


static func ribbon_lean_degrees(band: String) -> float:
	if band == "light":
		return 18.0
	if band == "medium":
		return 42.0
	if band == "heavy":
		return 75.0
	return 0.0


# Horizontal direction the wind is blowing. 0° is toward the posts.
static func ribbon_blow(direction_degrees: float) -> Vector3:
	var radians := deg_to_rad(direction_degrees)
	return Vector3(sin(radians), 0.0, -cos(radians))


# Smallest cap at or above ±12° that lets a good-band-edge lock, aimed fully
# into the wind, still split the posts when the kick has the range.
func aim_cap_degrees() -> float:
	var powered := power_for_range(100.0, stats.power_floor)
	var plan := carry_plan(powered, 0.0)
	if float(plan["travel"]) + 0.001 < kick_distance:
		return absf(KickConstants.AIM_MAX_DEG)
	var drift := float(plan["drift"])
	var push := drift
	if absf(push) < 0.0001:
		push = start_lateral_yards
	if absf(push) < 0.0001:
		return absf(KickConstants.AIM_MAX_DEG)
	var edge := -stats.good_band if push > 0.0 else stats.good_band
	var hook := _good_edge_hook(edge)
	# Aim that centers the ball against this drift and the unhelpful hook.
	# The player can stop short of the cap, so a light wind stays at ±12.
	var ratio := (post_center - start_lateral_yards - drift) / maxf(kick_distance, 0.01)
	var needed := rad_to_deg(atan(ratio)) - hook
	return maxf(absf(KickConstants.AIM_MAX_DEG), absf(needed))


func _good_edge_hook(error_value: float) -> float:
	var error := error_value
	if stats.numero_dos:
		error = 0.0
	if stats.omega and absf(error) <= stats.good_band:
		error = 0.0
	if stats.good_as_gold and absf(error_value) <= stats.good_band:
		error = 0.0
	if absf(error) <= stats.perfect_band:
		return 0.0
	return -error * KickConstants.ACCURACY_DEG_PER_ERROR * angle_scale


static func preview_forward(distance_yards: float) -> float:
	return distance_yards * 0.4


static func offset_yards_at_uprights(distance_yards: float, angle_degrees: float, start_lateral: float = 0.0) -> float:
	# Where the ball crosses the uprights' line. Negative is left of the posts.
	# start_lateral is the spot (hash / wide). Aim is measured from straight upfield.
	return start_lateral + distance_yards * tan(deg_to_rad(angle_degrees))


static func flight_time_seconds(distance_yards: float) -> float:
	return KickConstants.FLIGHT_TIME_BASE_SEC + KickConstants.FLIGHT_TIME_PER_YARD * distance_yards


# Visual flight for a make that is not a bank and not waiting on moving posts.
# "" keeps today's drawn distance and today's flight time.
static func flight_look(margin: float, kick_distance: float, travel: float, duration: float, made: bool) -> Dictionary:
	var tier := ""
	if made:
		if margin < KickConstants.FLIGHT_BARELY_UNDER_YARDS:
			tier = "BARELY"
		elif margin <= KickConstants.FLIGHT_SOARS_OVER_YARDS:
			tier = "STANDARD"
		else:
			tier = "SOARS"
	var shown := travel
	var time := duration
	if tier == "BARELY":
		shown = kick_distance + KickConstants.FLIGHT_BARELY_PAST_YARDS
		time = flight_time_seconds(shown)
	elif tier == "SOARS":
		shown = kick_distance + KickConstants.FLIGHT_SOAR_PAST_YARDS
		var t12 := flight_time_seconds(kick_distance + KickConstants.FLIGHT_SOARS_OVER_YARDS)
		time = minf(KickConstants.FLIGHT_SOAR_TIME_MULT * t12, t12 + KickConstants.FLIGHT_SOAR_EXTRA_SEC_MAX)
	return {"tier": tier, "shown": shown, "duration": time}


static func drawn_arc_height(forward: float, kick_distance: float, shown_travel: float, reached: bool, tier: String) -> float:
	var travel := maxf(shown_travel, 0.001)
	var dist := maxf(kick_distance, 0.001)
	if not reached:
		var u := clampf(forward / travel, 0.0, 1.0)
		return sin(PI * u) * KickConstants.FLIGHT_STANDARD_POST_HEIGHT
	if tier == "SOARS":
		return sin(clampf(forward / travel, 0.0, 1.0) * PI * 0.5) * KickConstants.FLIGHT_SOAR_TOP_HEIGHT
	var post_h := KickConstants.FLIGHT_STANDARD_POST_HEIGHT
	if tier == "BARELY":
		post_h = KickConstants.FLIGHT_BARELY_POST_HEIGHT
	var peak := dist if reached else travel
	if forward <= peak:
		return sin(clampf(forward / maxf(peak, 0.001), 0.0, 1.0) * PI * 0.5) * post_h
	var rest := maxf(travel - peak, 0.001)
	return (1.0 - clampf((forward - peak) / rest, 0.0, 1.0)) * post_h


func _assign_flight_look() -> void:
	clear_margin = max_range - kick_distance
	var made := result_text == "GOOD" and not bank_shot and not hold_result
	var look := flight_look(clear_margin, kick_distance, travel_yards, flight_duration, made)
	flight_tier = str(look["tier"])
	shown_travel_yards = float(look["shown"])
	flight_duration = float(look["duration"])
	if flight_tier != "":
		print("FLIGHT %s margin %.1f yd shown %.1f yd %.2fs" % [flight_tier, clear_margin, shown_travel_yards, flight_duration])


static func classify(max_range_yards: float, distance_yards: float, offset: float) -> String:
	# The ball has to reach the posts. A perfect aim that falls short is still SHORT.
	return str(judge(max_range_yards, distance_yards, offset, "standard")["text"])


# reached is true only when the ball's path gets to the uprights' plane.
# A doink stays a doink. Farm Strength does not turn it into a make.
func score_at_posts(center: float, half: float) -> void:
	# center and half come from the upright nodes at the goal-line crossing.
	# A wall hit is already the miss. The posts do not get another say.
	if result_text == "WALL":
		return
	if not reached_uprights:
		return
	var judged := judge(max_range, kick_distance, offset_yards - center, stats.ball_type, half)
	_apply_arrival(judged, center, half)


func _apply_arrival(judged: Dictionary, _center: float, _half: float) -> void:
	result_text = str(judged["text"])
	bank_shot = bool(judged["bank"])
	insured = false
	lucky_save = false
	if result_text == "DOINK" and luck > 0:
		var roll := _luck_rng.randf()
		var need := float(luck) * float(KickConstants.LUCK_DOINK_PCT) / 100.0
		var hit := roll < need
		luck_doink_rolls += 1
		print("LUCK doink roll %.3f vs %.3f luck %d -> %s" % [roll, need, luck, "LUCKY" if hit else "MISS"])
		if hit:
			result_text = "GOOD"
			lucky_save = true
			perfect = false
	if result_text == "DOINK" and insurance_ready:
		result_text = "GOOD"
		insured = true
		insurance_ready = false
	if ring_active and not shanked and reached_uprights and (result_text == "WIDE LEFT" or result_text == "WIDE RIGHT"):
		if absf(offset_yards - ring_center) <= 1.5:
			result_text = "BONUS RING"
	note_inner_ring(_center)


func note_inner_ring(post_center: float) -> void:
	inner_post_center = post_center
	if not inner_ring_armed:
		inner_ring_hit = false
		return
	var rel := offset_yards - post_center
	inner_ring_hit = result_text == "GOOD" and not bank_shot and not insured and not lucky_save and absf(rel - inner_ring_x) <= inner_ring_radius


static func judge(max_range_yards: float, distance_yards: float, offset: float, _ball_type: String, half_gap: float = -1.0) -> Dictionary:
	if max_range_yards < distance_yards:
		return {"text": "SHORT", "bank": false, "reached": false}
	var gap := KickConstants.POST_HALF_GAP_YARDS if half_gap < 0.0 else half_gap
	var text := _result_at_plane(offset, gap)
	return {"text": text, "bank": false, "reached": true}


static func power_for_range(locked_power: float, floor_value: float) -> float:
	if floor_value > 0.0 and locked_power < floor_value:
		return floor_value
	return locked_power


# World yards from the tee to the goal line. 1 unit = 1 yard, through 1000.
# An older view squeezed everything past 75 into a couple of extra yards.
# That made a 200-yard kick look like a 75. The rules still use real yards.
static func visual_span(real_yards: float) -> float:
	return maxf(real_yards, 0.0)


static func _result_at_plane(offset: float, half_gap: float = KickConstants.POST_HALF_GAP_YARDS) -> String:
	var from_the_post := absf(absf(offset) - half_gap)
	if from_the_post <= KickConstants.DOINK_BAND_YARDS:
		return "DOINK"
	if absf(offset) > half_gap:
		if offset < 0.0:
			return "WIDE LEFT"
		return "WIDE RIGHT"
	return "GOOD"


static func format_detail(power_value: float, accuracy_error_value: float, angle: float) -> String:
	return "P = %s, e = %s, angle = %s°" % [
		format_number(power_value),
		format_signed(accuracy_error_value),
		format_angle(angle),
	]


static func format_number(value: float) -> String:
	if absf(value - roundf(value)) < 0.001:
		return str(int(roundf(value)))
	var tenths := int(roundf(absf(round_tenth(value)) * 10.0))
	return "%d.%d" % [int(tenths / 10), tenths % 10]


static func format_signed(value: float) -> String:
	if absf(value) < 0.001:
		return "0"
	var body := format_number(absf(value))
	if value > 0.0:
		return "+" + body
	return "-" + body


static func format_angle(value: float) -> String:
	var tenths := int(roundf(round_tenth(value) * 10.0))
	if tenths == 0:
		return "0.0"
	var sign := "+" if tenths > 0 else "-"
	tenths = absi(tenths)
	return "%s%d.%d" % [sign, int(tenths / 10), tenths % 10]


# Round half away from zero, so 1.05 becomes 1.1 and -5.25 becomes -5.3.
static func round_tenth(value: float) -> float:
	var scaled := value * 10.0
	if scaled >= 0.0:
		return floorf(scaled + 0.5 + 0.0000001) / 10.0
	return ceilf(scaled - 0.5 - 0.0000001) / 10.0


func _advance_power(delta: float) -> float:
	if windup_left > 0.0:
		var step := minf(delta, windup_left)
		windup_left -= step
		var done := 1.0 - windup_left / MeterGauge.WINDUP_SEC
		needle_angle = lerpf(MeterGauge.MAX_ANGLE, MeterGauge.POWER_ANGLE, clampf(done, 0.0, 1.0))
		needle = 0.0
		power_true = 0.0
		fill_power = 0.0
		if windup_left > 0.0000001:
			return 0.0
		needle_angle = MeterGauge.POWER_ANGLE
		return delta - step
	var omega := _power_omega()
	if omega <= 0.001:
		return 0.0
	var end_angle := _band_end_angle()
	var room := needle_angle - end_angle
	var need := room / omega
	if delta < need - 0.0000001:
		needle_angle -= omega * delta
		power_true = MeterGauge.power_from_angle_raw(needle_angle)
		needle = _shown_power(power_true)
		fill_power = power_true
		return 0.0
	# Passing the end of the band with no Space #2 is the auto-shank.
	needle_angle = end_angle
	power_true = _band_end_power()
	needle = _shown_power(power_true)
	fill_power = power_true
	_shank()
	return 0.0


func _shown_power(true_value: float) -> float:
	# Mud jitters the lockable power. The jitter is new every frame and is not kept.
	# The needle angle itself stays smooth.
	var shown := true_value
	if mud_power:
		shown += _rng.randf_range(-mud_span, mud_span)
	return clampf(shown, 0.0, _band_end_power())


func _advance_accuracy(delta: float) -> float:
	if needle_angle > MeterGauge.MAX_ANGLE + 0.0001:
		var omega := _power_omega()
		var room := needle_angle - MeterGauge.MAX_ANGLE
		var need := room / omega
		if delta < need - 0.0000001:
			needle_angle -= omega * delta
			needle = power
			return 0.0
		needle_angle = MeterGauge.MAX_ANGLE
		needle = MeterGauge.ERROR_AT_MAX
		return delta - need
	var omega_acc := _accuracy_omega()
	if omega_acc <= 0.001:
		return 0.0
	var room_acc := needle_angle - MeterGauge.ACCURACY_ANGLE
	var need_acc := room_acc / omega_acc
	if delta < need_acc - 0.0000001:
		needle_angle -= omega_acc * delta
		needle = MeterGauge.error_from_angle(needle_angle)
		return 0.0
	needle_angle = MeterGauge.ACCURACY_ANGLE
	needle = KickConstants.METER_MIN
	_lock_accuracy(KickConstants.METER_MIN)
	return 0.0


func _power_omega() -> float:
	return _needle_omega(stats.power_speed)


func _accuracy_omega() -> float:
	return _needle_omega(stats.accuracy_speed)


# Each needle uses its own speed, on the same 100 unit scale.
# The red band stays on the power needle. Rain fills only the room left under the ceiling.
# Ball speed stays outside that cap.
func _needle_omega(speed: float) -> float:
	var rain := rain_scale if rain_faster else 1.0
	var speedup := maxf(stats.needle_speedup, 1.0)
	var room := MeterGauge.NEEDLE_SPEEDUP_CEILING / speedup
	var rain_eff := minf(rain, maxf(1.0, room))
	return MeterGauge.omega_base() * (speed / KickConstants.POWER_RISE_PER_SEC) * rain_eff * stats.ball_speed_mult


# Seconds of power-phase sweep from the current needle to this power.
# Includes a wind-up that has not finished yet. Linear, no easing.
func _band_end_power() -> float:
	return KickConstants.METER_MAX + maxf(stats.overpower_width, 0.0)


func _band_end_angle() -> float:
	return MeterGauge.power_angle_raw(_band_end_power())


func _in_overpower(power_value: float) -> bool:
	# 100 itself is clean full power. The end of the band is still inside it.
	return power_value > KickConstants.METER_MAX + 0.0001 and power_value <= _band_end_power() + 0.0001


func seconds_to_power(power_value: float) -> float:
	var target := MeterGauge.power_angle_raw(power_value)
	var omega := _power_omega()
	if omega <= 0.001:
		return 0.0
	var angle := needle_angle
	var extra := 0.0
	if phase == Phase.POWER and windup_left > 0.0:
		extra = windup_left
		angle = MeterGauge.POWER_ANGLE
	return extra + maxf(angle - target, 0.0) / omega


# The needle reached MAX with no Space #2. Full-power wild miss, not a lock.
func _shank() -> void:
	shanked = true
	perfect = false
	bank_shot = false
	insured = false
	lucky_save = false
	power = 0.0
	var side := -1.0 if _rng.randf() < 0.5 else 1.0
	var full := 100.0
	var cross := crosswind_mph(float(wind_speed), wind_direction) - stats.saucer_mph
	var head := head_tail_mph(float(wind_speed), wind_direction)
	var blown := sqrt(cross * cross + head * head)
	var blown_dir := rad_to_deg(atan2(cross, head))
	if howling_wind:
		blown *= 1.5
	if stats.visor_resist > 0.0:
		blown *= maxf(0.0, 1.0 - stats.visor_resist)
	drift_yards = drift_at_uprights(blown, blown_dir, kick_distance, 0, 0, stats.ball_type) * stats.drift_factor
	var wind_range := wind_range_delta(blown, blown_dir, 0, stats.thin_air)
	max_range = stats.range_base + stats.range_per_power * full + stats.range_bonus + wind_range
	if snow_range:
		max_range -= snow_penalty
	if thin_air_weather:
		max_range += 4.0
	if heavy_ball:
		max_range -= heavy_penalty(kick_distance)
	if max_range < kick_distance:
		max_range = kick_distance
	travel_yards = max_range
	flight_duration = flight_time_seconds(travel_yards)
	flight_tier = ""
	clear_margin = max_range - kick_distance
	shown_travel_yards = travel_yards
	reached_uprights = true
	var gap := post_half_gap
	var target := side * (gap + KickConstants.DOINK_BAND_YARDS + 2.0 + absf(drift_yards))
	var needed := target - start_lateral_yards - drift_yards
	final_angle_degrees = rad_to_deg(atan(needed / maxf(kick_distance, 0.01)))
	offset_yards = path_lateral(start_lateral_yards, kick_distance, final_angle_degrees, kick_distance, drift_yards)
	var judged := judge(max_range, kick_distance, offset_yards - post_center, stats.ball_type, gap)
	if str(judged["text"]) == "GOOD" or str(judged["text"]) == "DOINK" or str(judged["text"]) == "SHORT":
		offset_yards = post_center + side * (gap + KickConstants.DOINK_BAND_YARDS + 2.0)
		final_angle_degrees = rad_to_deg(atan((offset_yards - start_lateral_yards) / maxf(kick_distance, 0.01)))
		judged = judge(max_range, kick_distance, offset_yards - post_center, stats.ball_type, gap)
	result_text = "" if hold_result else str(judged["text"])
	accuracy_error = side * MeterGauge.ERROR_AT_MAX
	needle = 0.0
	fill_power = 0.0
	power_true = 0.0
	flight_elapsed = 0.0
	phase = Phase.FLIGHT


func _advance_flight(delta: float) -> void:
	flight_elapsed += delta
	if flight_elapsed >= flight_duration:
		flight_elapsed = flight_duration
		phase = Phase.RESULT


# A Space #2 that lands on the step where the needle reaches MAX locks P=100.
# A press earlier on the arc locks the power the needle is on right now.
# The live frame calls this with that frame's delta so the two events agree.
func take_power_press(delta: float) -> void:
	if phase != Phase.POWER or windup_left > 0.0000001:
		return
	var omega := _power_omega()
	if omega <= 0.001:
		_lock_power(MeterGauge.power_from_angle_raw(needle_angle))
		return
	var time_to_end := maxf(needle_angle - _band_end_angle(), 0.0) / omega
	if time_to_end <= delta + 0.0000001:
		# The press catches the end of the band. That lock is still OVERPOWER.
		needle_angle = _band_end_angle()
		power_true = _band_end_power()
		needle = _shown_power(power_true)
		_lock_power(power_true)
		var left := delta - time_to_end
		if left > 0.0000001:
			advance(left)
		return
	var time_to_max := maxf(needle_angle - MeterGauge.MAX_ANGLE, 0.0) / omega
	if needle_angle > MeterGauge.MAX_ANGLE - 0.0001 and time_to_max <= delta + 0.0000001:
		# This frame reaches MAX and may enter the band. Lock where the needle arrives.
		var arrive := needle_angle - omega * delta
		power_true = MeterGauge.power_from_angle_raw(arrive)
		needle_angle = arrive
		needle = _shown_power(power_true)
		_lock_power(power_true)
		return
	power_true = MeterGauge.power_from_angle_raw(needle_angle)
	_lock_power(power_true)
	if delta > 0.0000001:
		advance(delta)


func _lock_power(value: float) -> void:
	var raw := clampf(value, 0.0, _band_end_power())
	var band := _in_overpower(raw)
	# Carlos's band lock is a clean P=100 with no OVERPOWER payoff.
	overpower_paid = band and not stats.numero_dos and not practice_swing
	power = minf(raw, KickConstants.METER_MAX)
	power_true = raw if band else power
	fill_power = power_true
	if overpower_paid:
		_note_meter_popup("OVERPOWER")
	_begin_accuracy()


func _begin_accuracy() -> void:
	overpower_hold = 0.0
	phase = Phase.ACCURACY
	# The needle stays where the lock caught it and keeps sweeping.
	# The orange fill, and the red fill on an OVERPOWER lock, stay at locked P.
	fill_power = power_true if overpower_paid else power


func accuracy_band_scale() -> float:
	if practice_swing or not overpower_paid:
		return 1.0
	if stats.overpower_half:
		return 0.875
	return 0.75


func shown_perfect_band() -> float:
	return stats.perfect_band * accuracy_band_scale()


func shown_good_band() -> float:
	return stats.good_band * accuracy_band_scale()


func _note_meter_popup(word: String) -> void:
	meter_popup = word
	meter_popup_age = 0.0


func _tick_meter_popup(delta: float) -> void:
	if meter_popup == "":
		return
	meter_popup_age += delta
	if meter_popup_age >= 0.75:
		meter_popup = ""
		meter_popup_age = 0.0


func _lock_accuracy(value: float) -> void:
	# Numero Dos covers a 95–100 lock and an OVERPOWER band lock. A shank never gets here.
	var numero := stats.numero_dos and (power + 0.0001 >= 95.0 or power_true > KickConstants.METER_MAX)
	accuracy_error = 0.0 if numero else value
	var perfect_width := shown_perfect_band()
	var good_width := shown_good_band()
	# Omega-3 reads the press, including red-tip noise, then can wipe the angle.
	# perfect stays the original press so cash can still pay. The score bonus is suppressed later.
	perfect = absf(accuracy_error) <= perfect_width
	if numero:
		accuracy_error = 0.0
		perfect = true
	if stats.omega and absf(accuracy_error) <= good_width:
		accuracy_error = 0.0
	# Good As Gold: the whole good band is a true perfect, including the cash.
	if stats.good_as_gold and absf(accuracy_error) <= good_width:
		accuracy_error = 0.0
		perfect = true
	var per_unit := KickConstants.ACCURACY_DEG_PER_ERROR * angle_scale
	var flight_error := accuracy_error
	if perfect:
		_note_meter_popup("PERFECT")
	var hook := 0.0 if perfect else -flight_error * per_unit
	final_angle_degrees = aim_degrees + hook
	var ranged := power_for_range(minf(power, KickConstants.METER_MAX), stats.power_floor)
	var plan := carry_plan(ranged, final_angle_degrees)
	drift_yards = float(plan["drift"])
	max_range = float(plan["travel"])
	travel_yards = max_range
	flight_duration = flight_time_seconds(travel_yards)
	reached_uprights = travel_yards >= kick_distance
	# The drawn path is this same line. A short ball stops at max range.
	# A long ball is scored where that line crosses the uprights, then it keeps going.
	if reached_uprights:
		offset_yards = path_lateral(start_lateral_yards, kick_distance, final_angle_degrees, kick_distance, drift_yards)
	else:
		offset_yards = path_lateral(start_lateral_yards, travel_yards, final_angle_degrees, kick_distance, drift_yards)
	if reached_uprights and hold_result:
		result_text = ""
		bank_shot = false
		insured = false
		lucky_save = false
	else:
		var judged_offset := 0.0
		if reached_uprights:
			judged_offset = offset_yards - post_center
		var judged := judge(max_range, kick_distance, judged_offset, stats.ball_type, post_half_gap)
		_apply_arrival(judged, post_center, post_half_gap)
	_assign_flight_look()
	phase = Phase.FLIGHT
	flight_elapsed = 0.0


func wall_plane_forward() -> float:
	return kick_distance - RunLogic.DRAW_BRIDGE_FRONT_YARDS


func wall_half_width() -> float:
	return post_half_gap + KickConstants.DOINK_BAND_YARDS


func lateral_at_wall() -> float:
	return path_lateral(start_lateral_yards, wall_plane_forward(), final_angle_degrees, kick_distance, drift_yards)


func height_at_wall() -> float:
	var shown := shown_travel_yards
	if shown <= 0.001:
		shown = travel_yards
	return drawn_arc_height(wall_plane_forward(), kick_distance, shown, reached_uprights, flight_tier)


func hits_draw_bridge(clock_seconds: float, post_slide: float) -> bool:
	if practice_swing:
		return false
	var plane := wall_plane_forward()
	if drawn_end_forward() < plane:
		return false
	var center := post_center + post_slide
	if absf(lateral_at_wall() - center) > wall_half_width():
		return false
	return RunLogic.draw_bridge_top(clock_seconds) >= height_at_wall()


func apply_wall_hit() -> bool:
	# True when Doink Cap had already turned this kick into GOOD.
	var give_back := insured
	result_text = "WALL"
	bank_shot = false
	lucky_save = false
	insured = false
	inner_ring_hit = false
	return give_back


func drawn_end_forward() -> float:
	if flight_tier == "STANDARD":
		return kick_distance + KickConstants.FLIGHT_FIRST_ROW_PAST
	if flight_tier == "SOARS":
		return kick_distance + KickConstants.FLIGHT_UPPER_BOWL_PAST
	return shown_travel_yards


func soar_above_roof() -> bool:
	if flight_tier != "SOARS":
		return false
	var shown := shown_travel_yards
	if shown <= 0.001:
		shown = travel_yards
	var stop := kick_distance + KickConstants.FLIGHT_UPPER_BOWL_PAST
	return drawn_arc_height(stop, kick_distance, shown, true, "SOARS") > KickConstants.FLIGHT_ROOF_YARDS


func _update_ball() -> void:
	var t := 0.0
	if flight_duration > 0.0 and (phase == Phase.FLIGHT or phase == Phase.RESULT):
		t = clampf(flight_elapsed / flight_duration, 0.0, 1.0)
	ball_forward_yards = t * drawn_end_forward()
	ball_lateral_yards = path_lateral(start_lateral_yards, ball_forward_yards, final_angle_degrees, kick_distance, drift_yards)
	# The arc grows the ball on the way up and shrinks it on the way down.
	ball_height = sin(t * PI)


func sync_tee() -> void:
	# Puts the ball on its spot. Call this after changing the distance or the spot.
	_update_ball()


# Same wind, ball, and range math the real kick uses. e = 0, so the aim is the intended aim.
func max_range_at_full_power() -> float:
	# The aiming HUD's Max line. Same travel as the ball at a 100% lock.
	var powered := power_for_range(100.0, stats.power_floor)
	return float(carry_plan(powered, 0.0)["travel"])


func preview_plan() -> Dictionary:
	var powered := 100.0
	if phase == Phase.ACCURACY:
		powered = power_for_range(power, stats.power_floor)
	return carry_plan(powered, aim_base)


func carry_plan(ranged_power: float, angle_degrees: float) -> Dictionary:
	# The saucer adds 11 mph west, then Howling Wind scales the combined vector.
	var cross := crosswind_mph(float(wind_speed), wind_direction) - stats.saucer_mph
	var head := head_tail_mph(float(wind_speed), wind_direction)
	var blown := sqrt(cross * cross + head * head)
	var blown_dir := rad_to_deg(atan2(cross, head))
	if howling_wind:
		blown *= 1.5
	if stats.visor_resist > 0.0:
		blown *= maxf(0.0, 1.0 - stats.visor_resist)
	if stats.hush_mph > 0.0:
		blown = maxf(0.0, blown - stats.hush_mph)
	var drift := drift_at_uprights(blown, blown_dir, kick_distance, 0, 0, stats.ball_type) * stats.drift_factor
	var wind_range := wind_range_delta(blown, blown_dir, 0, stats.thin_air)
	if wind_range < 0.0:
		wind_range *= stats.shelter_factor
	var used_power := minf(ranged_power, KickConstants.METER_MAX)
	var travel := stats.range_base + stats.range_per_power * used_power + stats.range_bonus + wind_range
	if snow_range:
		travel -= snow_penalty
	if thin_air_weather:
		travel += 4.0
	if heavy_ball:
		travel -= heavy_penalty(kick_distance)
	if overpower_paid and not practice_swing:
		# P above 100 never enters the formula. +4 is not an item scale.
		# Iron Grip yards keep the unscaled tip-lock table.
		travel += KickConstants.OVERPOWER_YARDS + maxf(stats.tip_lock_yards, 0.0)
	if travel < 0.0:
		travel = 0.0
	return {
		"travel": travel,
		"drift": drift,
		"angle": angle_degrees,
		"reached": travel >= kick_distance,
	}


func _tip_lock_bonus(_ranged_power: float) -> float:
	return 0.0


# Yard samples of the preview, cropped to path_percent of this flight. Step is 0.5 yards.
func preview_samples(percent: float) -> Array:
	var plan := preview_plan()
	var travel := float(plan["travel"])
	if travel <= 0.05 or percent <= 0.0:
		return []
	var limit := travel * percent / 100.0
	# A full path, and any partial path that would already be past the posts, stops on the goal line.
	if kick_distance > 0.0:
		limit = minf(limit, kick_distance)
	var drift := float(plan["drift"])
	var angle := float(plan["angle"])
	var reached := bool(plan["reached"])
	var samples: Array = []
	var forward := 0.0
	while true:
		var at := minf(forward, limit)
		var lateral := path_lateral(start_lateral_yards, at, angle, kick_distance, drift)
		samples.append(flight_visual_point(at, lateral, kick_distance, travel, reached))
		if at >= limit - 0.001:
			break
		forward += 0.5
	return samples


static func flight_visual_point(forward: float, lateral: float, kick_distance: float, travel: float, reached: bool) -> Vector3:
	var real := maxf(kick_distance, 0.001)
	var span := visual_span(real)
	var trip := maxf(travel, 0.001)
	var peak := real if reached else trip
	var height := 0.0
	if not reached:
		var u := clampf(forward / trip, 0.0, 1.0)
		height = sin(PI * u) * KickConstants.FLIGHT_STANDARD_POST_HEIGHT
	elif forward <= peak:
		height = sin(clampf(forward / maxf(peak, 0.001), 0.0, 1.0) * PI * 0.5) * KickConstants.FLIGHT_STANDARD_POST_HEIGHT
	else:
		var rest := maxf(trip - peak, 0.001)
		height = (1.0 - clampf((forward - peak) / rest, 0.0, 1.0)) * KickConstants.FLIGHT_STANDARD_POST_HEIGHT
	if height < 0.2:
		height = 0.22
	return Vector3(lateral, height, span - forward * (span / real))
