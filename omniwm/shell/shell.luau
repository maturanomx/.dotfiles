--!strict
-- OmniShell (menu bar) overrides; anything not set here comes from shell/default/
return {
	profile = "default",
	profiles = {
		default = {
			theme = "catppuccin",
			leading = { "edge-leading", "apple-menu", "workspaces", "app-menu", "scratchpads" },
			center = { "media" },
			trailing = { "system-stats", "status", "control-center", "notifications", "clock", "edge-trailing" },
			-- Edges first, so a crowded bar never drops them
			priority = {
				"edge-leading",
				"edge-trailing",
				"workspaces",
				"app-menu",
				"apple-menu",
				"clock",
				"control-center",
				"status",
				"notifications",
				"scratchpads",
				"system-stats",
				"media",
			},
			workspaceBar = {
				-- Both on: each widget draws its own capsule instead of one solid bar
				transparentBackground = true,
				showItemBackgrounds = true,
				hideEmptyWorkspaces = true,
				-- Must equal lib/look.luau's base, or widgets scale
				height = 28,
				-- Capsules end at the 32pt menu bar
				yOffset = -6,
				fullWidthNotchMode = "rightOfNotch",
				-- Otherwise the Windows move down by the part of the bar below the menu bar
				reserveLayoutSpace = false,
			},
			widgets = {
				-- Anything but "pills" groups the workspaces in one capsule
				workspaces = { indicator = "underline" },
			},
		},
	},
}
