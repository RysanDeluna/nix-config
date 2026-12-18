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

hl.on("window.open", function(w)
	if w.class ~= "firefox" then
		return
	end
	if w.initial_title ~= "Mozilla Firefox" then
		return
	end

	local ff_windows = hl.get_windows({ class = "firefox" })
	if #ff_windows <= 1 then
		return
	end

	hl.dispatch(hl.dsp.window.float({ action = "set", window = w }))

	local sub
	sub = hl.on("window.title", function(tw)
		if tw.address ~= w.address then
			return
		end
		if
			tw.title == ""
			or tw.title == "Mozilla Firefox"
			or tw.title == "about:blank"
			or tw.title:match("^about:.*Mozilla Firefox$")
		then
			return
		end

		sub:remove()

		if tw.title:match("^Extension:") then
			hl.dispatch(hl.dsp.window.resize({ x = 800, y = 600, window = tw }))
			hl.dispatch(hl.dsp.window.center({ window = tw }))
			hl.dispatch(hl.dsp.focus({ window = tw }))
		else
			hl.dispatch(hl.dsp.window.float({ action = "unset", window = tw }))
		end
	end)
end)
