extends RefCounted

const CATALOG = preload("res://data/venture_catalog.tres")
static var START_BALANCE: int = CATALOG.start_balance
static var CONTENT_VERSION: String = CATALOG.content_version
static var INGREDIENTS: Dictionary = CATALOG.ingredients
static var RECIPES: Dictionary = CATALOG.recipes
static var ORDERS: Array = CATALOG.orders
# Authored, anonymous examples. Recording an ID grants private comparison only.
const HOUSEHOLDS := {
	"delayed": {"planned": "08:00", "received": "09:10", "description": "Hàng tới sau buổi bán sáng dự tính."},
	"on_time": {"planned": "08:30", "received": "08:25", "description": "Chuyến hôm đó tới trong giờ dự kiến."},
}
const STAGES := ["prep", "shift", "summary", "thu", "complete", "reviewed", "sources", "question", "appointment", "testimony", "clocks", "shared", "lam_ready", "compared", "reflection_ready", "memory_done", "account_done", "scoped", "table", "recheck", "verified", "meeting", "dialogue_done", "pilot_ready", "pilot_reviewed", "ending"]
