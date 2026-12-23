extends RefCounted
## Tageslevel: jeden Tag ein anderes Level aus dem Baukasten. Gespielt werden
## nur Startwerte, deren Level der Loesbarkeits-Roboter geschafft hat (VERIFIED,
## Nummern fuer seed_for). Erzeugt und geprueft mit
## LEVELGEN_DAILY=n godot --headless --path . -s res://tools/levelgen6.gd

const Baukasten := preload("res://scripts/baukasten.gd")
const START := "2026-12-24" # erster Tag
const VERIFIED := [
	2, 5, 8, 10, 11, 12, 14, 15, 19, 20, 23, 24, 26, 31, 33, 36, 37, 38, 39, 43,
	44, 47, 48, 50, 52, 57, 59, 62, 64, 65, 68, 69, 70, 71, 72, 73, 74, 75, 76, 78,
	79, 80, 81, 83, 85, 86, 89, 90, 93, 94, 95, 97, 98, 100, 104, 105, 107, 108, 110, 111,
	112, 114, 115, 116, 118, 120, 121, 122, 123, 124, 125, 131, 133, 135, 136, 137, 138, 139, 140, 143,
	145, 146, 149, 150, 151, 152, 154, 155, 157, 160, 161, 163, 164, 165, 166, 167, 168, 169, 170, 172,
	174, 175, 177, 178, 180, 181, 183, 184, 185, 188, 189, 191, 192, 193, 194, 196, 197, 198, 199, 200,
	202, 203, 204, 207, 209, 211, 213, 217, 218, 219, 221, 223, 226, 227, 230, 231, 232, 233, 236, 238,
]


static func seed_for(nr: int) -> int:
	return 900000 + nr * 131


static func today() -> String:
	return Time.get_date_string_from_system()


static func day_number() -> int:
	var t0 := Time.get_unix_time_from_datetime_string(START + "T00:00:00")
	var t1 := Time.get_unix_time_from_datetime_string(today() + "T00:00:00")
	return maxi(0, int((t1 - t0) / 86400))


static func level() -> Dictionary:
	var nr: int = VERIFIED[day_number() % VERIFIED.size()] if not VERIFIED.is_empty() else day_number()
	var lv: Dictionary = Baukasten.new().build(seed_for(nr), 1)
	lv["hint"] = "Tageslevel: " + str(lv.get("hint", ""))
	return lv
