hl.on("monitor.added", function(monitor)
	if monitor.name == "HDMI-A-1" then
		hl.timer(function()
			hl.monitor({
				output = "eDP-1",
				mode = "preferred",
				position = "auto",
				scale = 1,
				disabled = true,
			})

			hl.dispatch(hl.dsp.workspace.move({
				workspace = "1",
				monitor = "HDMI-A-1",
			}))

			hl.dispatch(hl.dsp.focus({ workspace = 1 }))
		end, { timeout = 500, type = "oneshot" })
	end
end)

hl.on("monitor.removed", function(monitor)
	if monitor.name == "HDMI-A-1" then
		hl.timer(function()
			hl.monitor({
				output = "eDP-1",
				mode = "preferred",
				position = "auto",
				scale = 1,
				disabled = false,
			})

			hl.dispatch(hl.dsp.focus({ workspace = 1 }))
		end, { timeout = 500, type = "oneshot" })
	end
end)
