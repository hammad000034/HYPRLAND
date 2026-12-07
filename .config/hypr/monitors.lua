-- ~/.config/hypr/monitors.lua

-- Secondary Monitor (Lenovo - Left Side, Portrait Mode)
hl.monitor({
    output    = "HDMI-A-1",
    mode      = "1920x1080@60",
    position  = "0x0",
    scale     = "1",
    transform = 1, -- 1 = 90 degrees clockwise (portrait)
    bitdepth  = 10,
})

-- Main Monitor (Gigabyte GS27Q - Right Side, 165Hz, 10-bit color)
hl.monitor({
    output    = "DP-3",
    mode      = "2560x1440@165",
    position  = "1080x300", -- Shifted right by the width of the portrait monitor
    scale     = "1",
   bitdepth  = 10, -- Enables 10-bit color depth
})

