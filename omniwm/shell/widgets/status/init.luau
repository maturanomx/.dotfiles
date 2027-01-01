--!strict
-- Replaces the bundled wifi and battery-details widgets with one capsule

local look = require("../lib/look")
local wifi = require("../lib/wifi")
local battery = require("../lib/battery")

function render(ctx: Context)
	local network = wifi.state(ctx)
	local power = battery.state(ctx)
	if not network and not power then
		return ui.box({ w = 0, h = 0 })
	end
	local scale = look.scale(ctx)
	local props = { onClick = ui.popout }
	local help = {}
	if network then
		props[#props + 1] = wifi.glyph(network, look.px(ctx, "barSymbol"))
		help[#help + 1] = network.help
	end
	if power then
		props[#props + 1] = battery.cell(power, 23 * scale, 12 * scale)
		if power.low then
			props[#props + 1] = look.text({ text = power.percent, size = 13 * scale, reserve = power.reserve })
		end
		help[#help + 1] = "Battery: " .. power.percent
	end
	props.help = table.concat(help, " · ")
	return look.bar(ctx, props)
end

function popout(ctx: Context)
	return look.panel(ctx, {
		w = look.width + 28,
		wifi.content(ctx),
		look.heading("Battery", look.width),
		battery.content(ctx),
	})
end
