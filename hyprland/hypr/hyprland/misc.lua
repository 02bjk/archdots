----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = 0,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = true, -- If true disables the random hyprland logo / anime girl background. :(
        vrr = 1,
        mouse_move_enables_dpms = true,
        mouse_move_enables_dpms = true,
        allow_session_lock_restore = true,
        middle_click_paste = false,
        size_limits_tiled = true,
        enable_anr_dialog = true,
        focus_on_activate = true,
    },

    opengl = {
        nvidia_anti_flicker = true,
    }
})


--------------------
----  XWAYLAND  ----
--------------------

hl.config({
    xwayland = {
        enabled = true,
        use_nearest_neighbor = true,
        force_zero_scaling = true,
    }
})
