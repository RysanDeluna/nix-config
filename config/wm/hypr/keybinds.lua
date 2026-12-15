local mod = "SUPER"
local terminal = "foot"
local launch_with_class = "foot -a"
local fileManager = "nautilus --new-window"
local menu = "wofi --show"
local scripts_dir = os.getenv("HOME") .. "/.dotfiles/scripts"

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { description = "Drag window" })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { description = "Resize window" })

--hl.bind({ mods = { "ALT" }, key = "TAB", desc = "Cycle windows", dispatcher = "cyclenext", ["repeat"] = true })

hl.bind("ALT + TAB", hl.dsp.window.cycle_next(), { description = "Cycle" })

hl.bind("SUPER + W", hl.dsp.window.kill(), { description = "Kill it" })
hl.bind("SUPER + Q", hl.dsp.exit(), { description = "Exit." })
hl.bind(
	"SUPER + E",
	hl.dsp.exec_cmd(terminal, { float = true, move = { 2, 10 }, size = { "monitor_w * 0.4", "monitor_h = 0.2" } })
)
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind("SUPER + RETURN", hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + O", hl.dsp.exec_cmd(menu .. " drun --allow-images", { float = true, center = true }))
hl.bind("SUPER + P", hl.dsp.exec_cmd(scripts_dir .. "/999_dmenu_script.sh " .. scripts_dir .. "/"))
hl.bind("SUPER + V", hl.dsp.exec_cmd("clipse", { float = true, center = true, size = "720 512" }))
hl.bind("SUPER + ALT + L", hl.dsp.exec_cmd("hyprlock"))

hl.bind("SUPER + F", hl.dsp.window.float())
hl.bind("SUPER + KP_Add", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind("SUPER + F11", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

hl.bind("SUPER + J", hl.dsp.focus({ direction = "down" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + H", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + L", hl.dsp.focus({ direction = "right" }))

hl.bind("SUPER + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind("SUPER + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + SHIFT + L", hl.dsp.window.move({ direction = "right" }))

hl.bind("SUPER + CTRL + J", hl.dsp.window.resize({ x = 0, y = 20, relative = true }))
hl.bind("SUPER + CTRL + K", hl.dsp.window.resize({ x = 0, y = -20, relative = true }))
hl.bind("SUPER + CTRL + H", hl.dsp.window.resize({ x = -20, y = 0, relative = true }))
hl.bind("SUPER + CTRL + L", hl.dsp.window.resize({ x = 20, y = 0, relative = true }))

for i = 1, 9 do
	local key = tostring(i)
	local ws = tostring(i)
	hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = ws }))
	hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = ws }))
end

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})
--hl.bind({
--	mods = { mod },
--	key = "F1",
--	desc = "HELP",
--	dispatcher = "exec",
--	arg = launch_with_class .. " help_window -e 'kbhelper.sh'",
--})
--
--hl.bind({
--	mods = { mod, "CTRL" },
--	key = "j",
--	desc = "resize d",
--	dispatcher = "resizeactive",
--	arg = "0 40",
--	["repeat"] = true,
--})
--hl.bind({
--	mods = { mod, "CTRL" },
--	key = "k",
--	desc = "resize u",
--	dispatcher = "resizeactive",
--	arg = "0 -40",
--	["repeat"] = true,
--})
--hl.bind({
--	mods = { mod, "CTRL" },
--	key = "h",
--	desc = "resize l",
--	dispatcher = "resizeactive",
--	arg = "-40 0",
--	["repeat"] = true,
--})
--hl.bind({
--	mods = { mod, "CTRL" },
--	key = "l",
--	desc = "resize r",
--	dispatcher = "resizeactive",
--	arg = "40 0",
--	["repeat"] = true,
--})
--
--
--hl.bind({ mods = { mod }, key = "0", desc = "goto WS", dispatcher = "workspace", arg = "10" })
--hl.bind({ mods = { mod, "SHIFT" }, key = "0", desc = "Move Window to", dispatcher = "movetoworkspace", arg = "10" })
--hl.bind({ mods = { mod }, key = "TAB", desc = "Next Workspace", dispatcher = "workspace", arg = "previous" })
