-- Network manager
hl.window_rule({
	match = { class = "nm-connection-editor" },
	float = true,
	move = { "monitor_w - 20", "monitor_h * 0.05" },
})

-- Pwvucontrol
hl.window_rule({
	match = { class = "com.saivert.pwvucontrol" },
	float = true,
	size = "1079 350",
	move = "515 40",
})

-- Clipse
hl.window_rule({
	match = { class = "clipse" },
	float = true,
	size = { "monitor_w * 0.7", "monitor_h * 0.7" },
})

-- Help Keyboard
hl.window_rule({
	match = { class = "help_window" },
	float = true,
	size = { "monitor_w * 0.7", "monitor_h * 0.7" },
})

-- Put stuff under the cursor
hl.window_rule({
	match = { class = ".*Nautilus.*" },
	float = true,
	move = { "cursor_x - (window_w * 0.5)", "cursor_y - (window_h * 0.5)" },
})
hl.window_rule({
	match = { initial_title = ".*Image Viewer.*" },
	float = true,
	move = { "cursor_x - (window_w * 0.5)", "cursor_y - (window_h * 0.5)" },
})
hl.window_rule({
	match = { initial_title = ".*Open.*" },
	float = true,
	move = { "cursor_x - (window_w * 0.5)", "cursor_y - (window_h * 0.5)" },
})

-- Pop-up configs
hl.window_rule({
	match = { initial_title = "(?i).*(tray|settings).*" },
	float = true,
	size = { "monitor_w * 0.7", "monitor_h * 0.7" },
})
