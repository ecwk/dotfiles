local dsp = hl.dsp
local window = dsp.window
local group = dsp.group
local exec = dsp.exec_cmd

hl.bind("SUPER + T", exec("ghostty --gtk-single-instance=true"))
hl.bind("SUPER + Q", window.close())
hl.bind("SUPER + RETURN", exec("vicinae vicinae://toggle"))
hl.bind("SUPER + period", exec("vicinae vicinae://extensions/vicinae/core/search-emojis"))
hl.bind("SUPER + CTRL + period", exec("vicinae vicinae://extensions/vicinae/core/search-gifs"))
hl.bind(
    "SUPER + SHIFT + S",
    exec('env PATH="$HOME/.local/bin:/usr/bin" ~/.local/bin/hyprshot -m region --clipboard-only --freeze')
)
hl.bind("SUPER + SHIFT + B", exec("ecwk-toggle-waybar"))
hl.bind("SUPER + ALT + L", exec("pidof hyprlock || hyprlock"), { description = "Lock screen" })
hl.bind("Super_L + Shift_R + L", exec("loginctl lock-session"))
hl.bind("SUPER + D", exec("python3 ~/.config/hypr/hyprland/scripts/show-desktop.py"))

for i = 1, 10 do
    local key = tostring(i % 10)
    local workspace = "r~" .. i
    hl.bind("SUPER + " .. key, dsp.focus({ workspace = workspace }))
    hl.bind("SUPER + SHIFT + " .. key, window.move({ workspace = workspace, follow = false }))
end
hl.bind("SUPER + mouse_down", dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + mouse:272", window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", window.resize(), { mouse = true })

hl.bind("SUPER + SPACE", function()
    local special = hl.get_active_special_workspace()
    local target = "magic"
    if special and special.name ~= "special:codex" then
        target = special.name:gsub("^special:?", "")
    end
    hl.dispatch(dsp.workspace.toggle_special(target))
end)
hl.bind("SUPER + SHIFT + SPACE", window.move({ workspace = "special:magic" }))
for key, name in pairs({ C = "codex", M = "media", N = "notes", O = "game" }) do
    hl.bind("SUPER + " .. key, dsp.workspace.toggle_special(name))
    hl.bind(
        "SUPER + SHIFT + " .. key,
        window.move({ workspace = "special:" .. name, follow = name == "game" })
    )
end

local function directional(key, direction, x, y)
    hl.bind(
        "SUPER + " .. key,
        dsp.focus({ direction = direction }),
        { description = "Focus window " .. direction }
    )
    hl.bind(
        "SUPER + SHIFT + " .. key,
        window.move({ direction = direction, group_aware = true }),
        { description = "Move window " .. direction }
    )
    hl.bind(
        "SUPER + CTRL + " .. key,
        window.resize({ x = x, y = y, relative = true }),
        { description = "Resize window " .. direction, repeating = true }
    )
end
directional("H", "left", -10, 0)
directional("L", "right", 10, 0)
directional("K", "up", 0, -10)
directional("J", "down", 0, 10)

hl.bind("SUPER + SHIFT + CTRL + F", window.float({ action = "toggle" }), { description = "Toggle floating" })
hl.bind("SUPER + F", window.fullscreen(), { description = "Toggle fullscreen" })
hl.bind(
    "SUPER + SHIFT + F",
    window.fullscreen({ mode = "maximized" }),
    { description = "Toggle padded fullscreen" }
)
hl.bind("SUPER + SHIFT + G", group.toggle(), { description = "Toggle group" })
hl.bind(
    "SUPER + SHIFT + CTRL + L",
    group.lock({ all = true, action = "toggle" }),
    { description = "Toggle group lock" }
)
hl.bind("SUPER + TAB", group.next(), { description = "Change group forward" })
hl.bind("SUPER + SHIFT + TAB", group.prev(), { description = "Change group backward" })
hl.bind("SUPER + SHIFT + period", group.move_window(), { description = "Shift group forward" })
hl.bind(
    "SUPER + SHIFT + comma",
    group.move_window({ forward = false }),
    { description = "Shift group backward" }
)
