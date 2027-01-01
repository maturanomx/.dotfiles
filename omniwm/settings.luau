--!strict
local settings: OmniWMSettings = {
	appRules = {
		{
			bundleId = "com.apple.Safari",
			id = "81426D13-C1A5-475E-AFBC-00BBA05042D0",
			minHeight = 220,
			minWidth = 574,
		},
		{
			bundleId = "com.apple.MobileSMS",
			id = "552FB77D-BF0E-4737-90A6-B5BC6986C579",
			minHeight = 320,
			minWidth = 660,
		},
		{
			bundleId = "com.apple.systempreferences",
			id = "6A1E3EA4-8D15-41BA-9873-4050F6593792",
			layout = "float",
		},
	},
	appTheming = {
		custom = {},
		ghostty = {
			enabled = false,
		},
		kitty = {
			enabled = false,
		},
		neovim = {
			enabled = false,
		},
		terminalColors = "palette",
	},
	appearance = {
		tabRailAppIcons = false,
		tabRailMode = "reserved",
	},
	borders = {
		aboveWindows = true,
		color = {
			alpha = 1,
			blue = 0.6313725490196078,
			green = 0.8901960784313725,
			red = 0.6509803921568628,
		},
		enabled = true,
		inactiveWindowDimming = {
			direction = "dark",
			enabled = false,
			strength = 0.05,
		},
		width = 2,
	},
	clipboard = {
		historyEnabled = false,
		ignoredTypes = {},
		maxItemBytes = 8388608,
		maxItems = 200,
		maxTotalBytes = 67108864,
	},
	commandPalette = {
		disabledModes = {},
		openExpanded = false,
		searchedModes = {
			"windows",
			"commands",
		},
		unifiedSearch = false,
	},
	dwindle = {
		defaultSplitRatio = 1,
		moveToRootStable = true,
		singleWindowFit = "fill",
		smartSplit = false,
		splitWidthMultiplier = 1,
		useGlobalGaps = true,
	},
	focus = {
		clickFocusWithoutScrolling = false,
		crossesMonitorAtEdge = false,
		edgeNavigationEnabled = true,
		edgeNavigationInterval = 1.5,
		followsMouse = false,
		followsMouseOnlyFullyVisible = false,
		followsWindowToMonitor = false,
		lockModifier = "off",
		moveCrossesMonitorAtEdge = false,
		moveMouseToFocusedWindow = false,
		parkingEdgeMasksEnabled = true,
		raiseOnMouseFocus = false,
	},
	gaps = {
		fullscreenUsesOuterGaps = false,
		outer = {
			bottom = 0,
			left = 0,
			right = 0,
			top = 0,
		},
		size = 8,
	},
	general = {
		animationSpeed = 1,
		animationsEnabled = true,
		defaultLayoutType = "dwindle",
		focusBorderFadeIn = false,
		focusBorderFadeInDuration = 0.12,
		hotkeysEnabled = true,
		hyperKeyModifiers = "Control+Option+Shift+Command",
		ipcEnabled = true,
		pausePalettePasteDuringSecureInput = true,
		preventSleepEnabled = false,
		restoreReopenedAppWindows = false,
		showSecureInputExplanation = true,
		slideWorkspaceSwitches = false,
		systemHyperTrigger = "None",
		updateChecksEnabled = false,
		workspaceAutoBackAndForth = false,
		workspaceSwitchWrapAround = true,
	},
	gestures = {
		dwindleGroupDragAcrossDisplays = "group",
		fingerCount = 3,
		invertDirection = true,
		mouseResizeModifier = "off",
		mouseWheelSensitivity = 1,
		overviewGestureEnabled = false,
		overviewGestureFingerCount = 4,
		scrollEnabled = true,
		scrollModifierKey = "optionShift",
		scrollSensitivity = 5,
		trackpadScrollStyle = "snap",
		windowGestureSensitivity = 1,
		windowMoveEnabled = false,
		windowMoveFingerCount = 4,
		windowMoveSensitivity = 2,
		windowResizeEnabled = false,
		windowResizeFingerCount = 3,
		workspaceSwipeAxis = "vertical",
		workspaceSwipeEdgeBehavior = "cycle",
		workspaceSwipeEnabled = false,
		workspaceSwipeFingerCount = 3,
		workspaceSwipeSensitivity = 1,
	},
	hiddenBar = {
		enabled = true,
		hiddenBundleIDs = {},
		nativeMenuBundleIDs = {},
		rehideIntervalSeconds = 5,
	},
	hotkeys = {
		{
			binding = "Unassigned",
			id = "toggleScratchpad.1",
		},
		{
			binding = "Unassigned",
			id = "assignFocusedWindowToScratchpad.1",
		},
		{
			binding = "Unassigned",
			id = "toggleScratchpad.2",
		},
		{
			binding = "Unassigned",
			id = "assignFocusedWindowToScratchpad.2",
		},
		{
			binding = "Unassigned",
			id = "toggleScratchpad.3",
		},
		{
			binding = "Unassigned",
			id = "assignFocusedWindowToScratchpad.3",
		},
		{
			binding = "Unassigned",
			id = "toggleScratchpad.4",
		},
		{
			binding = "Unassigned",
			id = "assignFocusedWindowToScratchpad.4",
		},
		{
			binding = "Unassigned",
			id = "toggleScratchpad.5",
		},
		{
			binding = "Unassigned",
			id = "assignFocusedWindowToScratchpad.5",
		},
		{
			binding = "Unassigned",
			id = "toggleScratchpad.6",
		},
		{
			binding = "Unassigned",
			id = "assignFocusedWindowToScratchpad.6",
		},
		{
			binding = "Unassigned",
			id = "toggleScratchpad.7",
		},
		{
			binding = "Unassigned",
			id = "assignFocusedWindowToScratchpad.7",
		},
		{
			binding = "Unassigned",
			id = "toggleScratchpad.8",
		},
		{
			binding = "Unassigned",
			id = "assignFocusedWindowToScratchpad.8",
		},
		{
			binding = "Unassigned",
			id = "toggleScratchpad.9",
		},
		{
			binding = "Unassigned",
			id = "assignFocusedWindowToScratchpad.9",
		},
		{
			binding = "Unassigned",
			id = "toggleScratchpad.10",
		},
		{
			binding = "Unassigned",
			id = "assignFocusedWindowToScratchpad.10",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspace.0",
		},
		{
			binding = "Left Option+Shift+1",
			id = "moveToWorkspace.0",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspace.1",
		},
		{
			binding = "Left Option+Shift+2",
			id = "moveToWorkspace.1",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspace.2",
		},
		{
			binding = "Left Option+Shift+3",
			id = "moveToWorkspace.2",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspace.3",
		},
		{
			binding = "Left Option+Shift+4",
			id = "moveToWorkspace.3",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspace.4",
		},
		{
			binding = "Left Option+Shift+5",
			id = "moveToWorkspace.4",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspace.5",
		},
		{
			binding = "Left Option+Shift+6",
			id = "moveToWorkspace.5",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspace.6",
		},
		{
			binding = "Left Option+Shift+7",
			id = "moveToWorkspace.6",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspace.7",
		},
		{
			binding = "Left Option+Shift+8",
			id = "moveToWorkspace.7",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspace.8",
		},
		{
			binding = "Left Option+Shift+9",
			id = "moveToWorkspace.8",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspaceSlot.1",
		},
		{
			binding = "Unassigned",
			id = "moveToWorkspaceSlot.1",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspaceSlot.2",
		},
		{
			binding = "Unassigned",
			id = "moveToWorkspaceSlot.2",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspaceSlot.3",
		},
		{
			binding = "Unassigned",
			id = "moveToWorkspaceSlot.3",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspaceSlot.4",
		},
		{
			binding = "Unassigned",
			id = "moveToWorkspaceSlot.4",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspaceSlot.5",
		},
		{
			binding = "Unassigned",
			id = "moveToWorkspaceSlot.5",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspaceSlot.6",
		},
		{
			binding = "Unassigned",
			id = "moveToWorkspaceSlot.6",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspaceSlot.7",
		},
		{
			binding = "Unassigned",
			id = "moveToWorkspaceSlot.7",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspaceSlot.8",
		},
		{
			binding = "Unassigned",
			id = "moveToWorkspaceSlot.8",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspaceSlot.9",
		},
		{
			binding = "Unassigned",
			id = "moveToWorkspaceSlot.9",
		},
		{
			binding = "Control+Left Option+Tab",
			id = "workspaceBackAndForth",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspace.next",
		},
		{
			binding = "Unassigned",
			id = "switchWorkspace.previous",
		},
		{
			binding = "Left Option+H",
			id = "focus.left",
		},
		{
			binding = "Left Option+J",
			id = "focus.down",
		},
		{
			binding = "Left Option+K",
			id = "focus.up",
		},
		{
			binding = "Left Option+L",
			id = "focus.right",
		},
		{
			binding = "Left Option+Tab",
			id = "focusPrevious",
		},
		{
			binding = "Unassigned",
			id = "focusDownOrLeft",
		},
		{
			binding = "Unassigned",
			id = "focusUpOrRight",
		},
		{
			binding = "Unassigned",
			id = "focusWindowTop",
		},
		{
			binding = "Unassigned",
			id = "focusWindowBottom",
		},
		{
			binding = "Unassigned",
			id = "focusWindowDownOrTop",
		},
		{
			binding = "Unassigned",
			id = "focusWindowUpOrBottom",
		},
		{
			binding = "Unassigned",
			id = "focusWindowOrWorkspaceDown",
		},
		{
			binding = "Unassigned",
			id = "focusWindowOrWorkspaceUp",
		},
		{
			binding = "Unassigned",
			id = "alignColumn.left",
		},
		{
			binding = "Unassigned",
			id = "alignColumn.center",
		},
		{
			binding = "Unassigned",
			id = "alignColumn.right",
		},
		{
			binding = "Unassigned",
			id = "centerVisibleColumns",
		},
		{
			binding = "Control+Left Option+Shift+K",
			id = "moveWindowToWorkspaceUp",
		},
		{
			binding = "Control+Left Option+Shift+J",
			id = "moveWindowToWorkspaceDown",
		},
		{
			binding = "Control+Left Option+Shift+Page Up",
			id = "moveColumnToWorkspaceUp",
		},
		{
			binding = "Control+Left Option+Shift+Page Down",
			id = "moveColumnToWorkspaceDown",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToWorkspace.0",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToWorkspace.1",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToWorkspace.2",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToWorkspace.3",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToWorkspace.4",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToWorkspace.5",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToWorkspace.6",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToWorkspace.7",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToWorkspace.8",
		},
		{
			binding = "Left Option+Shift+H",
			id = "move.left",
		},
		{
			binding = "Left Option+Shift+J",
			id = "move.down",
		},
		{
			binding = "Left Option+Shift+K",
			id = "move.up",
		},
		{
			binding = "Left Option+Shift+L",
			id = "move.right",
		},
		{
			binding = "Unassigned",
			id = "moveWindowDown",
		},
		{
			binding = "Unassigned",
			id = "moveWindowUp",
		},
		{
			binding = "Unassigned",
			id = "moveWindowDownOrToWorkspaceDown",
		},
		{
			binding = "Unassigned",
			id = "moveWindowUpOrToWorkspaceUp",
		},
		{
			binding = "Unassigned",
			id = "consumeWindowIntoColumn",
		},
		{
			binding = "Unassigned",
			id = "expelWindowFromColumn",
		},
		{
			binding = "Unassigned",
			id = "focusMonitorNext",
		},
		{
			binding = "Unassigned",
			id = "focusMonitorPrevious",
		},
		{
			binding = "Control+Command+Grave",
			id = "focusMonitorLast",
		},
		{
			binding = "Left Option+Command+H",
			id = "moveWorkspaceToMonitor.left",
		},
		{
			binding = "Left Option+Command+L",
			id = "moveWorkspaceToMonitor.right",
		},
		{
			binding = "Left Option+Command+K",
			id = "moveWorkspaceToMonitor.up",
		},
		{
			binding = "Left Option+Command+J",
			id = "moveWorkspaceToMonitor.down",
		},
		{
			binding = "Left Option+Shift+Command+H",
			id = "moveWindowToMonitor.left",
		},
		{
			binding = "Left Option+Shift+Command+L",
			id = "moveWindowToMonitor.right",
		},
		{
			binding = "Left Option+Shift+Command+K",
			id = "moveWindowToMonitor.up",
		},
		{
			binding = "Left Option+Shift+Command+J",
			id = "moveWindowToMonitor.down",
		},
		{
			binding = "Left Option+Return",
			id = "toggleFullscreen",
		},
		{
			binding = "Unassigned",
			id = "toggleNativeFullscreen",
		},
		{
			binding = "Control+Left Option+Shift+H",
			id = "moveColumn.left",
		},
		{
			binding = "Control+Left Option+Shift+L",
			id = "moveColumn.right",
		},
		{
			binding = "Unassigned",
			id = "moveColumn.up",
		},
		{
			binding = "Unassigned",
			id = "moveColumn.down",
		},
		{
			binding = "Control+Left Option+Home",
			id = "moveColumnToFirst",
		},
		{
			binding = "Control+Left Option+End",
			id = "moveColumnToLast",
		},
		{
			binding = "Left Option+T",
			id = "toggleColumnTabbed",
		},
		{
			binding = "Left Option+Home",
			id = "focusColumnFirst",
		},
		{
			binding = "Left Option+End",
			id = "focusColumnLast",
		},
		{
			binding = "Control+Left Option+1",
			id = "focusColumn.0",
		},
		{
			binding = "Control+Left Option+2",
			id = "focusColumn.1",
		},
		{
			binding = "Control+Left Option+3",
			id = "focusColumn.2",
		},
		{
			binding = "Control+Left Option+4",
			id = "focusColumn.3",
		},
		{
			binding = "Control+Left Option+5",
			id = "focusColumn.4",
		},
		{
			binding = "Control+Left Option+6",
			id = "focusColumn.5",
		},
		{
			binding = "Control+Left Option+7",
			id = "focusColumn.6",
		},
		{
			binding = "Control+Left Option+8",
			id = "focusColumn.7",
		},
		{
			binding = "Control+Left Option+9",
			id = "focusColumn.8",
		},
		{
			binding = "Unassigned",
			id = "focusWindowInColumn.1",
		},
		{
			binding = "Unassigned",
			id = "focusWindowInColumn.2",
		},
		{
			binding = "Unassigned",
			id = "focusWindowInColumn.3",
		},
		{
			binding = "Unassigned",
			id = "focusWindowInColumn.4",
		},
		{
			binding = "Unassigned",
			id = "focusWindowInColumn.5",
		},
		{
			binding = "Unassigned",
			id = "focusWindowInColumn.6",
		},
		{
			binding = "Unassigned",
			id = "focusWindowInColumn.7",
		},
		{
			binding = "Unassigned",
			id = "focusWindowInColumn.8",
		},
		{
			binding = "Unassigned",
			id = "focusWindowInColumn.9",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToIndex.1",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToIndex.2",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToIndex.3",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToIndex.4",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToIndex.5",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToIndex.6",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToIndex.7",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToIndex.8",
		},
		{
			binding = "Unassigned",
			id = "moveColumnToIndex.9",
		},
		{
			binding = "Left Option+Period",
			id = "cycleSizeForward",
		},
		{
			binding = "Left Option+Comma",
			id = "cycleSizeBackward",
		},
		{
			binding = "Unassigned",
			id = "cycleWindowPrimarySpanForward",
		},
		{
			binding = "Unassigned",
			id = "cycleWindowPrimarySpanBackward",
		},
		{
			binding = "Unassigned",
			id = "cycleWindowSecondarySpanForward",
		},
		{
			binding = "Unassigned",
			id = "cycleWindowSecondarySpanBackward",
		},
		{
			binding = "Left Option+Shift+F",
			id = "toggleContainerFullPrimarySpan",
		},
		{
			binding = "Control+Left Option+F",
			id = "expandContainerToAvailablePrimarySpan",
		},
		{
			binding = "Control+Left Option+R",
			id = "resetWindowSecondarySpan",
		},
		{
			binding = "Left Option+Minus",
			id = "resizeContainerPrimarySpan.shrink",
		},
		{
			binding = "Left Option+Equal",
			id = "resizeContainerPrimarySpan.grow",
		},
		{
			binding = "Unassigned",
			id = "resizeWindowPrimarySpan.shrink",
		},
		{
			binding = "Unassigned",
			id = "resizeWindowPrimarySpan.grow",
		},
		{
			binding = "Left Option+Shift+Minus",
			id = "resizeWindowSecondarySpan.shrink",
		},
		{
			binding = "Left Option+Shift+Equal",
			id = "resizeWindowSecondarySpan.grow",
		},
		{
			binding = "Left Option+Shift+B",
			id = "balanceSizes",
		},
		{
			binding = "Unassigned",
			id = "moveToRoot",
		},
		{
			binding = "Unassigned",
			id = "toggleSplit",
		},
		{
			binding = "Unassigned",
			id = "swapSplit",
		},
		{
			binding = "Unassigned",
			id = "setVisibleContainers.0",
		},
		{
			binding = "Unassigned",
			id = "setVisibleContainers.1",
		},
		{
			binding = "Unassigned",
			id = "setVisibleContainers.2",
		},
		{
			binding = "Unassigned",
			id = "setVisibleContainers.3",
		},
		{
			binding = "Unassigned",
			id = "setVisibleContainers.4",
		},
		{
			binding = "Unassigned",
			id = "setVisibleContainers.5",
		},
		{
			binding = "Unassigned",
			id = "resizeGrow.horizontal",
		},
		{
			binding = "Unassigned",
			id = "resizeGrow.vertical",
		},
		{
			binding = "Unassigned",
			id = "resizeShrink.horizontal",
		},
		{
			binding = "Unassigned",
			id = "resizeShrink.vertical",
		},
		{
			binding = "Unassigned",
			id = "resizeFocusedWindow.grow",
		},
		{
			binding = "Unassigned",
			id = "resizeFocusedWindow.shrink",
		},
		{
			binding = "Unassigned",
			id = "resizeInDirection.left",
		},
		{
			binding = "Unassigned",
			id = "resizeInDirection.right",
		},
		{
			binding = "Unassigned",
			id = "resizeInDirection.up",
		},
		{
			binding = "Unassigned",
			id = "resizeInDirection.down",
		},
		{
			binding = "Unassigned",
			id = "preselect.left",
		},
		{
			binding = "Unassigned",
			id = "preselect.right",
		},
		{
			binding = "Unassigned",
			id = "preselect.up",
		},
		{
			binding = "Unassigned",
			id = "preselect.down",
		},
		{
			binding = "Unassigned",
			id = "preselectClear",
		},
		{
			binding = "Unassigned",
			id = "volumeUp",
		},
		{
			binding = "Unassigned",
			id = "volumeDown",
		},
		{
			binding = "Unassigned",
			id = "volumeMute",
		},
		{
			binding = "Unassigned",
			id = "mediaPlayPause",
		},
		{
			binding = "Unassigned",
			id = "mediaNext",
		},
		{
			binding = "Unassigned",
			id = "mediaPrevious",
		},
		{
			binding = "Unassigned",
			id = "toggleShortcutPause",
		},
		{
			binding = "Unassigned",
			id = "beginPrefix",
		},
		{
			binding = "Unassigned",
			id = "toggleWindowMode",
		},
		{
			binding = "Unassigned",
			id = "exitKeyboardMode",
		},
		{
			binding = "Unassigned",
			id = "openShellApp.example",
		},
		{
			binding = "Unassigned",
			id = "newShellAppWindow.example",
		},
		{
			binding = "Left Option+Command+Z",
			id = "undo",
		},
		{
			binding = "Left Option+Shift+Command+Z",
			id = "redo",
		},
		{
			binding = "Default",
			id = "palette.mode.windows",
		},
		{
			binding = "Default",
			id = "palette.mode.menu",
		},
		{
			binding = "Default",
			id = "palette.mode.clipboard",
		},
		{
			binding = "Default",
			id = "palette.mode.commands",
		},
		{
			binding = "Default",
			id = "palette.mode.applications",
		},
		{
			binding = "Default",
			id = "palette.mode.files",
		},
		{
			binding = "Default",
			id = "palette.topHit.1",
		},
		{
			binding = "Default",
			id = "palette.topHit.2",
		},
		{
			binding = "Default",
			id = "palette.topHit.3",
		},
		{
			binding = "Default",
			id = "palette.nextGroup",
		},
		{
			binding = "Default",
			id = "palette.previousGroup",
		},
		{
			binding = "Default",
			id = "palette.nextResult",
		},
		{
			binding = "Default",
			id = "palette.previousResult",
		},
		{
			binding = "Default",
			id = "palette.togglePreview",
		},
		{
			binding = "Default",
			id = "palette.quickLook",
		},
		{
			binding = "Default",
			id = "palette.reveal",
		},
		{
			binding = "Default",
			id = "palette.alternate",
		},
		{
			binding = "Default",
			id = "palette.setMark",
		},
		{
			binding = "Default",
			id = "palette.removeMark",
		},
		{
			binding = "Default",
			id = "overview.nextDisplay",
		},
		{
			binding = "Default",
			id = "overview.previousDisplay",
		},
		{
			binding = "Default",
			id = "overview.nextSelection",
		},
		{
			binding = "Default",
			id = "overview.previousSelection",
		},
		{
			binding = "Default",
			id = "overview.closeSelection",
		},
		{
			binding = "Control+Left Option+Space",
			id = "openCommandPalette",
		},
		{
			binding = "Unassigned",
			id = "openCommandPalette.windows",
		},
		{
			binding = "Unassigned",
			id = "openCommandPalette.menu",
		},
		{
			binding = "Unassigned",
			id = "openCommandPalette.clipboard",
		},
		{
			binding = "Unassigned",
			id = "openCommandPalette.commands",
		},
		{
			binding = "Unassigned",
			id = "openCommandPalette.applications",
		},
		{
			binding = "Unassigned",
			id = "openCommandPalette.files",
		},
		{
			binding = "Left Option+Shift+R",
			id = "raiseAllFloatingWindows",
		},
		{
			binding = "Unassigned",
			id = "toggleFloatingFocus",
		},
		{
			binding = "Unassigned",
			id = "rescueOffscreenWindows",
		},
		{
			binding = "Unassigned",
			id = "toggleFocusedWindowFloating",
		},
		{
			binding = "Unassigned",
			id = "closeFocusedWindow",
		},
		{
			binding = "Control+Left Option+M",
			id = "openMenuAnywhere",
		},
		{
			binding = "Unassigned",
			id = "openSettings",
		},
		{
			binding = "Unassigned",
			id = "openCommunity",
		},
		{
			binding = "Unassigned",
			id = "setWindowMark",
		},
		{
			binding = "Unassigned",
			id = "removeWindowMark",
		},
		{
			binding = "Unassigned",
			id = "toggleInactiveDimming",
		},
		{
			binding = "Unassigned",
			id = "toggleWorkspaceBarVisibility",
		},
		{
			binding = "Unassigned",
			id = "toggleHiddenBarPanel",
		},
		{
			binding = "Left Option+Grave",
			id = "toggleQuakeTerminal",
		},
		{
			binding = "Left Option+Shift+Space",
			id = "toggleWorkspaceLayout",
		},
		{
			binding = "Left Option+Shift+O",
			id = "toggleOverview",
		},
		{
			binding = "Unassigned",
			id = "toggleSystemStats",
		},
	},
	island = {
		enabled = false,
	},
	keyboardModes = {},
	launcher = {
		appFolders = {},
		cliFolders = {},
		entries = {},
		shell = "system",
		shellExecutable = "",
		terminal = "terminal",
	},
	monitorBarOverrides = {},
	monitorBorderOverrides = {},
	monitorDwindleOverrides = {},
	monitorGapOverrides = {
		{
			fullscreenUsesOuterGaps = true,
			id = "E2EA0824-211B-4676-AE4B-EE8E3DB75236",
			monitorDisplayUUID = "5A6862FB-0696-4532-8F9C-C5BD3C54ADB2",
			monitorName = "DELL P2423D",
			outerGapTop = 32,
		},
	},
	monitorNiriOverrides = {},
	monitorOrientationOverrides = {},
	mouseWarp = {
		constrainToArrangement = false,
		crossingAlignment = "proportional",
		enabled = true,
		margin = 1,
	},
	niri = {
		allowOverscroll = false,
		alwaysCenterSingleColumn = false,
		centerFocusedColumn = "onOverflow",
		containerPrimarySpanPresets = {
			0.3333333333333333,
			0.5,
			0.6666666666666666,
		},
		defaultContainerPrimarySpan = 0.5,
		edgeGaps = false,
		edgePeekPercent = 0,
		fitToVisibleContainerCount = false,
		infiniteLoop = false,
		keepExistingWindowWidth = false,
		keepSizeOnUnstack = false,
		keepSizesOnDisplayMove = false,
		keepSizesOnSettingsChange = false,
		keepStripEndsOnScreen = false,
		moveWindowStacksIntoColumn = true,
		overscrollVisibleStripPercent = 5,
		resizeStepPercent = 5,
		showSharedEdgePreviews = false,
		shrinkToFit = false,
		singleWindowFit = "fill",
		visibleContainerCount = 2,
	},
	overview = {
		backdrop = {
			alpha = 0,
			blue = 0.08,
			green = 0.05,
			red = 0.05,
		},
		enabled = true,
		invertScrollDirection = false,
		matchFocusBorder = true,
		mouseScrollSpeed = 1,
		windowBorders = {
			hovered = {
				alpha = 1,
				blue = 1,
				green = 0.6,
				red = 0.4,
			},
			normal = {
				alpha = 0.5,
				blue = 0.35,
				green = 0.3,
				red = 0.3,
			},
			selected = {
				alpha = 1,
				blue = 0.4,
				green = 0.8,
				red = 0.3,
			},
		},
		zoom = 1,
	},
	quakeTerminal = {
		animationDuration = 0.2,
		autoHide = false,
		backgroundBlurRadius = 0,
		backgroundEffect = "standardBlur",
		enabled = true,
		heightPercent = 100,
		kitty = {
			opacity = 1,
			placement = {
				heightPercent = 100,
				position = "right",
				widthPercent = 40,
			},
		},
		monitorMode = "focusedWindow",
		opacity = 1,
		position = "right",
		provider = "kitty",
		widthPercent = 40,
	},
	routing = {
		arrangements = {
			{
				id = "8D52395D-2E69-4110-91A7-B5ED5483905A",
				monitors = {
					{
						gridColumn = 1,
						gridRow = 0,
						monitorDisplayUUID = "5A6862FB-0696-4532-8F9C-C5BD3C54ADB2",
						monitorName = "DELL P2423D",
					},
					{
						gridColumn = 0,
						gridRow = 0,
						monitorDisplayUUID = "37D8832A-2D66-02CA-B9F7-8F30A301B230",
						monitorName = "Built-in Retina Display",
					},
				},
			},
		},
		mode = "custom",
	},
	scratchpads = {
		labels = {},
	},
	shellPermissions = {
		links = {},
		programs = {},
		services = {
			lyrics = true,
			weather = true,
		},
		widgets = {},
	},
	statusBar = {
		enabled = true,
		showAppNames = false,
		showIcon = true,
		showLayout = false,
		showWorkspaceName = false,
		useWorkspaceId = false,
	},
	statusMenu = {
		hiddenControls = {},
		hiddenMenuItems = {},
		showControlHelp = true,
		showControls = true,
		showMenuItems = true,
	},
	windowSwitcher = {
		commandTab = "activeWorkspace",
		enabled = false,
		optionTab = "allWorkspaces",
		order = "omniLayout",
		scope = "allWorkspaces",
		showFooter = true,
	},
	workspaceBar = {
		autoHide = false,
		autoHideHideDelayMilliseconds = 0,
		autoHideRevealDelayMilliseconds = 0,
		backgroundOpacity = 0.1,
		deduplicateAppIcons = false,
		edgeReveal = true,
		enabled = true,
		excludedBundleIDs = {},
		fullWidth = false,
		fullWidthIgnoresDock = false,
		fullWidthNotchMode = "rightOfNotch",
		height = 28,
		hideEmptyWorkspaces = true,
		hideInNativeFullscreen = false,
		hoverPreviewsEnabled = true,
		iconOverrides = {},
		notchActiveZoneWidth = 180,
		notchMode = "moveBelowMenuBar",
		notificationBadgeRefreshIntervalSeconds = 5,
		notificationBadges = "off",
		position = "overlappingMenuBar",
		reserveLayoutSpace = false,
		revealHoldMilliseconds = 200,
		revealModifier = "off",
		showAccentHighlights = true,
		showFloatingWindows = false,
		showItemBackgrounds = true,
		showLabels = true,
		solidBlackBackground = false,
		systemStatsButton = false,
		transparentBackground = true,
		windowLevel = "popup",
		xOffset = 0,
		yOffset = -6,
	},
	workspaces = {
		{
			id = "AD36F001-C57E-41A5-AC1D-DF5249D007F0",
			layoutType = "default",
			monitorAssignment = {
				type = "secondary",
			},
			name = "1",
		},
		{
			id = "454CECD4-5E9D-4ED1-95D7-979D48817F5F",
			layoutType = "default",
			monitorAssignment = {
				type = "secondary",
			},
			name = "2",
		},
		{
			id = "BEB842B5-E894-4791-9FD1-397C3CDD3538",
			layoutType = "default",
			monitorAssignment = {
				type = "secondary",
			},
			name = "3",
		},
		{
			id = "248AA883-2261-4D45-943C-79C0E46A232B",
			layoutType = "default",
			monitorAssignment = {
				type = "secondary",
			},
			name = "4",
		},
		{
			id = "8B8C45D6-CE9E-41D9-BD50-BE4989D5E3DE",
			layoutType = "default",
			monitorAssignment = {
				type = "secondary",
			},
			name = "5",
		},
		{
			id = "5953F2BF-A378-4266-91B2-287174C4FA4D",
			layoutType = "default",
			monitorAssignment = {
				type = "secondary",
			},
			name = "6",
		},
		{
			id = "A7D5E104-6985-4516-8ED5-07F144F2A33D",
			layoutType = "default",
			monitorAssignment = {
				type = "main",
			},
			name = "7",
		},
		{
			id = "0E18F6B0-345A-4078-8B21-33641F07A861",
			layoutType = "default",
			monitorAssignment = {
				type = "main",
			},
			name = "8",
		},
		{
			id = "8D4D711C-2B2F-4FEC-86BF-FA952037738A",
			layoutType = "default",
			monitorAssignment = {
				type = "main",
			},
			name = "9",
		},
		{
			displayName = "0",
			id = "46311F8D-B98B-43ED-A7A5-C4AE83AADAB6",
			layoutType = "default",
			monitorAssignment = {
				type = "main",
			},
			name = "10",
		},
	},
}

return settings
