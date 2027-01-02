extends RefCounted

const Content = preload("res://scripts/managers/content.gd")
const Side = preload("res://scripts/managers/side_quests.gd")
const OBJECTIVES := {
	"prep": "obj_story_open_stall",
	"shift": "obj_story_open_stall",
	"summary": "obj_story_open_stall",
	"thu": "obj_story_record_delivery_time",
	"complete": "obj_story_compare_delivery_records",
	"reviewed": "obj_story_compare_other_delivery_records",
	"sources": "obj_story_choose_first_question",
	"question": "obj_story_schedule_binh",
	"appointment": "obj_story_ask_binh_process",
	"testimony": "obj_story_compare_two_clocks",
	"clocks": "obj_story_review_binh_summary",
	"shared": "obj_story_contact_lam",
	"lam_ready": "obj_story_compare_route_costs",
	"compared": "obj_story_review_appeal_path",
	"reflection_ready": "obj_story_review_old_signature",
	"memory_done": "obj_story_account_to_group",
	"account_done": "obj_story_check_evidence_scopes",
	"scoped": "obj_story_build_comparison_table",
	"table": "obj_story_verify_sources",
	"recheck": "obj_story_update_source_scopes",
	"verified": "obj_story_prepare_meeting_summary",
	"meeting": "obj_story_join_community_dialogue",
	"dialogue_done": "obj_story_plan_local_pilot",
	"pilot_ready": "obj_story_review_pilot",
	"pilot_reviewed": "obj_story_read_ending",
	"ending": "obj_story_continue_at_stall",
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
		"story_choices": {"intro_tone": "unset", "delivery_review": "unset"},
		"household_evidence": {"introduced": false, "sources": []},
		"first_question": {"route": "unset", "timestamps_checked": false},
		"binh_scope": "unset",
		"clock_review": [],
		"summary_review": "unset",
		"lam_opening": "unset",
		"lam_example": "unset",
		"responsibility_question": "unset",
		"account_mode": "unset",
		"scope_review": "unset",
		"table_order": "unset",
		"source_withdrawn": false,
		"meeting_packet": "unset",
		"forum_question": "unset",
		"pilot_focus": "unset",
		"side_quests": {},
		"freeplay": {},
	}

# Legacy saves have no recorded choices. Keep their progress intact.
func upgrade_choices(snapshot: Dictionary) -> void:
	if not snapshot.has("story_choices"):
		snapshot.story_choices = {"intro_tone": "unset", "delivery_review": "unset"}
	if not snapshot.has("household_evidence"):
		snapshot.household_evidence = {"introduced": false, "sources": []}
	if not snapshot.has("first_question"):
		snapshot.first_question = {"route": "unset", "timestamps_checked": false}
	if not snapshot.has("binh_scope"):
		snapshot.binh_scope = "unset"
	if not snapshot.has("clock_review"):
		snapshot.clock_review = []
	if not snapshot.has("summary_review"):
		snapshot.summary_review = "unset"
	if not snapshot.has("lam_opening"):
		snapshot.lam_opening = "unset"
	if not snapshot.has("lam_example"):
		snapshot.lam_example = "unset"
	if not snapshot.has("responsibility_question"):
		snapshot.responsibility_question = "unset"
	if not snapshot.has("account_mode"):
		snapshot.account_mode = "unset"
	if not snapshot.has("scope_review"):
		snapshot.scope_review = "unset"
	if not snapshot.has("table_order"):
		snapshot.table_order = "unset"
	if not snapshot.has("source_withdrawn"):
		snapshot.source_withdrawn = false
	if not snapshot.has("meeting_packet"):
		snapshot.meeting_packet = "unset"
	if not snapshot.has("forum_question"):
		snapshot.forum_question = "unset"
	if not snapshot.has("freeplay"):
		snapshot.freeplay = {}
	if not snapshot.has("side_quests"):
		snapshot.side_quests = {}
	if not snapshot.has("pilot_focus"):
		snapshot.pilot_focus = "unset"

