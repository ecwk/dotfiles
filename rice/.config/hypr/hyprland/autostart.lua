local bin = os.getenv("HOME") .. "/.config/hypr/hyprland/bin"
local path = os.getenv("PATH")
if not (":" .. path .. ":"):find(":" .. bin .. ":", 1, true) then
    hl.env("PATH", bin .. ":" .. path)
end

local function apply_groupbar()
    hl.exec_cmd("python3 ~/.config/hypr/hyprland/scripts/groupbar-theme.py")
end

hl.on("config.reloaded", apply_groupbar)
hl.on("hyprland.start", function()
    hl.exec_cmd("uwsm app -- hypridle")
    hl.exec_cmd("uwsm app -- fcitx5 -d")
    hl.exec_cmd("uwsm app -- tailscale systray")
    hl.exec_cmd("uwsm app -- ~/.local/bin/hypr-chrome-resurrect daemon")
    hl.exec_cmd('EMOJI_FONT="Apple Color Emoji" uwsm app -- vicinae server')
    -- Hyprpaper runs as a user service.
    hl.exec_cmd("uwsm app -- ~/.local/bin/walltheme restore")
end)
