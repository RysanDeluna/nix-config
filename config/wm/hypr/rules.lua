-- Network manager
hl.windowRule({
	match = { class = "nm-connection-editor" },
	float = true,
	move = { "monitor_w - 20", "monitor_h * 0.05" },
})

-- Pwvucontrol
hl.windowRule({
	match = { class = "com.saivert.pwvucontrol" },
	float = true,
	size = "1079 350",
	move = "515 40",
})

-- Clipse
hl.windowRule({
	match = { class = "clipse" },
	float = true,
	size = { "monitor_w * 0.7", "monitor_h * 0.7" },
})

-- Help Keyboard
hl.windowRule({
	match = { class = "help_window" },
	float = true,
	size = { "monitor_w * 0.7", "monitor_h * 0.7" },
})

-- Put stuff under the cursor
hl.windowRule({
	match = { class = ".*Nautilus.*" },
	float = true,
	move = { "cursor_x - (window_w * 0.5)", "cursor_y - (window_h * 0.5)" },
})
hl.windowRule({
	match = { initialTitle = ".*Image Viewer.*" },
	float = true,
	move = { "cursor_x - (window_w * 0.5)", "cursor_y - (window_h * 0.5)" },
})
hl.windowRule({
	match = { initialTitle = ".*Open.*" },
	float = true,
	move = { "cursor_x - (window_w * 0.5)", "cursor_y - (window_h * 0.5)" },
})

-- Pop-up configs
hl.windowRule({
	match = { initialTitle = "(?i).*(tray|settings).*" },
	float = true,
	size = { "monitor_w * 0.7", "monitor_h * 0.7" },
})
