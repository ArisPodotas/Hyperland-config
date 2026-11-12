-- Integral
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("omarchy-launch-terminal"), {description = "Terminal"})

-- Windows
hl.bind("SUPER + W", hl.dsp.window.close(), {descriptin = "Close window"})
hl.bind("ALT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.bring_to_top())
end, {description = "Change Focus"})
hl.bind("SUPER + Tab", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + SHIFT + Tab", hl.dsp.focus({ workspace = "e-1" }))
o.bind("SUPER + code:20", "Expand window left", hl.dsp.window.resize({ x = -100, y = 0, relative = true }))
o.bind("SUPER + code:21", "Shrink window left", hl.dsp.window.resize({ x = 100, y = 0, relative = true }))
o.bind("SUPER + SHIFT + code:20", "Shrink window up", hl.dsp.window.resize({ x = 0, y = -100, relative = true }))
o.bind("SUPER + SHIFT + code:21", "Expand window down", hl.dsp.window.resize({ x = 0, y = 100, relative = true }))
hl.bind("SUPER + U", hl.dsp.window.float({ action = "toggle" }), {description = "Toggle window floating/tiling"})
o.bind("SUPER + F", "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind("SUPER + SHIFT + F", hl.dsp.exec_cmd("omarchy-hyprland-window-tiled-fullscreen-toggle"), {description = "Tiled full screen"})
hl.bind("SUPER + SHIFT + H", hl.dsp.focus({ direction = "l" }), {description = "Focus left window"})
hl.bind("SUPER + SHIFT + L", hl.dsp.focus({ direction = "r" }), {description = "Focus right window"})
hl.bind("SUPER + SHIFT + K", hl.dsp.focus({ direction = "u" }), {description = "Focus above window"})
hl.bind("SUPER + SHIFT + J", hl.dsp.focus({ direction = "d" }), {description = "Focus below window"})

-- omarchy menus
hl.bind("SUPER + Z", hl.dsp.exec_cmd("omarchy-menu-keybindings"), {description = "Show key bindings"})
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("omarchy menu"), {description = "Omarchy menu"})
hl.bind("SUPER + C", hl.dsp.exec_cmd("omarchy-shell shell toggle omarchy.clipboard"), {description = "Clipboard manager"})
hl.bind("SUPER + I", hl.dsp.exec_cmd("omarchy-hyprland-workspace-layout-toggle"), {description = "Toggle workspace layout"})
hl.bind("SUPER + Q", hl.dsp.exec_cmd("omarchy-menu toggle background"), {description = "Background switcher"})
hl.bind("SUPER + X", hl.dsp.exec_cmd("omarchy-menu toggle theme"), {description = "Theme menu"})
-- hl.bind("SUPER + S", hl.dsp.exec_cmd("omarchy-menu toggle apps"), {description = "Apps menu"})
o.bind_toggle("SUPER + SHIFT + SPACE", "Toggle top bar", "bar")
o.bind("SUPER + BACKSPACE", "Toggle transparency on a window", "omarchy-hyprland-window-transparency-toggle")

-- notifications
-- o.bind("SUPER + comma", "Dismiss, invoke, or focus last notification", { ipc = "notifications.act" })
-- o.bind("SUPER + SHIFT + comma", "Dismiss all notifications", { ipc = "notifications.dismissAll" })
-- o.bind("SUPER + CTRL + comma", "Control notifications with the keyboard", { ipc = "notifications.keyboard" })
-- o.bind("SUPER + ALT + comma", "Dismiss last notification", { ipc = "notifications.dismissOne" })
-- o.bind("SUPER + SHIFT + ALT + comma", "Open notification history", { ipc = "notifications.showHistory" })
-- o.bind_toggle("SUPER + CTRL + ALT + comma", "Toggle silencing notifications", "notification-silencing")

-- Screencaps
o.bind("PRINT", "Screenshot", "omarchy-capture-screenshot")
o.bind("SUPER + CTRL + ALT + C", "Screenshot", "omarchy-capture-screenshot")
o.bind("ALT + PRINT", "Screenrecording", "omarchy-capture-screenrecording --stop-recording || omarchy-menu toggle trigger.capture.screenrecord")
o.bind("SUPER + ALT + code:34", "Make webcam overlay smaller", "omarchy-capture-webcam-resize smaller")
o.bind("SUPER + ALT + code:35", "Make webcam overlay larger", "omarchy-capture-webcam-resize larger")
o.bind("SUPER + PRINT", "Color picker", "pkill hyprpicker || hyprpicker -a")
o.bind("SUPER + CTRL + PRINT", "Extract text (OCR) from screenshot", "omarchy-capture-text")

-- ?????
-- o.bind("SUPER + CTRL + PERIOD", "Transcode", "omarchy-transcode")

-- Reminders
o.bind("SUPER + CTRL + R", "Set reminder", { menu = "reminder-set" })
o.bind("SUPER + CTRL + ALT + R", "Show reminders", "omarchy-reminder show")
o.bind("SUPER + SHIFT + CTRL + R", "Clear reminders", "omarchy-reminder clear")

-- bar
for panel = 1, 9 do
  o.bind(
    "SUPER + CTRL + code:" .. tostring(panel + 9),
    "Bar panel " .. panel,
    "omarchy-shell -q shell togglePanelAt right " .. panel
  )
end

o.bind("SUPER + CTRL + L", "Lock system", "omarchy-system-lock")

-- Apps
hl.bind("SUPER + E", hl.dsp.exec_cmd("uwsm app -- nautilus --new-window"), {description = "File manager"})
hl.bind("SUPER + N", hl.dsp.exec_cmd("omarchy-launch-editor"), {description = "Launch Editor"})
hl.bind("SUPER + T", hl.dsp.exec_cmd("omarchy-launch-terminal -e btop"), {description = "Activity"})
-- hl.bind("SUPER + D", hl.dsp.exec_cmd("omarchy-launch-terminal -e lazydocker"), {description = "Docker"})
hl.bind("SUPER + O", hl.dsp.exec_cmd("opera"), {description = "Opera"})
hl.bind("SUPER + B", hl.dsp.exec_cmd("omarchy-launch-browser"), {description = "Browser"})
hl.bind("SUPER + SHIFT + B", hl.dsp.exec_cmd("omarchy-launch-browser --private"), {descriptin = "Browser (private)"})
hl.bind("SUPER + SHIFT + O", hl.dsp.exec_cmd("opera --private"), {description = "Opera Private"})
hl.bind("SUPER + R", hl.dsp.exec_cmd("obs"), {descrption = "OBS"})
hl.bind("SUPER + A", hl.dsp.exec_cmd("omarchy-launch-webapp \"https://chatgpt.com\""), {description = "ChatGPT"})
hl.bind("SUPER + SHIFT + A", hl.dsp.exec_cmd("omarchy-launch-webapp \"https://grok.com\""), {description = "Grok"})

-- Mouse
hl.bind("SHIFT + mouse:272", hl.dsp.window.drag(), { mouse = true, auto_consuming = true})
hl.bind("SHIFT + mouse:273", hl.dsp.window.resize(), { mouse = true, auto_consuming = true})

local cursor_step = 18

local function move_cursor(dx, dy)
    local pos = hl.get_cursor_pos()
    hl.dispatch(hl.dsp.cursor.move({
        x = pos.x + dx,
        y = pos.y + dy,
    }))
end

hl.bind("SUPER + H", function()
    move_cursor(-cursor_step, 0)
end, {description = "Move cursor left", repeating = true})
hl.bind("SUPER + J", function()
    move_cursor(0, cursor_step)
end, {description = "Move cursor down", repeating = true})
hl.bind("SUPER + K", function()
    move_cursor(0, -cursor_step)
end, {description = "Move cursor up", repeating = true})
hl.bind("SUPER + L", function()
    move_cursor(cursor_step, 0)
end, {description = "Move cursor right", repeating = true})

---@param button string
---@return nil
local function mouse_click(button)
    hl.dispatch(hl.dsp.send_key_state({
        key = button,
        state = "down",
        mods = "SUPER"
    }))
    hl.dispatch(hl.dsp.send_key_state({
        key = button,
        state = "up",
        mods = "SUPER"
    }))
end

-- would need a new bind now that y is youtube
hl.bind("SUPER + Y", function()
    mouse_click("mouse:272")
end, {description = "Left click"})
hl.bind("SUPER + SHIFT + Y", function()
    mouse_click("mouse:273")
end, {description = "Right click"})

---@param offset number
---@return nil
local function zoom(offset)
    local current = hl.get_config("cursor.zoom_factor")
    if offset ~= nil then
        current = current + offset
    end
    -- current = math.max(MIN_ZOOM, math.min(MAX_ZOOM, current))
    hl.config({ cursor = { zoom_factor = current } })
end

hl.bind("SUPER + V", function()
    zoom(1)
end, {description = "Zoom In", auto_consuming = true})
hl.bind("SUPER + SHIFT + V", function()
    zoom(-1)
end, {description = "Zoom Out", auto_consuming = true})
o.bind("SUPER + SHIFT + Z", "Reset zoom", function()
  hl.config({ cursor = { zoom_factor = 1 } })
end)
hl.bind("SHIFT + mouse_down", function() zoom(0.3) end, {description = "Zoom In", auto_consuming = true})
hl.bind("SHIFT + mouse_up", function() zoom(-0.3) end, {description = "Zoom Out", auto_consuming = true})

o.bind("SUPER + M", "Mute", "omarchy-audio-output-volume mute-toggle", { locked = true })
