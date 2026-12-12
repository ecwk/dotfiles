-- Use the local Hyprspace build only with the compositor commit it targets.
local signature = os.getenv("HYPRLAND_INSTANCE_SIGNATURE") or ""
local commit = signature:match("^([a-f0-9]+)_")
local path = commit and os.getenv("HOME") .. "/.local/lib/hyprland/" .. commit .. "/Hyprspace.so"
local binary = path and io.open(path, "rb")
if binary then
    binary:close()
    hl.plugin.load(path)
else
    hl.on("hyprland.start", function()
        hl.exec_cmd("uwsm app -- hyprpm reload -n")
    end)
end

if hl.plugin.overview then
    hl.config({ plugin = { overview = { showEmptyWorkspace = false, showNewWorkspace = false } } })
end
hl.bind("SUPER + grave", function()
    if hl.plugin.overview then
        hl.plugin.overview.toggle()
    end
end, { description = "Toggle Hyprspace overview" })

-- Only configure optional plugins after they register their options.
for _, plugin in ipairs(hl.get_loaded_plugins()) do
    if (plugin.name or ""):lower() == "hyprfocus" then
        hl.config({
            plugin = {
                hyprfocus = {
                    enabled = true,
                    animate_floating = false,
                    animate_workspacechange = false,
                    focus_animation = "shrink",
                    flash = {
                        flash_opacity = 0.7,
                        in_bezier = "bezIn",
                        in_speed = 0.5,
                        out_bezier = "bezOut",
                        out_speed = 3,
                    },
                    shrink = {
                        shrink_percentage = 0.99,
                        in_bezier = "realsmooth",
                        in_speed = 0.1,
                        out_bezier = "realsmooth",
                        out_speed = 3,
                    },
                },
            },
        })
        hl.curve("bezIn", { type = "bezier", points = { { 0.5, 0.0 }, { 1.0, 0.5 } } })
        hl.curve("bezOut", { type = "bezier", points = { { 0.0, 0.5 }, { 0.5, 1.0 } } })
        hl.curve("overshot", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
        hl.curve("smoothOut", { type = "bezier", points = { { 0.36, 0 }, { 0.66, -0.56 } } })
        hl.curve("smoothIn", { type = "bezier", points = { { 0.25, 1 }, { 0.5, 1 } } })
        hl.curve("realsmooth", { type = "bezier", points = { { 0.28, 0.29 }, { 0.69, 1.08 } } })
        hl.curve("easeInOutBack", { type = "bezier", points = { { 0.68, -0.6 }, { 0.32, 1.6 } } })
    end
end
