extends RefCounted

const Content = preload("res://scripts/managers/content.gd")
const RunState = preload("res://scripts/managers/run_state.gd")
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
		if stage in ["summary", "thu", "complete"] and orders[i] == "open":
			return false
	if not ["unasked", "declined", "granted"].has(d.get("consent")):
		return false
	if stage == "complete":
		if d.consent != "granted" or d.get("clue") != "discovered":
			return false
	elif d.get("clue") != "hidden" or d.consent == "granted":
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
	return balance == int(d.wallet_balance)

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
		return {"data": primary, "backup": false}
	var backup := _read(directory.path_join("slot_01.json.bak"))
	if not backup.is_empty():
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
