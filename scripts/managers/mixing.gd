extends RefCounted

const Content = preload("res://scripts/managers/content.gd")

static func empty() -> Dictionary:
	var amounts := {}
	for id in Content.INGREDIENTS:
		amounts[id] = 0
	return amounts

static func recipe_for(amounts: Dictionary) -> String:
	for id in amounts:
		if not Content.INGREDIENTS.has(id) or not amounts[id] is int or amounts[id] < 0:
			return ""
	for recipe in Content.RECIPES:
		var required: Dictionary = Content.RECIPES[recipe].items
		var matches := true
		for id in Content.INGREDIENTS:
			if int(amounts.get(id, 0)) != int(required.get(id, 0)):
				matches = false
		if matches:
			return recipe
	return ""
