--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See:
-- https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/


-- Ignore maximize requests from all applications.
 local suppressMaximizeRule = hl.window_rule({
     name = "suppress-maximize-events",
 
     match = {
         class = ".*",
     },
 
     suppress_event = "maximize",
 })

-- suppressMaximizeRule:set_enabled(false)


-- Fix some dragging issues with XWayland.
 hl.window_rule({
     name = "fix-xwayland-drags",
 
     match = {
         class = "^$",
         title = "^$",
         xwayland = true,
         float = true,
         fullscreen = false,
         pin = false,
     },
 
     no_focus = true,
 })


-- Noctalia
hl.window_rule({
    name = "noctalia",

    match = {
        class = "^dev.noctalia.Noctalia",
    },

    float = true,
    size = { 1080, 680 },
})


-- Hyprland-run
hl.window_rule({
    name = "move-hyprland-run",

    match = {
        class = "^hyprland-run",
    },

    move = "20 monitor_h-120",
    float = true,
})


-- Steam Friends List
 hl.window_rule({
     name = "steam-friends-list",
 
     match = {
         class = "(?i)^steam.*$",
         title = "(?i)^Friends.*$",
     },
 
     center = true,
     float = true,
     size = { 355, 600 },
 })

 -- Bitwarden in Brave
hl.window_rule({
    name = "brave-bitwarden",

  match = {
      class = "(?i)^brave.*$",
      title = "(?i)^Bitwarden.*$",
  },
   
    center = true,
    float = true,
    size = { 355, 558 },
})


hl.window_rule({
    name = "brave",

  match = {
      class = "(?i)^brave.*$",
  },
   
    center = true,
    opacity = "0.90 override",
})


hl.window_rule({
    name = "librewolf",

  match = {
      class = "(?i)^librewolf.*$",
  },
   
    center = true,
    opacity = "0.90 override",
})

-- LibreWolf Library
hl.window_rule({
    name = "librewolf-library",

    match = {
        class = "(?i)^librewolf$",
        title = "(?i)^Library.*$",
    },

    center = true,
    float = true,
    size = { 850, 752 },
})


-- Steam Settings
 hl.window_rule({
     name = "steam-settings",
 
     match = {
         class = "(?i)^steam$",
         title = "(?i)^Steam Settings$",
     },
 
     center = true,
     float = true,
     size = { 850, 752 },
 })
 

-- Hyprland Share Picker
hl.window_rule({
    name = "hyprland-share-picker",

    match = {
        class = "^hyprland-share-picker",
    },

    float = true,
    size = { 400, 400 },
})


-- Vesktop
-- Matches all Vesktop windows regardless of their title.
hl.window_rule({
    name = "vesktop",

    match = {
      class = "^(?i).*vesktop.*$",
    },
    workspace = "special:magic silent",
    float = true,
    size = { 1033, 636 },
})

 hl.window_rule({ match = { content = "game", fullscreen = true }, confine_pointer = true })

