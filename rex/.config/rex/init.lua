local prefix = "ctrl+a"
local function tmux(key, action, args)
	rex.bind(prefix .. ">" .. key, action, args)
end

tmux("e", "pane.split", { direction = "right" })
tmux("v", "pane.split", { direction = "down" })
tmux("c", "client.tab.new")
tmux("r", "client.config.reload")

for key, dir in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
	tmux(key, "pane.focus", { direction = dir })
end

tmux("n", "client.tab.next")
tmux("p", "client.tab.previous")
tmux(",", "client.tab.rename")
tmux("z", "pane.zoom")
tmux("x", "pane.close")
tmux("[", "pane.copy_mode.enter")
tmux("s", "session.switch")
tmux("shift+4", "session.rename") -- $
for i = 1, 9 do
	tmux(tostring(i), "client.tab.goto", { index = i })
end
tmux(prefix, "pane.send_key", { key = prefix })

rex.mode("resize", { exclusive = true })
tmux("shift+r", "client.mode.enter", { name = "resize" })
for key, dir in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
	rex.bind("resize/" .. key, "pane.resize", { direction = dir })
	rex.bind("resize/shift+" .. key, "pane.resize", { direction = dir, amount = 15 })
end
rex.bind("resize/=", "pane.balance")

tmux("g", "pane.new_floating")
tmux("m", "pane.minimize_floating")
tmux("shift+m", "pane.minimize_all_floating")
tmux("t", "client.quick_terminal.toggle")
