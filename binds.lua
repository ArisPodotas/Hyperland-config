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
hl.bind("SUPER + U", hl.dsp.window.float({ action = "toggle" }), {description = "Toggle window floating/tiling"})
hl.bind("SUPER + SHIFT + F", hl.dsp.exec_cmd("omarchy-hyprland-window-tiled-fullscreen-toggle"), {description = "Tiled full screen"})
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }), {description = "Full screen"})
hl.bind("SUPER + SHIFT + H", hl.dsp.focus({ direction = "l" }), {description = "Focus left window"})
hl.bind("SUPER + SHIFT + L", hl.dsp.focus({ direction = "r" }), {description = "Focus right window"})
hl.bind("SUPER + SHIFT + K", hl.dsp.focus({ direction = "u" }), {description = "Focus above window"})
hl.bind("SUPER + SHIFT + J", hl.dsp.focus({ direction = "d" }), {description = "Focus below window"})
hl.bind("SUPER + code:20", hl.dsp.window.resize({ x = -100, y = 0, relative = true }), {description = "Expand window left"})
hl.bind("SUPER + code:21", hl.dsp.window.resize({ x = 100, y = 0, relative = true }), {description = "Shrink window left"})
hl.bind("SUPER + SHIFT + code:20", hl.dsp.window.resize({ x = 0, y = -100, relative = true }), {description = "Shrink window up"})
hl.bind("SUPER + SHIFT + code:21", hl.dsp.window.resize({ x = 0, y = 100, relative = true }), {description = "Expand window down"})
hl.bind("SUPER + LEFT", hl.dsp.window.swap({ direction = "l" }), {description = "Focus left window"})
hl.bind("SUPER + RIGHT", hl.dsp.window.swap({ direction = "r" }), {description = "Focus right window"})
hl.bind("SUPER + UP", hl.dsp.window.swap({ direction = "u" }), {description = "Focus up window"})
hl.bind("SUPER + DOWN", hl.dsp.window.swap({ direction = "d" }), {description = "Focus down window"})

-- omarchy menus
o.bind("SUPER + ESCAPE", "System menu", { menu = "system" })
hl.bind("SUPER + Z", hl.dsp.exec_cmd("omarchy-menu-keybindings"), {description = "Show key bindings"})
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("omarchy menu"), {description = "Omarchy menu"})
hl.bind("SUPER + C", hl.dsp.exec_cmd("omarchy-shell shell toggle omarchy.clipboard"), {description = "Clipboard manager"})
hl.bind("SUPER + I", hl.dsp.exec_cmd("omarchy-hyprland-workspace-layout-toggle"), {description = "Toggle workspace layout"})
hl.bind("SUPER + Q", hl.dsp.exec_cmd("omarchy-menu toggle background"), {description = "Background switcher"})
hl.bind("SUPER + X", hl.dsp.exec_cmd("omarchy-menu toggle theme"), {description = "Theme menu"})
hl.bind("SUPER + SHIFT + SPACE", hl.dsp.exec_cmd("omarchy toggle bar"), {description = "Toggle top bar"})
hl.bind("SUPER + BACKSPACE", hl.dsp.exec_cmd("omarchy-hyprland-window-transparency-toggle"), {desciption = "Toggle transparency on a window"})

-- notifications
o.bind("SUPER + comma", "Dismiss, invoke, or focus last notification", { ipc = "notifications.act" })
o.bind("SUPER + SHIFT + comma", "Dismiss all notifications", { ipc = "notifications.dismissAll" })
o.bind("SUPER + CTRL + comma", "Control notifications with the keyboard", { ipc = "notifications.keyboard" })
o.bind("SUPER + ALT + comma", "Dismiss last notification", { ipc = "notifications.dismissOne" })
o.bind("SUPER + PERIOD", "Open notification history", { ipc = "notifications.showHistory" })
-- hl.bind_toggle("SUPER + CTRL + ALT + comma", hl.dsp.exec_cmd("notification-silencing"), {description = "Toggle silencing notifications"})

-- Screencaps
hl.bind("PRINT", hl.dsp.exec_cmd("omarchy-capture-screenshot"), {description = "Screenshot"})
hl.bind("ALT + PRINT", hl.dsp.exec_cmd("omarchy-capture-screenrecording --stop-recording || omarchy-menu toggle trigger.capture.screenrecord"), {description = "Screenrecording"})
-- hl.bind("SUPER + ALT + code:34", hl.dsp.exec_cmd("omarchy-capture-webcam-resize smaller"), {description = "Make webcam overlay smaller"})
-- hl.bind("SUPER + ALT + code:35", hl.dsp.exec_cmd("omarchy-capture-webcam-resize larger"), {description = "Make webcam overlay larger"})
hl.bind("SUPER + PRINT", hl.dsp.exec_cmd("hyprpicker -a -n -r"), {description = "Color picker"})
hl.bind("SUPER + CTRL + PRINT", hl.dsp.exec_cmd("omarchy-capture-text"), {description = "Extract text (OCR) from screenshot"})

