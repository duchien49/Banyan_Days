extends RefCounted

const Content = preload("res://scripts/managers/content.gd")
const Careers = preload("res://scripts/managers/careers.gd")
const MAX_DAY := 36500
const MAX_BALANCE := 1000000000
const OPEN_MINUTES := 480
const CLOSE_MINUTES := 1080
const SERVE_MINUTES := 10

var base: Dictionary = {}
var data: Dictionary = {}

func bind(snapshot: Dictionary) -> void:
	base = snapshot
	data = snapshot.get("freeplay", {})

func active() -> bool:
	return not data.is_empty()

static func _zeros(keys: Dictionary) -> Dictionary:
	var result := {}
	for key in keys:
		result[key] = 0
	return result

func start(snapshot: Dictionary) -> bool:
	if snapshot.stage != "ending" or not snapshot.get("freeplay", {}).is_empty():
		return false
	snapshot.freeplay = {
		"day": 2, "phase": "prep",
		"purchased": _zeros(Content.INGREDIENTS), "brewed": _zeros(Content.RECIPES),
		"sold": _zeros(_order_prices()), "day_bought": _zeros(Content.INGREDIENTS),
		"orders": ["open", "open", "open"], "recipes": ["", "", ""], "receipts": [],
	}
	bind(snapshot)
	return true

static func _order_prices() -> Dictionary:
	var result := {}
	for order in Content.ORDERS:
		result[order.id] = int(order.price)
	return result

static func order_at(day: int, index: int) -> Dictionary:
	return Content.ORDERS[(index + day - 2) % Content.ORDERS.size()]

static func _cost(items: Dictionary) -> int:
	var result := 0
	for id in Content.INGREDIENTS:
		result += int(items.get(id, 0)) * int(Content.INGREDIENTS[id].cost)
	return result

static func _stock(snapshot: Dictionary, session: Dictionary) -> Dictionary:
	var result := {}
	for id in Content.INGREDIENTS:
		result[id] = int(snapshot.stock[id]) + int(session.purchased[id])
		for recipe in Content.RECIPES:
			result[id] -= int(session.brewed[recipe]) * int(Content.RECIPES[recipe].items.get(id, 0))
	return result

static func _balance(snapshot: Dictionary, session: Dictionary) -> int:
	var result := int(snapshot.wallet_balance) - _cost(session.purchased) + Careers.earnings(snapshot)
	var prices := _order_prices()
	for id in prices:
		result += int(session.sold[id]) * int(prices[id])
	return result

func stock() -> Dictionary:
	return _stock(base, data)

func balance() -> int:
	return _balance(base, data)

# Keep recent receipts for inspection and roll older entries into the cumulative counts.
func _receipt(kind: String, id: String, amount: int, items: Dictionary = {}) -> void:
	data.receipts.append({"day": int(data.day), "kind": kind, "id": id, "amount": amount,
		"items": items.duplicate(), "balance_after": balance()})
	if data.receipts.size() > 32:
		data.receipts.pop_front()

func minutes() -> int:
	var count := 0
	for recipe in data.recipes:
		if recipe != "":
			count += 1
	var career: Dictionary = base.get("careers", {})
	var work := 30 if not career.is_empty() and int(career.last_day) == int(data.day) else 0
	return OPEN_MINUTES + count * SERVE_MINUTES + work

func complete_job(id: String, answers: Array) -> bool:
	if not active() or data.phase != "prep" or not Careers.JOBS.has(id):
		return false
	if balance() + int(Careers.JOBS[id].pay) > MAX_BALANCE:
		return false
	if not Careers.complete(base, id, answers):
		return false
	_receipt("credit", "career:" + id, int(Careers.JOBS[id].pay))
	return true

func next_order() -> int:
	return data.orders.find("open")

func _has_recipe(recipe: String, available: Dictionary) -> bool:
	if not Content.RECIPES.has(recipe):
		return false
	for id in Content.RECIPES[recipe].items:
		if int(available[id]) < int(Content.RECIPES[recipe].items[id]):
			return false
	return true

# Purchases and brewing update cumulative counts. The campaign balance remains a fixed baseline.
func buy_and_open(amounts: Dictionary) -> String:
	if not active() or data.phase != "prep":
		return "Ca đã được mở."
	var available := stock()
	for id in amounts:
		if not Content.INGREDIENTS.has(id) or not amounts[id] is int or amounts[id] < 0 or amounts[id] > 999:
			return "Số lượng nguyên liệu không hợp lệ."
	for id in Content.INGREDIENTS:
		available[id] += int(amounts.get(id, 0))
		if available[id] > 999:
			return "Tồn kho vượt giới hạn 999."
	if _cost(amounts) > balance():
		return "Không đủ tiền để nhập hàng."
	var can_open := false
	for recipe in Content.RECIPES:
		if _has_recipe(recipe, available):
			can_open = true
	if not can_open:
		return "Cần đủ nguyên liệu cho ít nhất một món."
	for id in Content.INGREDIENTS:
		data.day_bought[id] = int(amounts.get(id, 0))
		data.purchased[id] = int(data.purchased[id]) + int(data.day_bought[id])
	data.phase = "shift"
	if _cost(data.day_bought) > 0:
		_receipt("debit", "purchase", _cost(data.day_bought), data.day_bought)
	return ""

