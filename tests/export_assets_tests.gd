extends SceneTree

# Exported builds list .png.import and .ogg.import instead of the source files.
#   godot --headless --path . --script res://tests/export_assets_tests.gd

var failures := 0
var passes := 0


func check(ok: bool, label: String) -> void:
	if ok:
		passes += 1
		print("PASS  EXPORT ", label)
	else:
		failures += 1
		print("FAIL  EXPORT ", label)


func _initialize() -> void:
	call_deferred("go")


func go() -> void:
	check(AssetWalk.source_name("main_menu.png") == "main_menu.png", "a source png name stays the same")
	check(AssetWalk.source_name("main_menu.png.import") == "main_menu.png", "an exported png.import name maps back to the png")
	check(AssetWalk.source_name("menuclick1.ogg.import") == "menuclick1.ogg", "an exported ogg.import name maps back to the ogg")
	check(AssetWalk.source_name("main.gd.remap") == "main.gd", "a remap sidecar maps back to the source name")
	check(AssetWalk.is_image_name("cannon_cleats.png.import"), "an exported loadout sidecar counts as an image")
	check(AssetWalk.is_audio_name("crowdcheer1.ogg.import"), "an exported sound sidecar counts as audio")
	check(not AssetWalk.is_image_name("kick_needle.json"), "a json file is not treated as an image")

	check(FileAccess.file_exists("res://project.godot"), "this test run is the project, not an exported pack")
	check(AssetWalk.file_present("res://art/ui/main_menu.png"), "the project still sees the main menu png")
	check(MenuLayout.find_texture_path(["main_menu.png"]).ends_with("main_menu.png"), "the menu finder still returns the main menu png")
	check(MenuLayout.find_texture_path(["title.png"]).ends_with("title.png"), "the menu finder still returns the title png")
	check(MenuLayout.find_texture_path(["options.png"]).ends_with("options.png"), "the menu finder still returns the options png")

	var idle := Kickers.field_frame(Kickers.WALK_ON, "idle")
	check(idle.ends_with(".png") and ResourceLoader.exists(idle), "the Walk-On idle frame still resolves to a png")
	var cannon := Loadout.sprite_path(Loadout.CANNON)
	check(cannon.ends_with(".png") and ResourceLoader.exists(cannon), "Cannon Cleats still resolve to a png")

	var sfx = get_root().get_node("Sfx")
	check(sfx.files_of("menu").size() > 0, "menu click sounds still scan from the project folders")
	check(str(sfx.files_of("menu")[0]).ends_with(".ogg") or str(sfx.files_of("menu")[0]).ends_with(".mp3") or str(sfx.files_of("menu")[0]).ends_with(".wav"), "a scanned menu click path is a source audio file")

	# The walkers must accept a sidecar-only listing the way an export presents it.
	var sidecar_menu := AssetWalk.source_path("res://art/ui", "main_menu.png.import")
	check(sidecar_menu == "res://art/ui/main_menu.png" and ResourceLoader.exists(sidecar_menu), "a sidecar menu path loads through the remapped png")
	var sidecar_icon := AssetWalk.source_path("res://art/loadout", "cannon_cleats.png.import")
	check(sidecar_icon == "res://art/loadout/cannon_cleats.png" and ResourceLoader.exists(sidecar_icon), "a sidecar loadout path loads through the remapped png")

	print("EXPORT checks: %d passed, %d failed" % [passes, failures])
	if failures == 0:
		print("EXPORT ALL TESTS PASSED")
		quit(0)
	else:
		print("EXPORT FAILED %d CHECKS" % failures)
		quit(1)
