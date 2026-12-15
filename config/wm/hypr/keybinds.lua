local mod = "SUPER"
local terminal = "foot"
local launch_with_class = "foot -a"
local fileManager = "nautilus --new-window"
local menu = "wofi --show"
local scripts_dir = os.getenv("HOME") .. "/.dotfiles/scripts"

hl.bind({ mods = { mod }, key = "mouse:272", desc = "Move Window", dispatcher = "movewindow", mouse = true })
hl.bind({ mods = { mod }, key = "mouse:273", desc = "Resize Window", dispatcher = "resizewindow", mouse = true })

hl.bind({ mods = { "ALT" }, key = "TAB", desc = "Cycle windows", dispatcher = "cyclenext", ["repeat"] = true })

hl.bind({ mods = { mod }, key = "W", desc = "Close active", dispatcher = "killactive" })
hl.bind({ mods = { mod }, key = "Q", desc = "Exit", dispatcher = "exit" })
hl.bind({ mods = { mod }, key = "RETURN", desc = "Terminal", dispatcher = "exec", arg = terminal })
hl.bind({ mods = { mod }, key = "O", desc = "dmenu", dispatcher = "exec", arg = menu .. " drun --allow-images" })

hl.bind({
	mods = { mod },
	key = "P",
	desc = "scripts dmenu",
	dispatcher = "exec",
	arg = scripts_dir .. "/999_dmenu_script.sh " .. scripts_dir .. "/",
})
hl.bind({
	mods = { mod },
	key = "V",
	desc = "Clipboard history",
	dispatcher = "exec",
	arg = launch_with_class .. " clipse -e 'clipse'",
})
hl.bind({
	mods = { mod },
	key = "F1",
	desc = "HELP",
	dispatcher = "exec",
	arg = launch_with_class .. " help_window -e 'kbhelper.sh'",
})
hl.bind({ mods = { mod, "ALT" }, key = "l", desc = "Lock", dispatcher = "exec", arg = "hyprlock" })

hl.bind({ mods = { mod }, key = "T", desc = "Floating", dispatcher = "togglefloating" })
hl.bind({ mods = { mod }, key = "KP_Add", desc = "Fullscreen", dispatcher = "fullscreen", arg = "1" })
hl.bind({ mods = { mod }, key = "F11", desc = "Ultra FS", dispatcher = "fullscreen", arg = "0" })

hl.bind({ mods = { mod }, key = "j", desc = "go down", dispatcher = "movefocus", arg = "d" })
hl.bind({ mods = { mod }, key = "k", desc = "go up", dispatcher = "movefocus", arg = "u" })
hl.bind({ mods = { mod }, key = "h", desc = "go left", dispatcher = "movefocus", arg = "l" })
hl.bind({ mods = { mod }, key = "l", desc = "go right", dispatcher = "movefocus", arg = "r" })

hl.bind({ mods = { mod, "SHIFT" }, key = "j", desc = "move d", dispatcher = "movewindow", arg = "d" })
hl.bind({ mods = { mod, "SHIFT" }, key = "k", desc = "move u", dispatcher = "movewindow", arg = "u" })
hl.bind({ mods = { mod, "SHIFT" }, key = "h", desc = "move l", dispatcher = "movewindow", arg = "l" })
hl.bind({ mods = { mod, "SHIFT" }, key = "l", desc = "move r", dispatcher = "movewindow", arg = "r" })

hl.bind({
	mods = { mod, "CTRL" },
	key = "j",
	desc = "resize d",
	dispatcher = "resizeactive",
	arg = "0 40",
	["repeat"] = true,
})
hl.bind({
	mods = { mod, "CTRL" },
	key = "k",
	desc = "resize u",
	dispatcher = "resizeactive",
	arg = "0 -40",
	["repeat"] = true,
})
hl.bind({
	mods = { mod, "CTRL" },
	key = "h",
	desc = "resize l",
	dispatcher = "resizeactive",
	arg = "-40 0",
	["repeat"] = true,
})
hl.bind({
	mods = { mod, "CTRL" },
	key = "l",
	desc = "resize r",
	dispatcher = "resizeactive",
	arg = "40 0",
	["repeat"] = true,
})

for i = 1, 9 do
	local key = tostring(i)
	local ws = tostring(i)
	hl.bind({ mods = { mod }, key = key, desc = "goto WS", dispatcher = "workspace", arg = ws })
	hl.bind({ mods = { mod, "SHIFT" }, key = key, desc = "Move Window to", dispatcher = "movetoworkspace", arg = ws })
end

hl.bind({ mods = { mod }, key = "0", desc = "goto WS", dispatcher = "workspace", arg = "10" })
hl.bind({ mods = { mod, "SHIFT" }, key = "0", desc = "Move Window to", dispatcher = "movetoworkspace", arg = "10" })
hl.bind({ mods = { mod }, key = "TAB", desc = "Next Workspace", dispatcher = "workspace", arg = "previous" })