func serve(order_id: String, recipe: String) -> String:
	if not active() or data.phase != "shift" or not Content.RECIPES.has(recipe):
		return "Không thể pha lúc này."
	var index := next_order()
	if index < 0 or order_at(int(data.day), index).id != order_id:
		return "Đơn này không còn mở."
	if minutes() + SERVE_MINUTES > CLOSE_MINUTES:
		return "Đã hết giờ phục vụ."
	if not _has_recipe(recipe, stock()):
		return "Thiếu nguyên liệu cho công thức này."
	var order := order_at(int(data.day), index)
	if order.recipe == recipe and balance() + int(order.price) > MAX_BALANCE:
		return "Số dư vượt giới hạn."
	data.brewed[recipe] = int(data.brewed[recipe]) + 1
	data.recipes[index] = recipe
	if order.recipe == recipe:
		data.sold[order_id] = int(data.sold[order_id]) + 1
		data.orders[index] = "resolved"
		_receipt("credit", order_id, int(order.price))
		return "Hoàn tất đơn. Khách đã nhận đồ uống."
	data.orders[index] = "missed"
	return "Sai công thức. Nguyên liệu đã dùng, đơn không có doanh thu."

func skip_order(order_id: String) -> bool:
	if not active() or data.phase != "shift":
		return false
	var index := next_order()
	if index < 0 or order_at(int(data.day), index).id != order_id:
		return false
	data.orders[index] = "missed"
	return true

func close_shift() -> bool:
	if not active() or data.phase not in ["prep", "shift"]:
		return false
	for i in range(data.orders.size()):
		if data.orders[i] == "open":
			data.orders[i] = "missed"
	data.phase = "summary"
	return true

func summary() -> Dictionary:
	var revenue := 0
	var consumed := 0
	for i in range(data.orders.size()):
		if data.orders[i] == "resolved":
			revenue += int(order_at(int(data.day), i).price)
		if data.recipes[i] != "":
			consumed += _cost(Content.RECIPES[data.recipes[i]].items)
	return {"served": data.orders.count("resolved"), "missed": data.orders.count("missed"),
		"revenue": revenue, "cost": _cost(data.day_bought), "consumed_cost": consumed, "balance": balance()}

func next_day() -> bool:
	if not active() or data.phase != "summary" or int(data.day) >= MAX_DAY:
		return false
	data.day = int(data.day) + 1
	data.phase = "prep"
	data.orders = ["open", "open", "open"]
	data.recipes = ["", "", ""]
	data.day_bought = _zeros(Content.INGREDIENTS)
	return true

static func _count(value: Variant, maximum: int) -> bool:
	return (value is int or value is float) and is_finite(float(value)) and float(value) == floor(float(value)) and value >= 0 and value <= maximum

static func _counts(value: Variant, keys: Dictionary, maximum: int) -> bool:
	if not value is Dictionary or value.size() != keys.size():
		return false
	for id in keys:
		if not _count(value.get(id), maximum):
			return false
	return true