-- hl.bind("SUPER + CTRL + PERIOD", hl.dsp.exec_cmd("omarchy-transcode"), {description = "Transcode"}) -- Transcode videos

-- Reminders
o.bind("SUPER + R", "Set reminder", { menu = "reminder-set" })
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("omarchy-reminder show"), {description = "Show reminders"})
hl.bind("SUPER + CTRL + R", hl.dsp.exec_cmd("omarchy-reminder clear"), {description = "Clear reminders"})

-- bar
for panel = 1, 9 do
  hl.bind(
    "SUPER + CTRL + code:" .. tostring(panel + 9),
    hl.dsp.exec_cmd("omarchy-shell -q shell togglePanelAt right " .. panel),
    {description = "Bar panel " .. panel}
  )
end

for workspace = 1, 10 do
    local key = "code:" .. tostring(workspace + 9 )
    hl.bind("SUPER + " .. key, hl.dsp.focus({workspace = workspace}), {description = "Switch to workspace " .. workspace})
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = workspace }), {description = "Move window to workspace " .. workspace})
    -- hl.bind("SUPER + SHIFT + ALT + " .. key, hl.dsp.window.move({workspace = workspace, follow = false}), {description = "Move window silently to workspace " .. workspace})
end

-- Don't think its needed now that we disabled the default monitor setup
-- for workspace = 16, 20 do
--     local key = "code:" .. tostring(workspace + 9 - 10)
--     hl.bind("SUPER + " .. key, hl.dsp.focus({workspace = workspace}), {description = "Switch to workspace " .. workspace})
--     hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = workspace }), {description = "Move window to workspace " .. workspace})
--     -- hl.bind("SUPER + SHIFT + ALT + " .. key, hl.dsp.window.move({workspace = workspace, follow = false}), {description = "Move window silently to workspace " .. workspace})
-- end

hl.bind("SUPER + CTRL + L", hl.dsp.exec_cmd("omarchy-system-lock"), {description = "Lock system"})

-- Apps
hl.bind("SUPER + E", hl.dsp.exec_cmd("uwsm app -- nautilus --new-window"), {description = "File manager"})
hl.bind("SUPER + N", hl.dsp.exec_cmd("omarchy-launch-editor"), {description = "Launch Editor"})
hl.bind("SUPER + T", hl.dsp.exec_cmd("omarchy-launch-terminal -e btop"), {description = "Activity"})
-- hl.bind("SUPER + D", hl.dsp.exec_cmd("omarchy-launch-terminal -e lazydocker"), {description = "Docker"})
hl.bind("SUPER + O", hl.dsp.exec_cmd("opera"), {description = "Opera"})
hl.bind("SUPER + B", hl.dsp.exec_cmd("omarchy-launch-browser"), {description = "Browser"})
hl.bind("SUPER + SHIFT + B", hl.dsp.exec_cmd("omarchy-launch-browser --private"), {descriptin = "Browser (private)"})
hl.bind("SUPER + SHIFT + O", hl.dsp.exec_cmd("opera --private"), {description = "Opera Private"})
hl.bind("SUPER + S", hl.dsp.exec_cmd("obs"), {descrption = "OBS"})
hl.bind("SUPER + A", hl.dsp.exec_cmd("omarchy-launch-webapp \"https://chatgpt.com\""), {description = "ChatGPT"})
hl.bind("SUPER + SHIFT + A", hl.dsp.exec_cmd("omarchy-launch-webapp \"https://grok.com\""), {description = "Grok"})

-- Mouse
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true, auto_consuming = true})
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true, auto_consuming = true})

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
hl.bind("SUPER + SHIFT + Z", function()
  hl.config({ cursor = { zoom_factor = 1 } })
end, {descriptio = "Reset zoom"})
hl.bind("SHIFT + mouse_down", function() zoom(0.3) end, {description = "Zoom In", auto_consuming = true})
hl.bind("SHIFT + mouse_up", function() zoom(-0.3) end, {description = "Zoom Out", auto_consuming = true})

hl.bind("SUPER + M", hl.dsp.exec_cmd("omarchy-audio-output-volume mute-toggle"), {description = "Mute", locked = true })
