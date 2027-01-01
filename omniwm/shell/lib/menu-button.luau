-- SPDX-License-Identifier: GPL-2.0-only
-- Copyright (C) 2026 OmniNull — https://github.com/OmniNull/OmniWM
-- Ejected from the bundled lib/menu-button.luau; overrides it for every widget

local look = require("./look")

local button = {}

function button.render(ctx: Context, props)
	local size = math.max(16, ctx.select("bar", "style", "height") - 4)
	local icon = math.min(24, math.max(14, size - 8))
	local image = if props.symbol
		then ui.symbol({ name = props.symbol, size = icon, w = icon, h = icon, color = "foreground" })
		else ui.icon({ app = props.app, pid = props.pid, w = icon, h = icon, placeholder = "app.dashed" })
	return look.bar(ctx, { w = size, h = size, onClick = props.action, help = props.help, image })
end

return button
