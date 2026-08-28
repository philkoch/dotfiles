-- Monitors, HDR and render settings
-- https://wiki.hypr.land/Configuring/Basics/Monitors/

hl.monitor({
    output   = "DP-1",
    mode     = "3440x1440@175",
    position = "0x0",
    scale    = 1,
    vrr      = 2,
    bitdepth = 10,

    -- enable HDR
    -- cm = "hdredid",
    sdrbrightness       = 1.0,
    sdrsaturation       = 1.0,
    supports_hdr        = 1,
    supports_wide_color = 1,
    sdr_min_luminance   = 0.005,
    sdr_max_luminance   = 225,
    min_luminance       = 0,
    max_luminance       = 400,
    max_avg_luminance   = 225,
})

hl.config({
    render = {
        direct_scanout = 2,
        cm_auto_hdr    = 2,
    },

    quirks = {
        prefer_hdr = 2, -- prefer HDR for gamescope windows
    },
})
