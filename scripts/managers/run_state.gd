extends RefCounted

const Content = preload("res://scripts/managers/content.gd")
const OBJECTIVES := {
	"prep": "obj_story_open_stall",
	"shift": "obj_story_open_stall",
	"summary": "obj_story_open_stall",
	"thu": "obj_story_record_delivery_time",
	"complete": "obj_story_compare_delivery_records",
}

var data: Dictionary = {}

func new_run() -> void:
	var stock := {}
	for id in Content.INGREDIENTS:
		stock[id] = 0
	data = {
		"schema_version": 1, "content_version": Content.CONTENT_VERSION,
		"run_id": str(Time.get_unix_time_from_system()) + "-" + str(Time.get_ticks_usec()),
		"saved_at": "", "day_index": 1, "minutes_since_day_start": 480,
		"current_location_id": "loc_market", "unlocked_location_ids": ["loc_market"],
		"position": [145, 196], "wallet_balance": Content.START_BALANCE,
		"transaction_log": [], "stock": stock, "stage": "prep",
		"recipe_unlocks": ["milk_tea", "fruit_tea"],
		"orders": ["open", "open", "open"], "order_recipes": ["", "", ""],
		"objective_id": OBJECTIVES.prep, "consent": "unasked", "clue": "hidden",
	}

func purchase_cost(amounts: Dictionary) -> int:
	var total := 0
	for id in Content.INGREDIENTS:
		total += int(amounts.get(id, 0)) * int(Content.INGREDIENTS[id].cost)
	return total

func recipe_cost(recipe: String) -> int:
	return purchase_cost(Content.RECIPES[recipe].items)

func _has_recipe(recipe: String, stock: Dictionary) -> bool:
	if not Content.RECIPES.has(recipe):
		return false
	for id in Content.RECIPES[recipe].items:
		if int(stock.get(id, 0)) < int(Content.RECIPES[recipe].items[id]):
			return false
	return true

func _transaction(id: String, kind: String, amount: int) -> void:
	data.wallet_balance += amount if kind == "credit" else -amount
	data.transaction_log.append({"transaction_id": id, "day_index": data.day_index,
		"source_id": id, "kind": kind, "amount": amount, "balance_after": data.wallet_balance})

func _stage(next: String) -> void:
	data.stage = next
	data.objective_id = OBJECTIVES[next]

# An invalid purchase leaves the complete state unchanged.
func buy_and_open(amounts: Dictionary) -> String:
	if data.stage != "prep":
		return "Ca đã được mở."
	for id in amounts:
		if not Content.INGREDIENTS.has(id) or not (amounts[id] is int) or amounts[id] < 0 or amounts[id] > 999:
			return "Số lượng nguyên liệu không hợp lệ."
	var cost := purchase_cost(amounts)
	if cost > int(data.wallet_balance):
		return "Không đủ tiền. Còn thiếu %d đ." % (cost - int(data.wallet_balance))
	var next_stock: Dictionary = data.stock.duplicate()
	for id in Content.INGREDIENTS:
		next_stock[id] += int(amounts.get(id, 0))
	var can_open := false
	for order in Content.ORDERS:
		if _has_recipe(order.recipe, next_stock):
			can_open = true
	if not can_open:
		return "Cần đủ nguyên liệu cho ít nhất một đơn để mở ca."
	if cost > 0:
		_transaction("purchase_01", "debit", cost)
	data.stock = next_stock
	_stage("shift")
	return ""

func serve(order_id: String, recipe: String) -> String:
	if data.stage != "shift" or not Content.RECIPES.has(recipe):
		return "Không thể pha lúc này."
	var index := next_order()
	if index < 0 or Content.ORDERS[index].id != order_id:
		return "Đơn này không còn mở."
	if not _has_recipe(recipe, data.stock):
		return "Thiếu nguyên liệu cho công thức này."
	for id in Content.RECIPES[recipe].items:
		data.stock[id] -= int(Content.RECIPES[recipe].items[id])
	var order: Dictionary = Content.ORDERS[index]
	data.order_recipes[index] = recipe
	data.minutes_since_day_start += 10
	if recipe == order.recipe:
		data.orders[index] = "resolved"
		_transaction(order.id, "credit", int(order.price))
		return "Hoàn tất đơn. Khách đã nhận đồ uống."
	data.orders[index] = "missed"
	return "Sai công thức. Nguyên liệu đã dùng, đơn không có doanh thu."

func next_order() -> int:
	return data.orders.find("open")

func skip_order(order_id: String) -> bool:
	var index := next_order()
	if data.stage != "shift" or index < 0 or Content.ORDERS[index].id != order_id:
		return false
	data.orders[index] = "missed"
	return true

func close_shift() -> void:
	if data.stage != "shift":
		return
	for i in range(data.orders.size()):
		if data.orders[i] == "open":
			data.orders[i] = "missed"
	_stage("summary")

func visit_thu() -> void:
	if data.stage == "summary":
		_stage("thu")

func record_consent(granted: bool) -> void:
	if data.stage != "thu":
		return
	data.consent = "granted" if granted else "declined"
	if granted:
		data.clue = "discovered"
		_stage("complete")

func summary() -> Dictionary:
	var revenue := 0
	var cost := 0
	var consumed_cost := 0
	for entry in data.transaction_log:
		if entry.kind == "credit":
			revenue += int(entry.amount)
		else:
			cost += int(entry.amount)
	for recipe in data.order_recipes:
		if recipe != "":
			consumed_cost += recipe_cost(recipe)
	return {"served": data.orders.count("resolved"), "missed": data.orders.count("missed"),
		"revenue": revenue, "cost": cost, "consumed_cost": consumed_cost, "balance": int(data.wallet_balance)}
