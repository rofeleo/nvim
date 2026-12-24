require("outline").setup({
    outline_window = {
        width = 40,
        relative_width = false,
        auto_jump = true,
        center_on_jump = true,
    },

    outline_items = {
        show_symbol_details = false,
        show_symbol_lineno = true,
        auto_set_cursor = true,
        auto_update_events = {
            follow = { "CursorMoved", "CursorMovedI" },
        },
    },

    symbol_folding = {
        autofold_depth = 1,
    },

    guides = {
        enabled = true,
    },
})
