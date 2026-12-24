-- modules/monitors.lua
-- https://wiki.hypr.land/Configuring/Basics/Monitors/

hl.config({
	xwayland = {
		force_zero_scaling = true,
	},
})

hl.monitor({
	output = "eDP-1",
	mode = "preferred",
	position = "0x0",
	scale = 1.25,
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "preferred",
	position = "auto",
	scale = 1,
	mirror = "eDP-1",
})
