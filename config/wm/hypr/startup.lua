hl.on("hyprland.start", function()
	hl.exec_cmd("waypaper --restore")
	hl.exec_cmd("waybar")
	hl.exec_cmd("mako & nm-applet --indicator & flameshot")
end)

hl.monitor({ output = "eDP-1", mode = "1920x1080@120", position = "0x0", scale = 1.2 })
