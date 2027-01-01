-- SPDX-License-Identifier: GPL-2.0-only
-- Copyright (C) 2026 OmniNull — https://github.com/OmniNull/OmniWM
-- Ejected from the bundled lib/look.luau; overrides it for every widget

-- Catppuccin overlay0/surface0; change with the theme in shell.luau
local capsule = {
	border = "#6C7086",
	fill = "elevatedSurface",
	hover = "#313244",
	radius = 8,
}

function capsule.style(props)
	props.radius = capsule.radius
	props.fill = props.fill or capsule.fill
	props.border = props.border or capsule.border
	props.borderWidth = props.borderWidth or 0.5
end

local function padEnds(props, edge)
	table.insert(props, 1, ui.box({ w = edge, h = 1 }))
	props[#props + 1] = ui.box({ w = edge, h = 1 })
end

local function options(extra)
	local opts = {
		capsules = true,
		hover = capsule.hover,
		-- Must equal workspaceBar.height in shell.luau, or widgets scale
		base = 28,
		size = { text = 11 },
	}
	for key, value in extra or {} do
		opts[key] = value
	end
	return opts
end

-- skin() freezes what it returns, so the stock bar comes from a separate call
local stock = require("./skin")(options())

local look
-- Loaded as default/lib/look.luau, so ./skin is the bundled skin
look = require("./skin")(options({
	bar = function(ctx, props)
		local capsuled = ctx.select("bar", "style", "transparent") and ctx.select("bar", "style", "backgrounds")
		if capsuled then
			props.fill = props.fill or capsule.fill
			props.border = props.border or capsule.border
		end
		local element = stock.bar(ctx, props)
		if capsuled then
			-- The stock bar rounds capsules fully
			element.radius = capsule.radius
		end
		return element
	end,
	commandPalettePanel = function(_, props)
		props.radius = 28
		props.material = "glass"
		props.center = false
		return ui.column(props)
	end,
	-- The bundled underline marker's label, in a narrower slot
	workspaceMarker = function(ctx, workspace, _, m, _)
		local length = utf8.len(workspace.name) or 0
		if m.indicator ~= "underline" or m.vertical or length > 2 then
			return nil
		end
		local focused = workspace.focused
		local label = look.text({
			text = workspace.name,
			size = look.px(ctx, "text"),
			weight = if focused then "semibold" else "medium",
			color = if focused and m.capsule then "foreground" else "secondaryForeground",
			target = "workspace " .. workspace.id,
			help = "Focus workspace " .. workspace.name,
		})
		return ui.stack({ w = (if length == 1 then 10 else 20) * m.scale, h = m.icon, label })
	end,
	workspaceGroup = function(_, pills, _, _, m)
		if not m.capsule or m.vertical then
			return nil
		end
		pills.h = m.across
		capsule.style(pills)
		padEnds(pills, math.max(2, math.round(m.across * 0.3) - pills.gap))
		return ui.row(pills)
	end,
}))

return look
