--!strict
-- Forced: the built-in swap refuses workspaces whose home is the other display
omniwm.keymap.set("Left Option+Command+S", function(ctx: ConfigContext)
	local monitors, workspaces = ctx.monitors, ctx.workspaces
	if not monitors or #monitors ~= 2 or not workspaces then
		return
	end
	local here: ConfigWorkspaceRow?, there: ConfigWorkspaceRow?
	for _, workspace in workspaces do
		if workspace.current then
			here = workspace
		elseif workspace.visible then
			there = workspace
		end
	end
	if not here or not there then
		return
	end
	local from: ConfigRect?, to: ConfigRect?
	for _, monitor in monitors do
		if monitor.id == here.monitor then
			from = monitor.frame
		elseif monitor.id == there.monitor then
			to = monitor.frame
		end
	end
	if not from or not to then
		return
	end
	local away = if to.x > from.x then "right" else "left"
	local back = if away == "right" then "left" else "right"
	omniwm.dispatch("workspace", "move-to-monitor", { id = here.id }, away, { force = true })
	omniwm.dispatch("workspace", "move-to-monitor", { id = there.id }, back, { force = true })
	omniwm.dispatch("workspace", "focus-name", { id = here.id })
end, { reads = { "workspaces", "monitors", "details" }, label = "Swap workspace with other display" })

-- Settings' switch targets the assigned Display; anywhere follows a moved Workspace
for number = 1, 10 do
	local key = tostring(number % 10)
	omniwm.keymap.set(
		`Left Option+{key}`,
		omniwm.cmd.switchWorkspace("anywhere", tostring(number)),
		{ label = `Switch to workspace {key}` }
	)
end

-- Settings has shortcut slots only for workspaces 1-9
omniwm.keymap.set("Left Option+Shift+0", omniwm.cmd.moveToWorkspace("10"), { label = "Move window to workspace 0" })
