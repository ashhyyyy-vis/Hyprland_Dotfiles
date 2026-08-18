local config = require("config")

local mainMod = config.mainMod
local terminal = config.terminal
local fileManager = config.fileManager
local menu = config.menu


-- ==========================================
-- Power
-- ==========================================
   hl.bind(mainMod .. "+SHIFT + P",hl.dsp.exec_cmd("systemctl poweroff"))
   hl.bind(mainMod .. "+SHIFT + R", hl.dsp.exec_cmd("systemctl reboot"))
   hl.bind("XF86PowerOff", hl.dsp.exec_cmd("hyprlock"))

-- ...


-- ==========================================
-- Main utilities 
-- ==========================================
hl.bind(
    mainMod .. " + SHIFT + A",
    hl.dsp.exec_cmd("~/.config/hypr/scripts/potrait.sh")
)

hl.bind(
    mainMod .. " + Q",
    hl.dsp.exec_cmd(terminal)
)

hl.bind(
    mainMod .. " + C",
    hl.dsp.window.kill()
)

hl.bind(
    mainMod .. " + M",
    hl.dsp.exec_cmd(
        "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit"
    )
)

hl.bind(
    mainMod .. " + E",
    hl.dsp.exec_cmd(fileManager)
)

hl.bind(
    mainMod .. " + V",
    hl.dsp.window.float({action = "toggle"})
)

hl.bind(
    "SUPER + SUPER_L",
    hl.dsp.exec_cmd("pkill " .. menu .. " || " .. menu .. " -show drun"),
    { flags = { "release" } }
)

hl.bind(
    "ALT + ALT_L",
    hl.dsp.exec_cmd("pkill " .. menu .. " || " .. menu .. " -show window"),
    { flags = { "release" } }
)

hl.bind(
    mainMod .. " + F",
    hl.dsp.window.fullscreen({action = "toggle"})
)

hl.bind(
    "XF86Calculator",
    hl.dsp.exec_cmd("pkill kcalc || kcalc")
)

hl.bind(
    mainMod .. " + PERIOD",
    hl.dsp.exec_cmd(menu .. " -modi emoji -show emoji")
)

hl.bind(
    mainMod .. " + SHIFT + O",
    hl.dsp.window.pin({action = "toggle"})
)

-- ...


-- ==========================================
-- Workspaces
-- ==========================================
hl.bind(mainMod .. " + SHIFT + TAB", hl.dsp.focus({workspace = "m-1"}))
hl.bind(mainMod .. " + TAB", hl.dsp.focus({workspace = "m+1"}))

hl.bind("SUPER + S", hl.dsp.workspace.toggle_special())

for i = 1, 9 do
	hl.bind(
		mainMod .."+" .. i,
		hl.dsp.focus({workspace = i})
	)
end

for i = 1, 9 do
    hl.bind(
        mainMod .. " + SHIFT + " .. i,
        hl.dsp.window.move({workspace = i, follow = true})
    )
end

hl.bind(
    mainMod .. " + SHIFT + S",
    hl.dsp.window.move({workspace = "special",follow = false})
)


hl.bind(
    mainMod .. " + SHIFT + F",
    hl.dsp.window.float({action = "toggle"})
)

-- ...


-- ==========================================
-- Volume
-- ==========================================
hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"),
    { flags = { "repeat" } }
)

hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { flags = { "repeat" } }
)

hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")
)
-- ...


-- ==========================================
-- Brightness
-- ==========================================

hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl set +5%"),
    { flags = { "repeat" } }
)

hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd("brightnessctl set 5%-"),
    { flags = { "repeat" } }
)
-- ...


-- ==========================================
-- Screenshots
-- ==========================================

hl.bind(
    "PRINT",
    hl.dsp.exec_cmd(
        "grim ~/Pictures/$(date +'%Y-%m-%d_%H-%M-%S').png"
    )
)

hl.bind(
    "SHIFT + PRINT",
    hl.dsp.exec_cmd(
        "grim -g \"$(slurp)\" ~/Pictures/$(date +'%Y-%m-%d_%H-%M-%S').png"
    )
)

hl.bind(
    "CTRL + SHIFT + PRINT",
    hl.dsp.exec_cmd(
        "grim -g \"$(slurp)\" - | wl-copy"
    )
)
-- ...


-- ==========================================
-- Focus
-- ==========================================

hl.bind(mainMod .. " + LEFT",  hl.dsp.focus({direction = "l"}))
hl.bind(mainMod .. " + RIGHT",  hl.dsp.focus({direction = "r"}))
hl.bind(mainMod .. " + UP",  hl.dsp.focus({direction = "u"}))
hl.bind(mainMod .. " + DOWN",  hl.dsp.focus({direction = "d"}))
-- ...


-- ==========================================
-- Window movement
-- ==========================================
hl.bind(mainMod .. " + SHIFT + LEFT",  hl.dsp.window.move({direction = "l"}))
hl.bind(mainMod .. " + SHIFT + RIGHT", hl.dsp.window.move({direction = "r"}))
hl.bind(mainMod .. " + SHIFT + UP",    hl.dsp.window.move({direction = "u"}))
hl.bind(mainMod .. " + SHIFT + DOWN",  hl.dsp.window.move({direction = "d"}))
-- ...

hl.bind(
    mainMod .. " + SHIFT + mouse:272",
    hl.dsp.window.resize(),
    { mouse = true }
)

hl.bind(
    mainMod .. " + mouse:272",
    hl.dsp.window.drag(),
    { mouse = true }
)

-- ==========================================
-- Emoji
-- ==========================================
hl.bind(
    mainMod .. " + PERIOD",
    hl.dsp.exec_cmd("hypremoji")
)