# Side quests are optional and can be confirmed only once.
func complete_side(id: String, choice: String, available_stock: Dictionary = {}, available_balance: int = -1) -> String:
	if not Side.available(id, data.stage) or not Side.QUESTS[id].choices.has(choice):
		return "Nhiệm vụ hoặc lựa chọn chưa khả dụng."
	if data.side_quests.has(id):
		return "Nhiệm vụ đã hoàn thành."
	var stock: Dictionary = data.stock if available_stock.is_empty() else available_stock
	var balance: int = int(data.wallet_balance) if available_balance < 0 else available_balance
	if id == "Q_S02" and choice in ["milk", "fruit"] and not _has_recipe(choice + "_tea", stock):
		return "Chưa đủ nguyên liệu cho món này. Hãy báo phương án khác."
	if id == "Q_S03" and choice == "buy" and balance < int(Content.INGREDIENTS.fruit.cost):
		return "Chưa đủ vốn để hẹn mua một phần trái cây."
	data.side_quests[id] = choice
	return ""

func choose_intro(tone: String) -> bool:
	if data.stage != "prep" or data.story_choices.intro_tone != "unset" or tone not in ["practical", "reflective"]:
		return false
	data.story_choices.intro_tone = tone
	return true

func review_delivery() -> bool:
	if data.stage != "complete" or data.consent != "granted":
		return false
	data.story_choices.delivery_review = "private"
	_stage("reviewed")
	return true

func introduce_households() -> bool:
	if data.stage != "reviewed" or data.household_evidence.introduced:
		return false
	data.household_evidence.introduced = true
	return true

func record_household(id: String) -> bool:
	if data.stage != "reviewed" or not data.household_evidence.introduced:
		return false
	if not Content.HOUSEHOLDS.has(id) or data.household_evidence.sources.has(id):
		return false
	data.household_evidence.sources.append(id)
	if data.household_evidence.sources.size() == Content.HOUSEHOLDS.size():
		_stage("sources")
	return true

func choose_question(route: String) -> bool:
	if data.stage != "sources" or route not in ["process", "timestamps"]:
		return false
	data.first_question.route = route
	_stage("question")
	return true

func check_timestamps() -> bool:
	if data.stage != "question" or data.first_question.route != "timestamps" or data.first_question.timestamps_checked:
		return false
	data.first_question.timestamps_checked = true
	return true

func schedule_binh() -> bool:
	if data.stage != "question":
		return false
	if data.first_question.route == "timestamps" and not data.first_question.timestamps_checked:
		return false
	_stage("appointment")
	return true

# This permits a private process note. Group use needs a later confirmation.
func record_binh_process() -> bool:
	if data.stage != "appointment" or data.binh_scope != "unset":
		return false
	data.binh_scope = "private"
	_stage("testimony")
	return true

func confirm_clock(person: String) -> bool:
	if data.stage != "testimony" or person not in ["thu", "binh"] or data.clock_review.has(person):
		return false
	data.clock_review.append(person)
	if data.clock_review.size() == 2:
		_stage("clocks")
	return true

# Only revision markers are saved. Private schedule details never enter the save.
func redact_summary() -> bool:
	if data.stage != "clocks" or data.summary_review != "unset":
		return false
	data.summary_review = "redacted"
	return true

func correct_summary() -> bool:
	if data.stage != "clocks" or data.summary_review != "redacted":
		return false
	data.summary_review = "corrected"
	return true

func approve_summary() -> bool:
	if data.stage != "clocks" or data.summary_review != "corrected":
		return false
	data.summary_review = "group"
	_stage("shared")
	return true

func contact_lam(opening: String) -> bool:
	if data.stage != "shared" or opening not in ["scope", "responsibility"]:
		return false
	data.lam_opening = opening
	_stage("lam_ready")
	return true

func compare_example(example: String) -> bool:
	if data.stage != "lam_ready" or example not in ["small_order", "cost"]:
		return false
	data.lam_example = example
	_stage("compared")
	return true

func ask_responsibility(question: String) -> bool:
	if data.stage != "compared" or question not in ["scope", "decision"]:
		return false
	data.responsibility_question = question
	_stage("reflection_ready")
	return true

func confirm_memory() -> bool:
	if data.stage != "reflection_ready":
		return false
	_stage("memory_done")
	return true

func account_to_group(mode: String) -> bool:
	if data.stage != "memory_done" or mode not in ["conversation", "written"]:
		return false
	data.account_mode = mode
	_stage("account_done")
	return true

func review_scope(step: String) -> bool:
	if data.stage != "account_done":
		return false
	var current: String = data.scope_review
	if current == "unset" and step == "thu_group":
		data.scope_review = step
	elif current == "thu_group" and step == "filtered":
		data.scope_review = step
	elif current == "filtered" and step in ["narrow", "extra"]:
		data.scope_review = step
		_stage("scoped")
	else:
		return false
	return true