# Validate conservation against the immutable campaign snapshot on every save and load.
static func _valid_receipts(snapshot: Dictionary, d: Dictionary) -> bool:
	var receipts = d.get("receipts")
	if not receipts is Array or receipts.size() > 32:
		return false
	var prices := _order_prices()
	var bought := _zeros(Content.INGREDIENTS)
	var sold := _zeros(prices)
	var seen := {}
	var expected := _balance(snapshot, d)
	var last_day := int(d.day) + 1
	var current_purchase := false
	var current_sales := {}
	var career_credits := Careers.empty_counts()
	var career_days := {}
	for index in range(receipts.size() - 1, -1, -1):
		var r = receipts[index]
		if not r is Dictionary or r.size() != 6 or not _count(r.get("day"), int(d.day)) or int(r.day) < 2:
			return false
		if int(r.day) > last_day or not _count(r.get("amount"), MAX_BALANCE) or int(r.amount) <= 0:
			return false
		if not _count(r.get("balance_after"), MAX_BALANCE) or int(r.balance_after) != expected:
			return false
		last_day = int(r.day)
		if not r.get("id") is String or not r.get("items") is Dictionary:
			return false
		var key := str(int(r.day)) + ":" + str(r.id)
		if seen.has(key):
			return false
		seen[key] = true
		if r.get("kind") == "debit" and r.id == "purchase":
			if not _counts(r.items, Content.INGREDIENTS, 999) or _cost(r.items) != int(r.amount):
				return false
			for id in bought:
				bought[id] += int(r.items[id])
			if int(r.day) == int(d.day):
				if r.items != d.day_bought:
					return false
				current_purchase = true
			expected += int(r.amount)
		elif r.get("kind") == "credit" and String(r.id).begins_with("career:"):
			var job := String(r.id).trim_prefix("career:")
			if not Careers.JOBS.has(job) or not r.items.is_empty() or int(r.amount) != int(Careers.JOBS[job].pay) or career_days.has(int(r.day)):
				return false
			career_days[int(r.day)] = true
			career_credits[job] += 1
			expected -= int(r.amount)
		elif r.get("kind") == "credit" and prices.has(r.id):
			if not r.items.is_empty() or int(r.amount) != int(prices[r.id]):
				return false
			sold[r.id] += 1
			if int(r.day) == int(d.day):
				current_sales[r.id] = true
			expected -= int(r.amount)
		else:
			return false
		if expected < 0 or expected > MAX_BALANCE:
			return false
	for id in bought:
		if int(bought[id]) > int(d.purchased[id]) or (receipts.size() < 32 and int(bought[id]) != int(d.purchased[id])):
			return false
	for id in sold:
		if int(sold[id]) > int(d.sold[id]) or (receipts.size() < 32 and int(sold[id]) != int(d.sold[id])):
			return false
	var career: Dictionary = snapshot.get("careers", {})
	var counts: Dictionary = career.get("counts", Careers.empty_counts())
	if not career.is_empty() and not receipts.is_empty():
		var last_work_day := int(career.last_day)
		if last_work_day >= int(receipts[0].day) and not career_days.has(last_work_day):
			return false
		for day in career_days:
			if int(day) > last_work_day:
				return false
	for id in career_credits:
		if int(career_credits[id]) > int(counts[id]) or (receipts.size() < 32 and int(career_credits[id]) != int(counts[id])):
			return false
	if current_purchase != (_cost(d.day_bought) > 0):
		return false
	for i in range(d.orders.size()):
		var id: String = order_at(int(d.day), i).id
		if (d.orders[i] == "resolved") != current_sales.has(id):
			return false
	return true

static func valid(snapshot: Dictionary) -> bool:
	var d = snapshot.get("freeplay", {})
	if not d is Dictionary:
		return false
	if d.is_empty():
		return true
	if snapshot.get("stage") != "ending" or d.size() != 9 or not _count(d.get("day"), MAX_DAY) or int(d.day) < 2:
		return false
	if d.get("phase") not in ["prep", "shift", "summary"]:
		return false
	var limit := (int(d.day) - 1) * Content.ORDERS.size()
	if not _counts(d.get("purchased"), Content.INGREDIENTS, 1000000000):
		return false
	if not _counts(d.get("day_bought"), Content.INGREDIENTS, 999):
		return false
	if not _counts(d.get("brewed"), Content.RECIPES, limit) or not _counts(d.get("sold"), _order_prices(), int(d.day) - 1):
		return false
	for id in Content.INGREDIENTS:
		if int(d.day_bought[id]) > int(d.purchased[id]) or (d.phase == "prep" and int(d.day_bought[id]) != 0):
			return false
	if not d.get("orders") is Array or not d.get("recipes") is Array or d.orders.size() != Content.ORDERS.size() or d.recipes.size() != d.orders.size():
		return false
	var today_brew := _zeros(Content.RECIPES)
	var today_sold := {}
	var open_seen := false
	for i in range(d.orders.size()):
		var status = d.orders[i]
		var recipe = d.recipes[i]
		var order := order_at(int(d.day), i)
		if status not in ["open", "resolved", "missed"] or not recipe is String:
			return false
		if recipe != "" and not Content.RECIPES.has(recipe):
			return false
		if d.phase == "prep" and (status != "open" or recipe != ""):
			return false
		if d.phase == "summary" and status == "open":
			return false
		if open_seen and status != "open":
			return false
		if status == "open":
			open_seen = true
			if recipe != "":
				return false
		if status == "resolved":
			if recipe != order.recipe:
				return false
			today_sold[order.id] = 1
		elif recipe != "" and recipe == order.recipe:
			return false
		if recipe != "":
			today_brew[recipe] += 1
	var previous_brew := 0
	var previous_sold_by_recipe := _zeros(Content.RECIPES)
	for order in Content.ORDERS:
		var prior := int(d.sold[order.id]) - int(today_sold.get(order.id, 0))
		if prior < 0 or prior > int(d.day) - 2:
			return false
		previous_sold_by_recipe[order.recipe] += prior
	for recipe in Content.RECIPES:
		var prior := int(d.brewed[recipe]) - int(today_brew[recipe])
		if prior < int(previous_sold_by_recipe[recipe]):
			return false
		previous_brew += prior
	if previous_brew > (int(d.day) - 2) * Content.ORDERS.size():
		return false
	var remaining := _stock(snapshot, d)
	for amount in remaining.values():
		if amount < 0 or amount > 999:
			return false
	var money := _balance(snapshot, d)
	return money >= 0 and money <= MAX_BALANCE and _valid_receipts(snapshot, d)
