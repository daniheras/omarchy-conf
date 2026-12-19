-- Extra autostart processes.
-- o.launch_on_start("my-service")

-- omarchy-liquid-glass >>>
-- load hyprpm plugins (HyprGlass Liquid), then re-read the config so liquid_glass.lua sees it
o.launch_on_start("sh -c 'hyprpm reload -n; hyprctl reload'")
-- <<< omarchy-liquid-glass
