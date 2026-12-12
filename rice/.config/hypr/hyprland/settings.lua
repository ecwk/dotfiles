local colors = require("hyprland.colors")
local function rgba(hex, alpha)
    return "rgba(" .. hex .. (alpha or "FF") .. ")"
end

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 20,
        border_size = 0,
        col = { active_border = rgba(colors.NEUTRAL_400), inactive_border = rgba(colors.NEUTRAL_950) },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
        snap = { enabled = true },
    },
    decoration = {
        rounding = 10,
        rounding_power = 2,
        active_opacity = 1,
        inactive_opacity = 1,
        dim_special = 0,
        shadow = { enabled = true, range = 4, render_power = 3, color = "rgba(1a1a1aee)" },
        blur = { enabled = true, size = 5, passes = 2, vibrancy = 0.1696 },
    },
    animations = { enabled = true },
    dwindle = { preserve_split = true },
    master = { new_status = "master" },
    misc = { focus_on_activate = true, force_default_wallpaper = -1, disable_hyprland_logo = false },
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "caps:escape",
        kb_rules = "",
        follow_mouse = 1,
        sensitivity = -1,
        scroll_factor = 1.75,
        emulate_discrete_scroll = 0,
    },
    gestures = { workspace_swipe_touch = false },
    group = {
        drag_into_group = 2,
        groupbar = {
            enabled = true,
            blur = true,
            gradients = true,
            -- Fallbacks until the committed wallpaper palette is available.
            text_color = rgba(colors.GRAY_50),
            col = {
                active = rgba(colors.ZINC_900, "E6"),
                inactive = rgba(colors.ZINC_950, "BF"),
                locked_active = rgba(colors.RED_700, "94"),
                locked_inactive = rgba(colors.RED_600, "49"),
            },
            font_family = "Segoe UI",
            font_size = 14,
            font_weight_active = "semibold",
            font_weight_inactive = "normal",
            height = 28,
            indicator_height = 0,
            gradient_round_only_edges = false,
            gradient_rounding = 7,
            gaps_in = 6,
            gaps_out = 6,
            keep_upper_gap = false,
        },
    },
})

hl.device({
    name = "asuf1208:00-2808:0218-touchpad",
    sensitivity = 0.5,
    accel_profile = "flat",
    natural_scroll = true,
})
hl.device({ name = "logitech-usb-receiver", sensitivity = -0.1 })
