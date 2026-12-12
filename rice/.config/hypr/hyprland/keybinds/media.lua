hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/volume.sh up"),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/volume.sh down"),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd("~/.config/hypr/hyprland/scripts/volume.sh mute"),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioMicMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl -d amdgpu_bl1 s 2%+"),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd(
        'sh -c \'v=$(brightnessctl -d amdgpu_bl1 g); m=$(brightnessctl -d amdgpu_bl1 m); min=$((m * 8 / 100)); [ "$v" -gt "$min" ] && brightnessctl -d amdgpu_bl1 s 2%-\''
    ),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86KbdBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl -d *::kbd_backlight set +33%"),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86KbdBrightnessDown",
    hl.dsp.exec_cmd("brightnessctl -d *::kbd_backlight set 33%-"),
    { locked = true, repeating = true }
)
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
