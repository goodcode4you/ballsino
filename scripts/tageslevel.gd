extends RefCounted
## Tageslevel: jeden Tag ein anderes Level aus dem Baukasten. Gespielt werden
## nur Startwerte, deren Level der Loesbarkeits-Roboter geschafft hat (VERIFIED,
## Nummern fuer seed_for). Erzeugt und geprueft mit
## LEVELGEN_DAILY=n godot --headless --path . -s res://tools/levelgen6.gd

const Baukasten := preload("res://scripts/baukasten.gd")
const START := "2026-12-24" # erster Tag
const VERIFIED := [
	0, 2, 3, 5, 6, 7, 10, 11, 12, 13, 14, 15, 18, 20, 21, 22, 23, 24, 25, 26,
	27, 28, 29, 32, 35, 36, 37, 38, 41, 42, 44, 48, 49, 52, 54, 55, 56, 58, 59, 60,
	62, 65, 66, 69, 70, 71, 72, 73, 74, 77, 79, 80, 81, 84, 86, 87, 90, 92, 93, 94,
	96, 97, 98, 99, 100, 101, 106, 107, 108, 109, 111, 113, 114, 116, 117, 118, 119, 121, 122, 123,
	124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 139, 140, 143, 144, 145, 146, 147, 149, 150,
	151, 152, 153, 155, 157, 158, 161, 163, 164, 166, 167, 168, 169, 171, 172, 173, 174, 175, 176, 179,
	180, 181, 182, 184, 185, 189, 190, 191, 192, 194, 195, 196, 197, 198, 200, 201, 202, 203, 206, 207,
	210, 213, 214, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 230, 232, 233, 234, 235,
	236, 237, 238, 239,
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
