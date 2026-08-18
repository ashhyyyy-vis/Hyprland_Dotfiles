local M = {}

-- Variables
M.mainMod = "SUPER"
M.terminal = "kitty"
M.fileManager = "dolphin"
M.menu = "rofi"


-- Environment
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_QPA_PLATFORM", "wayland")


-- Misc
hl.config({
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
})


return M
