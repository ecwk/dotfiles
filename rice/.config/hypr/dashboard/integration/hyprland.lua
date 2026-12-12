hl.layer_rule({ name = "glass-dashboard", match = { namespace = "^glass-dashboard-.*$" }, blur = true, ignore_alpha = 0.05 })
hl.bind(
    "SUPER + SHIFT + D",
    hl.dsp.exec_cmd("vicinae deeplink vicinae://extensions/ecwk/glass-dashboard/dashboard")
)
