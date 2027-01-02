extends RefCounted

const Content = preload("res://scripts/managers/content.gd")
const RunState = preload("res://scripts/managers/run_state.gd")
const Side = preload("res://scripts/managers/side_quests.gd")
const FreePlay = preload("res://scripts/managers/free_play.gd")
const Careers = preload("res://scripts/managers/careers.gd")
const MAX_BYTES := 1048576
var directory := "user://saves"

func _number(value: Variant, low: int, high: int) -> bool:
	return (value is int or value is float) and is_finite(float(value)) and float(value) == floor(float(value)) and value >= low and value <= high

func valid(d: Variant) -> bool:
	if not d is Dictionary or not _number(d.get("schema_version"), 1, 1):
		return false
	if d.get("content_version") != Content.CONTENT_VERSION or not d.get("run_id") is String or d.run_id.is_empty():
		return false
	if not d.get("saved_at") is String or not _number(d.get("day_index"), 1, 36500):
		return false
	if not _number(d.get("minutes_since_day_start"), 0, 1439) or not _number(d.get("wallet_balance"), 0, 1000000000):
		return false
	if d.get("current_location_id") != "loc_market" or d.get("unlocked_location_ids") != ["loc_market"]:
		return false
	var pos = d.get("position")
	if not pos is Array or pos.size() != 2 or not _number(pos[0], 12, 468) or not _number(pos[1], 65, 238):
		return false
	var stock = d.get("stock")
	if not stock is Dictionary or stock.size() != Content.INGREDIENTS.size():
		return false
	for id in Content.INGREDIENTS:
		if not _number(stock.get(id), 0, 999):
			return false
	var stage = d.get("stage")
	if not stage is String or not Content.STAGES.has(stage) or d.get("objective_id") != RunState.OBJECTIVES[stage]:
		return false
	if not Side.valid(d.get("side_quests", {}), stage):
		return false
	if d.get("recipe_unlocks") != ["milk_tea", "fruit_tea"]:
		return false
	var orders = d.get("orders")
	var recipes = d.get("order_recipes")
	if not orders is Array or not recipes is Array or orders.size() != Content.ORDERS.size() or recipes.size() != orders.size():
		return false
	for i in range(orders.size()):
		if not ["open", "resolved", "missed"].has(orders[i]) or not recipes[i] is String:
			return false
		if recipes[i] != "" and not Content.RECIPES.has(recipes[i]):
			return false
		if orders[i] == "resolved" and recipes[i] != Content.ORDERS[i].recipe:
			return false
		if orders[i] == "open" and recipes[i] != "":
			return false
		if stage in ["summary", "thu", "complete", "reviewed", "sources", "question", "appointment", "testimony", "clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"] and orders[i] == "open":
			return false
	if not ["unasked", "declined", "granted"].has(d.get("consent")):
		return false
	if stage in ["complete", "reviewed", "sources", "question", "appointment", "testimony", "clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]:
		if d.consent != "granted" or d.get("clue") != "discovered":
			return false
	elif d.get("clue") != "hidden" or d.consent == "granted":
		return false
	# Accept original version-one saves without the additive choice fields.
	var choices = d.get("story_choices")
	if d.has("story_choices"):
		if not choices is Dictionary or choices.size() != 2:
			return false
		if not ["unset", "practical", "reflective"].has(choices.get("intro_tone")):
			return false
		if not ["unset", "private"].has(choices.get("delivery_review")):
			return false
		if (stage in ["reviewed", "sources", "question", "appointment", "testimony", "clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (choices.delivery_review == "private"):
			return false
	elif stage in ["reviewed", "sources", "question", "appointment", "testimony", "clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]:
		return false
	var evidence = d.get("household_evidence")
	if d.has("household_evidence"):
		if not evidence is Dictionary or evidence.size() != 2 or not evidence.get("introduced") is bool:
			return false
		var sources = evidence.get("sources")
		if not sources is Array or sources.size() > Content.HOUSEHOLDS.size():
			return false
		var seen_sources := {}
		for id in sources:
			if not id is String or not Content.HOUSEHOLDS.has(id) or seen_sources.has(id):
				return false
			seen_sources[id] = true
		if (not evidence.introduced and not sources.is_empty()) or (stage not in ["reviewed", "sources", "question", "appointment", "testimony", "clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"] and evidence.introduced):
			return false
		if (stage in ["sources", "question", "appointment", "testimony", "clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (sources.size() == Content.HOUSEHOLDS.size()):
			return false
	elif stage in ["sources", "question", "appointment", "testimony", "clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]:
		return false
	var question = d.get("first_question")
	if d.has("first_question"):
		if not question is Dictionary or question.size() != 2 or not question.get("timestamps_checked") is bool:
			return false
		if not ["unset", "process", "timestamps"].has(question.get("route")):
			return false
		if (stage in ["question", "appointment", "testimony", "clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (question.route != "unset"):
			return false
		if question.timestamps_checked and question.route != "timestamps":
			return false
		if stage in ["appointment", "testimony", "clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"] and question.route == "timestamps" and not question.timestamps_checked:
			return false
	elif stage in ["question", "appointment", "testimony", "clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]:
		return false
	var scope = d.get("binh_scope", "unset")
	if scope not in ["unset", "private"] or (stage in ["testimony", "clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (scope == "private"):
		return false
	var clocks = d.get("clock_review", [])
	if not clocks is Array or clocks.size() > 2:
		return false
	var checked := {}
	for person in clocks:
		if person not in ["thu", "binh"] or checked.has(person):
			return false
		checked[person] = true
	if (stage in ["clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (clocks.size() == 2):
		return false
	if not clocks.is_empty() and stage not in ["testimony", "clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]:
		return false
	var review = d.get("summary_review", "unset")
	if review not in ["unset", "redacted", "corrected", "group"]:
		return false
	if (stage in ["shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (review == "group"):
		return false
	if review in ["redacted", "corrected"] and stage != "clocks":
		return false
	var opening = d.get("lam_opening", "unset")
	if opening not in ["unset", "scope", "responsibility"] or (stage in ["lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (opening != "unset"):
		return false
	var example = d.get("lam_example", "unset")
	if example not in ["unset", "small_order", "cost"] or (stage in ["compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (example != "unset"):
		return false
	var responsibility = d.get("responsibility_question", "unset")
	if responsibility not in ["unset", "scope", "decision"] or (stage in ["reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (responsibility != "unset"):
		return false
	var mode = d.get("account_mode", "unset")
	if mode not in ["unset", "conversation", "written"] or (stage in ["account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (mode != "unset"):
		return false
	var scope_review = d.get("scope_review", "unset")
	if scope_review not in ["unset", "thu_group", "filtered", "narrow", "extra"]:
		return false
	if (stage in ["scoped", "table", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (scope_review in ["narrow", "extra"]):
		return false
	if scope_review in ["thu_group", "filtered"] and stage not in ["account_done", "recheck"]:
		return false
	if scope_review != "unset" and stage not in ["account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]:
		return false
	var order = d.get("table_order", "unset")
	if order not in ["unset", "date", "route"] or (stage in ["table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (order != "unset"):
		return false
	var withdrawn = d.get("source_withdrawn", false)
	if not withdrawn is bool or (withdrawn and stage not in ["recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]):
		return false
	if stage == "recheck" and (not withdrawn or scope_review != "filtered"):
		return false
	if withdrawn and stage in ["verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"] and scope_review != "narrow":
		return false
	var packet = d.get("meeting_packet", "unset")
	if packet not in ["unset", "short", "appendix"] or (stage in ["meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (packet != "unset"):
		return false
	var forum = d.get("forum_question", "unset")
	if forum not in ["unset", "cost", "review"] or (stage in ["dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]) != (forum != "unset"):
		return false
	var focus = d.get("pilot_focus", "unset")
	if focus not in ["unset", "stall", "coordination", "verification"] or (stage in ["pilot_ready", "pilot_reviewed", "ending"]) != (focus != "unset"):
		return false
	var log = d.get("transaction_log")
	if not log is Array or log.size() > 4:
		return false
	var balance := Content.START_BALANCE
	var seen := {}
	for entry in log:
		if not entry is Dictionary or not entry.get("transaction_id") is String:
			return false
		var id: String = entry.transaction_id
		if seen.has(id) or entry.get("source_id") != id or not _number(entry.get("amount"), 1, 1000000000):
			return false
		if not _number(entry.get("day_index"), 1, 36500) or not _number(entry.get("balance_after"), 0, 1000000000):
			return false
		seen[id] = true
		if id == "purchase_01" and entry.get("kind") == "debit":
			balance -= int(entry.amount)
		else:
			var index := -1
			for i in range(Content.ORDERS.size()):
				if Content.ORDERS[i].id == id:
					index = i
			if index < 0 or entry.get("kind") != "credit":
				return false
			if orders[index] != "resolved" or int(entry.amount) != int(Content.ORDERS[index].price):
				return false
			balance += int(entry.amount)
		if balance < 0 or balance != int(entry.balance_after):
			return false
	for i in range(orders.size()):
		if (orders[i] == "resolved") != seen.has(Content.ORDERS[i].id):
			return false
	return balance == int(d.wallet_balance) and Careers.valid(d) and FreePlay.valid(d)

func _read(path: String) -> Dictionary:
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null or file.get_length() > MAX_BYTES:
		return {}
	var json := JSON.new()
	if json.parse(file.get_as_text()) != OK:
		return {}
	var parsed = json.data
	if valid(parsed):
		return parsed
	return {}

func load_run() -> Dictionary:
	var primary := _read(directory.path_join("slot_01.json"))
	if not primary.is_empty():
		RunState.new().upgrade_choices(primary)
		return {"data": primary, "backup": false}
	var backup := _read(directory.path_join("slot_01.json.bak"))
	if not backup.is_empty():
		RunState.new().upgrade_choices(backup)
		return {"data": backup, "backup": true}
	return {}

func has_files() -> bool:
	return FileAccess.file_exists(directory.path_join("slot_01.json")) or FileAccess.file_exists(directory.path_join("slot_01.json.bak"))

# Keep the last valid primary as backup. Preserve an unreadable primary for inspection.
func save_run(data: Dictionary) -> String:
	var snapshot := data.duplicate(true)
	snapshot.saved_at = Time.get_datetime_string_from_system(true)
	if not valid(snapshot):
		return "Dữ liệu lưu không hợp lệ."
	var err := DirAccess.make_dir_recursive_absolute(directory)
	if err != OK:
		return "Không thể tạo thư mục lưu."
	var primary := directory.path_join("slot_01.json")
	var backup := directory.path_join("slot_01.json.bak")
	var temp := primary + ".tmp"
	var file := FileAccess.open(temp, FileAccess.WRITE)
	if file == null:
		return "Không thể ghi tệp tạm."
	file.store_string(JSON.stringify(snapshot, "\t"))
	file.flush()
	file.close()
	if _read(temp).is_empty():
		return "Không thể xác nhận tệp lưu tạm."
	if FileAccess.file_exists(primary):
		if not _read(primary).is_empty():
			if DirAccess.copy_absolute(primary, backup) != OK:
				return "Không thể tạo bản sao lưu."
		else:
			var preserved := primary + ".invalid-" + str(Time.get_ticks_usec())
			if DirAccess.rename_absolute(primary, preserved) != OK:
				return "Không thể giữ bản lưu cũ."
	if DirAccess.rename_absolute(temp, primary) != OK:
		return "Không thể hoàn tất lưu. Bản sao lưu được giữ lại."
	data.saved_at = snapshot.saved_at
	return ""
