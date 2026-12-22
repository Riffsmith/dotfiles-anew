-- ██╗    ██╗██╗███╗   ██╗██████╗  ██████╗ ██╗    ██╗██████╗ ██╗   ██╗██╗     ███████╗
-- ██║    ██║██║████╗  ██║██╔══██╗██╔═══██╗██║    ██║██╔══██╗██║   ██║██║     ██╔════╝
-- ██║ █╗ ██║██║██╔██╗ ██║██║  ██╗██║   ██║██║ █╗ ██║██████╔╝██║   ██║██║     █████╗
-- ██║███╗██║██║██║╚██╗██║██║  ██║██║   ██║██║███╗██║██╔══██╗██║   ██║██║     ██╔══╝
-- ╚███╔███╔╝██║██║ ╚████║██████╔╝╚██████╔╝╚███╔███╔╝██║  ██║╚██████╔╝███████╗███████╗
--  ╚══╝╚══╝ ╚═╝╚═╝  ╚═══╝╚═════╝  ╚═════╝  ╚══╝╚══╝ ╚═╝  ╚═╝ ╚═════╝╚══════╝╚══════╝
------------------------------------------------------------------------------------

-- Ignore maximize requests from apps. You'll probably like this.
hl.window_rule({
	name = "windowrule-1",
	suppress_event = "maximize",
	match = { class = ".*" },
})

-- Fix some dragging issues with XWayland
hl.window_rule({
	name = "windowrule-2",
	no_focus = true,
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
})

-- Disable blur for floating XWayland window
hl.window_rule({
	name = "windowrule-3",
	no_blur = true,
	match = {
		xwayland = true,
		float = true,
	},
})

-- Float the Yazi file chooser
hl.window_rule({
	name = "termfilechooser-float",
	match = {
		class = "^kitty$",
		title = "^termfilechooser$",
	},
	float = true,
	center = true,
	size = "70% 70%",
})
