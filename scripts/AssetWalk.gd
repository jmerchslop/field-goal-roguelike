class_name AssetWalk
extends RefCounted

# Exported builds list imported sidecars such as file.png.import.
# Running the project still lists the source file. These helpers accept both.


static func source_name(entry: String) -> String:
	if entry.ends_with(".import"):
		return entry.trim_suffix(".import")
	if entry.ends_with(".remap"):
		return entry.trim_suffix(".remap")
	return entry


static func source_path(dir_path: String, entry: String) -> String:
	return dir_path.path_join(source_name(entry))


static func is_image_name(entry: String) -> bool:
	var lower := source_name(entry).to_lower()
	return lower.ends_with(".png") or lower.ends_with(".webp") or lower.ends_with(".jpg") or lower.ends_with(".jpeg")


static func is_audio_name(entry: String) -> bool:
	var ext := source_name(entry).get_extension().to_lower()
	return ext == "mp3" or ext == "ogg" or ext == "wav"


static func file_present(path: String) -> bool:
	if FileAccess.file_exists(path):
		return true
	# A hidden source file in the project must stay missing for the fallback tests.
	# Exported packs keep the import sidecar and the remapped resource instead.
	if FileAccess.file_exists("res://project.godot"):
		return false
	return ResourceLoader.exists(path)