func arrange_table(order: String) -> bool:
	if data.stage != "scoped" or order not in ["date", "route"]:
		return false
	data.table_order = order
	_stage("table")
	return true

func verify_sources() -> bool:
	if data.stage != "table":
		return false
	if data.scope_review == "extra":
		data.source_withdrawn = true
		data.scope_review = "filtered"
		_stage("recheck")
	else:
		_stage("verified")
	return true

func narrow_after_withdrawal() -> bool:
	if data.stage != "recheck" or not data.source_withdrawn:
		return false
	data.scope_review = "narrow"
	_stage("verified")
	return true

func prepare_meeting(packet: String) -> bool:
	if data.stage != "verified" or packet not in ["short", "appendix"]:
		return false
	data.meeting_packet = packet
	_stage("meeting")
	return true

func conclude_dialogue(question: String) -> bool:
	if data.stage != "meeting" or question not in ["cost", "review"]:
		return false
	data.forum_question = question
	_stage("dialogue_done")
	return true

func agree_pilot(focus: String) -> bool:
	if data.stage != "dialogue_done" or focus not in ["stall", "coordination", "verification"]:
		return false
	data.pilot_focus = focus
	_stage("pilot_ready")
	return true

func review_pilot() -> bool:
	if data.stage != "pilot_ready":
		return false
	_stage("pilot_reviewed")
	return true

func finish_story() -> bool:
	if data.stage != "pilot_reviewed":
		return false
	_stage("ending")
	return true

# The stage is the authoritative checkpoint. Early quests share the MVP flow.
func quest_status(id: String) -> String:
	var rank := Content.STAGES.find(data.stage)
	match id:
		"Q_P00":
			if rank > 0 or data.story_choices.intro_tone != "unset":
				return "completed"
			return "active"
		"Q_C11":
			if rank > 0 or data.story_choices.intro_tone != "unset":
				return "completed"
			return "active"
		"Q_C12":
			if rank > 0:
				return "completed"
			return "active" if data.story_choices.intro_tone != "unset" else "locked"
		"Q_C13":
			return "completed" if rank >= 2 else ("active" if rank == 1 else "locked")
		"Q_C14":
			return "completed" if rank >= 4 else ("active" if rank >= 2 else "locked")
		"Q_C21":
			return "completed" if rank >= 5 else ("active" if rank == 4 else "locked")
		"Q_C22":
			return "completed" if rank >= 6 else ("active" if rank == 5 else "locked")
		"Q_C23":
			return "completed" if rank >= 8 else ("active" if rank == 7 else ("available" if rank == 6 else "locked"))
		"Q_C31":
			return "completed" if rank >= 9 else ("active" if rank == 8 else "locked")
		"Q_C32":
			return "completed" if rank >= 10 else ("active" if rank == 9 and not data.clock_review.is_empty() else ("available" if rank == 9 else "locked"))
		"Q_C33":
			return "completed" if rank >= 11 else ("active" if rank == 10 and data.summary_review != "unset" else ("available" if rank == 10 else "locked"))
		"Q_C41":
			return "completed" if rank >= 12 else ("available" if rank == 11 else "locked")
		"Q_C42":
			return "completed" if rank >= 13 else ("available" if rank == 12 else "locked")
		"Q_C43":
			return "completed" if rank >= 14 else ("available" if rank == 13 else "locked")
		"Q_C51":
			return "completed" if rank >= 15 else ("available" if rank == 14 else "locked")
		"Q_C52":
			return "completed" if rank >= 16 else ("available" if rank == 15 else "locked")
		"Q_C53":
			return "completed" if rank >= 17 else ("active" if rank == 16 and data.scope_review != "unset" else ("available" if rank == 16 else "locked"))
		"Q_C61":
			return "completed" if rank >= 18 else ("available" if rank == 17 else "locked")
		"Q_C62":
			return "completed" if rank >= 20 else ("active" if rank == 19 else ("available" if rank == 18 else "locked"))
		"Q_C63":
			return "completed" if rank >= 21 else ("available" if rank == 20 else "locked")
		"Q_C71":
			return "completed" if rank >= 22 else ("available" if rank == 21 else "locked")
		"Q_C72":
			return "completed" if rank >= 23 else ("available" if rank == 22 else "locked")
		"Q_C73":
			return "completed" if rank >= 24 else ("available" if rank == 23 else "locked")
		"Q_E00":
			return "completed" if rank >= 25 else ("available" if rank == 24 else "locked")
	return "locked"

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
