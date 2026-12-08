-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
omarchy_default_bindings = false

-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Disable weird workspace monitor bind
omarchy_monitor_panel_settings = false

hl.config(
    {
        general = {
            resize_on_border = true,
            extend_border_grab_area = 20,
            hover_icon_on_border = true,
            -- Use master layout instead of dwindle
            layout = 'master',  -- Auto tile within screen
            -- No gaps between windows
            gaps_in = 5,
            gaps_out = 10,
        },
        decoration = {
            -- Use round window corners
            rounding = 15,
            active_opacity = 1,
            inactive_opacity = 1,
            fullscreen_opacity = 1,
            blur = {
                enabled = true,
                size = 5,
                passes = 2,
                noise = 0.047, -- 0.0117
                contrast = 1.4, -- 0.8916
                brightness = 0.90,
                vibrancy = 0.0
            },
            shadow = {
                enabled = false,
            },
        },
        binds = {
            scroll_event_delay = 10,   -- in ms
            pass_mouse_when_bound = true,
        },
        cursor = {
            zoom_rigid = true,
            zoom_detached_camera = false,
        },
        input = {
            -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
            kb_layout = "us,gr",
            kb_options = "caps:lock,grp:alt_shift_toggle",
            -- Change speed of keyboard repeat
            repeat_rate = 70,
            repeat_delay = 240,
            -- Start with numlock on by default
            numlock_by_default = false,
            -- Increase sensitity for mouse/trackpack (default: 0)
            -- sensitivity = 0.35
            touchpad = {
                -- Use natural (inverse) scrolling (You go up it goes down)
                natural_scroll = true,
                -- Use two-finger clicks for right-click instead of lower-right corner
                -- clickfinger_behavior = true
                -- Control the speed of your scrolling
                scroll_factor = 0.4,
            }
        },
        misc = {
            middle_click_paste = false,
            key_press_enables_dpms = true,
            mouse_move_enables_dpms = true,
        }
    }
)

hl.curve("overshoot", { type = "bezier", points = { {0.5, 0.9}, {0.1, 1.1} } } )
hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = 'overshoot', curve = "default", style = "slidefade 20%" })
-- hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 3, bezier = "easeOutQuint", style = "slide top" })
-- hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 2, bezier = "easeInOutCubic", style = "slide bottom" })
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1.0 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 3.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "fadeSwitch", enabled = false })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })

require('monitors')

-- Setting a moving wallpaper
-- exec-once = mpvpaper -o "no-audio loop" eDP-1 ~/Wallpapers/DanDaDanedited.webm

-- Startup
hl.on("hyprland.start", function ()
    hl.dsp.focus({workspace = 20})
    hl.exec_cmd('omarchy-launch-editor')
end)

require('binds')

-- hl.env("GTK_IM_MODULE", "fcitx")
hl.env("QT_IM_MODULE", "fcitx")
hl.env("XMODIFIERS", "@im=fcitx")
-- hl.dsp.exec_cmd("fcitx5 -d")
