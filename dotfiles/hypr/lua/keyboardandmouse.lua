---------------------------------------------------
----------- KEYBOARD AND MOUSE SETTINGS -----------
---------------------------------------------------

hl.config({
    input = {
        kb_layout  = "gb",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0.4, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})


-------------------------------------
---------- MOUSE CURSORS ------------
-------------------------------------

-- Setting Mouse Cursor Theme
-- To set your desired mouse cursor theme uncomment one of the themes below

hl.env("HYPRCURSOR_THEME", "Adwaita")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Adwaita")
hl.env("XCURSOR_SIZE", "24")

-- hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Amber")
-- hl.env("HYPRCURSOR_SIZE", "24")
-- hl.env("XCURSOR_THEME", "Bibata-Modern-Amber")
-- hl.env("XCURSOR_SIZE", "24")

-- hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
-- hl.env("HYPRCURSOR_SIZE", "24")
-- hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
-- hl.env("XCURSOR_SIZE", "24")

-- hl.env("HYPRCURSOR_THEME", "Banana")
-- hl.env("HYPRCURSOR_SIZE", "32")
-- hl.env("XCURSOR_THEME", "Banana")
-- hl.env("XCURSOR_SIZE", "32")
