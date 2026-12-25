extends RefCounted

const CATALOG = preload("res://data/venture_catalog.tres")
static var START_BALANCE: int = CATALOG.start_balance
static var CONTENT_VERSION: String = CATALOG.content_version
static var INGREDIENTS: Dictionary = CATALOG.ingredients
static var RECIPES: Dictionary = CATALOG.recipes
static var ORDERS: Array = CATALOG.orders
const STAGES := ["prep", "shift", "summary", "thu", "complete"]
