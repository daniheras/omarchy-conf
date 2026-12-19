-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
-- Your own gestures replace Omarchy's defaults.
omarchy_default_gestures = false

require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- Steam: tile the main window instead of Omarchy's default floating 1100x700.
-- Dialogs (Special Offers, Friends List) keep their float/size rules.
o.window({ class = "steam", title = "Steam" }, { float = false })

-- capture-viewer (~/.local/bin/capture-viewer): agent-made captures shown to
-- the owner for review; float + pin + center so it pops over any workspace.
o.window(
  { class = "^capture-viewer$" },
  { float = true, pin = true, center = true }
)

-- herdr-app: tag as terminal so Omarchy's universal clipboard shortcuts
-- (SUPER+C/V/X) send Shift+Insert/Ctrl+Insert instead of Ctrl+C/V.
o.window("herdr-app", { tag = "+terminal" })

-- Agent evidence runs (spikes / measurement loops): their throwaway windows
-- land in a hidden special workspace so iterate-and-measure loops never flash
-- on the owner's desktop (same intent as the capture harness's runtime dispatch).
o.window(
  { class = "^DepthOutlines$" },
  { workspace = "special:vesta-evidence silent" }
)


do local d = debug.getinfo(1, "S").source:match("^@(.*/)") or os.getenv("HOME") .. "/.config/hypr/"; local p = d .. "tricky-tiles.lua"; local f = io.open(p); if f then f:close(); dofile(p) end end -- Tricky Tiles (remove via its panel)

-- >>> vetro (install.sh adds this block, uninstall.sh removes it)
require("default.hypr.require_optional").module("hypr.vetro")
-- <<< vetro

-- Added by hyprmoncfg: its generated monitor rules load last, so nothing before this can override the applied layout.
do local path = (os.getenv("XDG_CONFIG_HOME") or os.getenv("HOME") .. "/.config") .. "/hypr/hyprmoncfg-monitors.lua"; local file = io.open(path, "r"); if file then file:close(); dofile(path) end end
