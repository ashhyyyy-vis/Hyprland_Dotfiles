hl.window_rule({
    name = "waydroid_fullscreen_rule",
    match = {
        class = "^(Waydroid)$"
    },
    fullscreen = true
})

hl.window_rule({
    name = "spotify_popout",
    match = {
        class = "^(Chromium-browser)$",
        title = "^(.*) • (.*)$"
    },
    pin = true
})

hl.window_rule({
    name = "hypremoji_float",
    match = {
        title = "^(HyprEmoji)$",
    },
    float = true,
})

hl.window_rule({
    name = "hypremoji_move",
    match = {
        title = "^(HyprEmoji)$",
    },
    move = {
        "cursor_x - (window_w * 0.5)",
        "cursor_y - (window_h * 0.05)",

    },
})

