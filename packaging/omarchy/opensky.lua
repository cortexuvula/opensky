-- Copy the lines you want into ~/.config/hypr/bindings.lua.
-- Change the chords if your keymap already uses them.
o.bind("SUPER + ALT + O", "Open Opensky", "opensky")
o.bind("SUPER + ALT + ESCAPE", "Stop Opensky", "opensky --stop")

-- Optional: Ctrl + Space toggles the bar, like the app's own shortcut.
-- Remove this bind if your keymap already uses Ctrl + Space (for example
-- as a tmux prefix in terminals).
o.bind("CTRL + SPACE", "Toggle Opensky", function()
  -- Toggle on visibility, not focus: the bar can be open while another
  -- window keeps focus. get_window returns nil once the bar is hidden.
  if hl.get_window("title:^Opensky$") then
    hl.exec_cmd("opensky --stop")
  else
    hl.exec_cmd("opensky")
  end
end)

hl.window_rule({
    name = "opensky-bar",
    match = { title = "^Opensky$" },
    float = true,
    pin = true,
    -- The bar draws its own capsule edge; the compositor's active-window
    -- border would draw a square box around the transparent window.
    border_size = 0,
    move = { "monitor_w * 0.5 - window_w * 0.5", 40 },
})
hl.window_rule({
    name = "opensky-annotations",
    match = { title = "^Opensky Overlay$" },
    float = true,
    no_focus = true,
    no_initial_focus = true,
    move = { 0, 0 },
    size = { "monitor_w", "monitor_h" },
})