hl.window_rule({ name = "suppress-maximize", match = { class = ".*" }, suppress_event = "maximize" })
hl.window_rule({
    name = "fix-xwayland-drags",
    match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})
hl.window_rule({ name = "bitwarden", match = { class = "^chrome-nngceckbapebfimnlniiiahkandclblb-.*$" }, float = true })
hl.window_rule({ name = "codex", match = { class = "^chatgpt$" }, workspace = "special:codex silent" })
hl.window_rule({ name = "nautilus", match = { class = [[^org\.gnome\.Nautilus$]] }, float = true })
hl.window_rule({ name = "rustys-retirement", match = { class = "^steam_app_2666510$" }, float = true })
hl.window_rule({
    name = "ghostty-scratchpad",
    match = { class = "com.mitchellh.ghostty", workspace = "special:magic" },
    no_blur = true,
})

hl.layer_rule({ name = "gtk4-shell", match = { namespace = "gtk4-layer-shell" }, blur = true })
hl.layer_rule({
    name = "swaync",
    match = { namespace = "^swaync-notification-window$" },
    blur = true,
    xray = false,
    ignore_alpha = 0.1,
})
hl.layer_rule({ name = "vicinae", match = { namespace = "vicinae" }, blur = true, ignore_alpha = 0, no_anim = true })
